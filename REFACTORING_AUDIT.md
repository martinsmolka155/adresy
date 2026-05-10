# Refactoring Audit — adresy2

**Datum:** 2026-05-10
**Auditor:** Azazel (CTO review pass)
**Stav:** Post Rails 8.0 upgrade, pre-production

---

## 1. Executive Summary

Aplikace je funkční RUIAN API backend s jasně definovanou doménou a rozumnou architekturou — malý počet controllerů, dobře oddělený update pipeline přes `Aktualizace` + `Typ`. Upgrade na Rails 8 odhalil vrstvu kumulovaného dluhu: deprecovaná API, debug kód v produkčním kódu a bezpečnostní díra (SQL injection v `Parcela` modelu) přežila roky bez povšimnutí. Největší riziko je aktivní: `Parcela#hledej_podle_parcely` interpoluje user-supplied vstupy přímo do SQL řetězce. Druhé největší riziko je blokující pro update pipeline: `ActiveRecord::Base.sanitize` bylo odstraněno v Rails 6, celý `Aktualizace` workflow je pravděpodobně broken na Rails 8. Schema-as-code chybí úplně — migrace jsou jen 5 souborů z let 2012–2016, reálné schema existuje pouze v MySQL dumpu mimo git. Test coverage je povrchní (controller spec + jeden model spec s jednou real assertion).

---

## 2. Top Findings (seřazeno ROI — high impact + low effort první)

---

### F1 — SQL Injection v `Parcela#hledej_podle_parcely` a `hledej_podle_katastralniho_uzemi`

**Co:** Metody v `app/models/parcela.rb` (řádky 64, 83, 88, 91, 95) konstruují WHERE podmínky přímou string interpolací user-supplied hodnot:
```ruby
.where("#{Parcela.table_name}.katuz_kod = '#{katuz}'")
.where("#{Parcela.table_name}.kmenove_cislo LIKE '#{kmenove_cislo}'")
.where("#{KatastralniUzemi.table_name}.#{co} LIKE '#{katuz}%'")
```
Parametry `katuz`, `kmenove_cislo`, `poddeleni_cislo` přicházejí přímo z `params` přes `ParcelyController#naseptavac` a `index`.

**Proč to je problém:** Classic SQL injection. Útočník může manipulovat dotaz, číst nebo mazat data. Endpoint `/naseptavac` a `/parcely` jsou veřejně dostupné (žádná autentizace).

**Navrhované řešení:** Nahradit string interpolaci parametrizovanými dotazy — `where("column LIKE ?", value + '%')`. Vzor z `KatastralniUzemi` scope (řádek 48) je správný, stačí ho zreplikovat.

**Effort:** S | **Risk:** HIGH | **Dependencies:** žádné

---

### F2 — `ActiveRecord::Base.sanitize` odstraněno v Rails 6 — update pipeline broken

**Co:** `app/models/typ.rb` (řádky 115, 116, 122) a `app/models/typ/stavebni_objekt.rb` (136–139), `typ/parcela.rb` (76–77), `typ/hlavicka.rb` (45) volají `self.class.sanitize(...)`. Tato metoda byla deprecated v Rails 5.1 a odstraněna v Rails 6. Celkem ~10 call sites.

**Proč to je problém:** `Aktualizace.aktualizuj` — celý update pipeline z CUZK — spadne na `NoMethodError: undefined method 'sanitize' for class`. Data se neaktualizují potichu nebo s neošetřenou výjimkou (rake task nemá structured error handling).

**Navrhované řešení:** Nahradit `self.class.sanitize(val)` za `ActiveRecord::Base.connection.quote(val)`. Ve většině případů jde o číselné RUIAN kódy (integers), takže je bezpečné použít `.to_i` + přímé vložení bez quoting na místech kde to typ zaručuje. Pro `to_insert_sql` (řádek 122) zvážit přechod na parametrizovaný `INSERT` nebo `upsert_all`.

**Effort:** S | **Risk:** HIGH | **Dependencies:** F7 (schema-as-code) — ideálně souběžně

---

### F3 — `render nothing: true` deprecated v Rails 5, broken v Rails 8

**Co:**
- `app/controllers/parcely_controller.rb`: řádky 25, 30, 83, 85
- `app/controllers/katastralni_uzemi_controller.rb`: řádky 28, 30

`render nothing: true` bylo deprecated v Rails 5 a odstraněno v Rails 8 (způsobuje `ArgumentError: :nothing option is no longer supported`).

**Proč to je problém:** `ParcelyController#show` HTML branch a oba validators jsou broken při HTML requestly.

**Navrhované řešení:** `head :ok`, `head :not_found`, `head :im_used` podle kontextu. Jednořádková záměna.

**Effort:** S | **Risk:** HIGH (blocking pro html clients) | **Dependencies:** žádné

---

### F4 — `render :text` deprecated a broken v Rails 5+

**Co:** `app/controllers/parcely_controller.rb` řádky 103, 107:
```ruby
format.any  { render :text => "nenalezeno" }
format.any  { render :text => vysledky.first.try(query_attr) }
```
`render :text` bylo odstraněno v Rails 5.1. Způsobuje `ActionView::MissingTemplate` nebo runtime error.

**Proč to je problém:** `format.any` branch v `ParcelyController#index` je úplně broken.

**Navrhované řešení:** `render plain: "nenalezeno"` a `render plain: vysledky.first.try(query_attr).to_s`.

**Effort:** S | **Risk:** HIGH | **Dependencies:** žádné

---

### F5 — `URI.escape` odstraněno v Ruby 3.0

**Co:** `app/controllers/adresy_controller.rb` řádek 103:
```ruby
redirect_to "http://www.mapy.cz/?z=14&q=#{URI.escape(params[:adresa].to_s)}", :status => 301
```
`URI.escape` bylo deprecated v Ruby 2.7 a odstraněno v Ruby 3.0. Na Ruby 3.3.5 tato metoda neexistuje → `NoMethodError`.

**Proč to je problém:** Akce `ukaz_na_mape` je hard-broken. Navíc redirect míří na `http://www.mapy.cz` (HTTP, ne HTTPS) což prohlížeče blokují.

**Navrhované řešení:** `URI::DEFAULT_PARSER.escape(...)` nebo `CGI.escape(...)`. Redirect URL updatovat na `https://mapy.cz`. Poznámka: v kódu je hned za redirectem `return` a `@na_seznam = true` — dead code, nikdy se nedostane dál.

**Effort:** S | **Risk:** MEDIUM (funkce pravděpodobně moc nepoužívaná) | **Dependencies:** žádné

---

### F6 — `puts nazvy.to_s` v produkčním kódu — únik dat do STDOUT

**Co:** `app/models/adresa.rb` řádek 417 — aktivní (ne zakomentovaný) `puts nazvy.to_s` uvnitř `Adresa.zkus_kod_podle_adresy`. Tato metoda je volána pro každý autocompleter request.

**Proč to je problém:** Každý request na `/autocompleter` zapisuje do STDOUT. Na produkci pod Puma to jde do server logu (nebo nikam), plní disk a degraduje výkon. Navíc je v `adresa.rb` dalších ~20 řádků zakomentovaných `puts` debug výpisů (řádky 101–119).

**Navrhované řešení:** Smazat řádek 417. Smazat všechny zakomentované `puts` bloky (řádky 100–120). V `aktualizace.rb` řádek 56 je `puts "in #{time}secs"` — pro rake task je to přijatelné, ale lepší `Rails.logger.info`.

**Effort:** S | **Risk:** LOW | **Dependencies:** žádné

---

### F7 — Schema-as-code chybí — migrace jsou z roku 2016

**Co:** `db/migrate/` obsahuje 5 souborů z let 2012–2016. Žádný `schema.rb` ani `structure.sql` není v gitu. Reálné schema (41 tabulek, ~5GB MySQL) existuje pouze v DB dumpu mimo repozitář. `rails db:schema:dump` neprovedl žádný výstup (pravděpodobně DB není dostupná v tomto prostředí).

**Proč to je problém:**
- Není možné zrekonstruovat DB z gitu — onboarding nebo disaster recovery je manuální
- `rails db:migrate:status` vrátí 5 migrací jako `up`, ale desítky tabulek vznikly mimo migrace
- Při každém Rails upgradu je risk divergence schématu

**Navrhované řešení:**
1. `bundle exec rails db:schema:dump` na produkci/staging → commitnout výsledný `db/structure.sql` (nebo `schema.rb` pokud nejsou DB-specific features)
2. Zvolit jednu pravdu: buď migrace (přidat missing), nebo `structure.sql` jako authoritative
3. Pro ~41 tabulek s custom MySQL features doporučuji `config.active_record.schema_format = :sql`

**Effort:** M | **Risk:** HIGH (long-term) | **Dependencies:** přístup k produkční DB

---

### F8 — `Parcela#autocompleter` volá `Adresa.udelej_pole_hashu` — cross-model dependency

**Co:** `app/models/parcela.rb` řádek 55:
```ruby
return Adresa.udelej_pole_hashu(vysledek, size)
```
`Parcela` model závisí na utilitní metodě definované v `Adresa` — jiné doménové třídě.

**Proč to je problém:** Zbytečná coupling — `Parcela` nemůže existovat bez `Adresa`. Metoda `udelej_pole_hashu` je ve skutečnosti generická utilita (deduplication + attributes extraction), ne adresní logika.

**Navrhované řešení:** Přesunout `udelej_pole_hashu` do `app/models/concerns/ruian_result_helper.rb` nebo jako private class method do `Ruian` base class. Obě třídy pak includují/dědí.

**Effort:** S | **Risk:** LOW | **Dependencies:** žádné

---

### F9 — Bare `rescue` v `Typ#prirad_hodnotu` — silently swallows all exceptions

**Co:** `app/models/typ.rb` řádky 93–95:
```ruby
begin
  self.send(metoda, hodnota)
rescue
end
```
Holý `rescue` bez třídy chytí i `SystemExit`, `SignalException`, `NoMemoryError`. Primárně tady ale zamaskuje `NoMethodError` při neznamém attributu.

**Proč to je problém:** Jakákoliv chyba (nil reference, wrong type, missing method) v setterech je tiše spolknuta. Debugging je extrémně obtížný — přesně tohle vedlo k bugům z upgrade.

**Navrhované řešení:** `rescue NoMethodError` — explicitní třída. Pro sentry alerting přidat `Sentry.capture_exception(e)` nebo alespoň `Rails.logger.warn`.

**Effort:** S | **Risk:** MEDIUM | **Dependencies:** žádné

---

### F10 — `sessions_store` + `activerecord-session_store` gem zbytečný pro stateless API

**Co:** `config/initializers/session_store.rb` nastavuje `:cookie_store`. `Gemfile` obsahuje `activerecord-session_store`. Aplikace je čistě JSON/XML API — žádná autentizace, žádné HTML forms s CSRF.

**Proč to je problém:** `activerecord-session_store` přidává zbytečnou tabulku `sessions` a overhead. `cookie_store` znamená CSRF middleware běží zbytečně pro každý request.

**Navrhované řešení:** Zvážit `ActionController::API` base class místo `ActionController::Base`. Pokud HTML views (`autocompleter_test`, `zrusene_prvky`) musí zůstat, alespoň odstranit `activerecord-session_store` gem (není používán — cookie_store je default).

**Effort:** M | **Risk:** LOW | **Dependencies:** ověřit zda je session_store gem opravdu kde použit — nevím, ověřit s Martinem

---

### F11 — `#encoding: utf-8` magic comment zbytečný od Ruby 2.0

**Co:** 8 souborů v `app/models/` a `app/controllers/` obsahuje `#encoding: utf-8` na prvním řádku (adresa.rb, ulice.rb, parcely_controller.rb, adresy_controller.rb, xsd_test.rb, …).

**Proč to je problém:** Ruby 2.0+ defaultně používá UTF-8. Magic comment je dead code a noise — ale nikoliv breaking.

**Navrhované řešení:** Smazat ze všech souborů. Lze udělat jedním `sed` příkazem (nebo rubocop autocorrect).

**Effort:** S | **Risk:** LOW | **Dependencies:** žádné

---

### F12 — Hash rocket syntax v asociacích (readability debt)

**Co:** `app/models/ulice.rb` (řádky 17–18), `app/models/typ/stavebni_objekt.rb` (36–40), `app/models/typ/adresni_misto.rb` (24–25), `app/models/typ/parcela.rb` (22) a další používají `:foreign_key => "..."` místo `foreign_key: "..."`.

**Proč to je problém:** Inconsistentní styl (nové soubory jako `adresni_misto.rb`, `parcela.rb` Ruian třídy již používají moderní syntax). Nefunkční, ale zpomaluje čtení kódu.

**Navrhované řešení:** Rubocop `--auto-correct` s `Style/HashSyntax` pravidlem.

**Effort:** S | **Risk:** LOW | **Dependencies:** F11 (lze udělat ve stejném PR)

---

### F13 — `XsdTest` model je development/debug artefakt

**Co:** `app/models/xsd_test.rb` — obsahuje hardcoded path `/home/zlamal/xsd_test/data/`, commented-out `rxsd` gem require, `puts` výpisy. Třída není nigde referencována z controlleru ani jiného modelu.

**Proč to je problém:** Dead code, reference na soubory na `/home/zlamal` (developer machine), putsy při `XsdTest.test`. Žádná produkční hodnota.

**Navrhované řešení:** Smazat soubor, nebo přesunout do `lib/dev_tools/` pokud historický kontext má hodnotu. Ověřit zda `Aktualizace#ter` metoda (řádky 262–267) je też dead code — vypadá jako debug helper.

**Effort:** S | **Risk:** LOW | **Dependencies:** žádné

---

### F14 — `Typ#to_insert_sql` — raw REPLACE INTO přes string building (aktualizace pipeline)

**Co:** `app/models/typ.rb` řádky 119–126 budují raw `REPLACE INTO` SQL string manuálně přes `self.attribute_names` iteraci a `sanitize`. Celý update pipeline (`Aktualizace`) akumuluje SQL stringy do `@queries` arrays a spouští je přes `connection.execute`.

**Proč to je problém:**
1. `sanitize` odstraněno (viz F2)
2. Pattern je fragile — pokud AR změní `attribute_names` pořadí nebo přidá virtual attributes, SQL se rozbije
3. `connection.execute` bez transakčního retry — partial failures neopravitelné
4. `REPLACE INTO` na MySQL smaže a znovu vloží row (triggeruje FK cascade, mění auto-increment)

**Navrhované řešení:** Nahradit za `Model.upsert_all(records, unique_by: :primary_key)` — dostupné od AR 6.0, podporuje MySQL. Pro pipeline to znamená batch-collect records, místo SQL strings. Toto je **M effort a HIGH risk** změna — vyžaduje benchmark a staging test před deployem.

**Effort:** M | **Risk:** HIGH | **Dependencies:** F2 (sanitize fix), F7 (schema)

---

### F15 — Test coverage je iluzorní

**Co:**
- `spec/controllers/adresy_controller_spec.rb` — 4 it blokys s real assertions, ale závisí na `zaloz_adresu()` helper který pravděpodobně není definován ve spec_helper (spec/spec_helper.rb neobsahuje helper definici — viz spec/models/adresa_spec.rb řádek 44 `@adresa.send(:hledej_podle_psc, '123 45').pluck` — metoda `pluck` bez argumentů vrátí pole arrays, ne modely, assertion pravděpodobně fail)
- `test/models/adresa_test.rb` — 3 minitest testy, dva pravděpodobně bez assertions
- `spec/models/` — ~20 spec souborů s factories ale pravděpodobně prázdné (nebyly čteny všechny)
- Žádný test pro `Aktualizace` pipeline, `Parcela#hledej_*` metody, controllers parcely/katastralni_uzemi
- 0% coverage pro SQL injection vektory z F1

**Proč to je problém:** Upgrade Rail 8 způsobil regresi kterou testy nezachytily. Bugs z F1–F5 existovaly bez detection.

**Navrhované řešení:** Viz Phase 3 roadmap. Priorita: integration testy pro autocompleter endpoint a parcely validator (kritické pro consumer apps).

**Effort:** L | **Risk:** MEDIUM (risk of no tests) | **Dependencies:** F1–F5 fixes nejdřív

---

## 3. Refactoring Roadmap

### Phase 1 — Rails 8 Stabilization (1–2 dny)
**Cíl:** Aplikace funguje spolehlivě na Rails 8, žádné broken endpointy, žádné activní security holes.

| Item | File | Effort |
|------|------|--------|
| F3: `render nothing` → `head` | parcely_controller.rb, katastralni_uzemi_controller.rb | S |
| F4: `render :text` → `render plain` | parcely_controller.rb | S |
| F5: `URI.escape` → `CGI.escape` | adresy_controller.rb | S |
| F1: SQL injection fix v Parcela | parcela.rb | S |
| F6: Smazat `puts nazvy.to_s` + zakomentované puts | adresa.rb | S |
| F2: `sanitize` → `connection.quote` | typ.rb, typ/stavebni_objekt.rb, typ/parcela.rb, typ/hlavicka.rb | S |

**Akceptační kritéria:**
- `rails server` startuje bez warning
- `GET /autocompleter?typ_volani=1&value=Olomouc` vrátí JSON 200
- `GET /parcely?parcela[katastralni_uzemi]=610828&parcela[parcela]=100` vrátí JSON 200
- `GET /parcely/74698508.json` vrátí JSON 200
- `Aktualizace.new.zpracuj` projde na staging datech bez NoMethodError
- Brakeman scan bez HIGH findings

---

### Phase 2 — Code Hygiene (2–3 dny)
**Cíl:** Čistý, čitelný kód bez legacy noise. Schema v gitu.

| Item | File | Effort |
|------|------|--------|
| F7: Schema dump + commitnout structure.sql | db/ | M |
| F11: Smazat `#encoding: utf-8` | 8 souborů | S |
| F12: Hash rocket → modern syntax (rubocop autocorrect) | models/ | S |
| F8: `udelej_pole_hashu` → Ruian concern | adresa.rb, parcela.rb, ruian.rb | S |
| F9: `rescue` → `rescue NoMethodError` | typ.rb | S |
| F13: Smazat/přesunout XsdTest + Aktualizace#ter | xsd_test.rb, aktualizace.rb | S |

**Akceptační kritéria:**
- `db/structure.sql` existuje v gitu a reflektuje aktuální schema
- Rubocop projde bez Style/HashSyntax a Encoding violations
- `Parcela.new.autocompleter(...)` funguje bez `Adresa` dependency

---

### Phase 3 — Test Coverage (3–5 dní)
**Cíl:** Kritické cesty mají regression testy, future upgrades nezpůsobí silent breakage.

| Item | Priorita |
|------|----------|
| Integration test: `GET /autocompleter` — obec/ulice/cislo flow | HIGH |
| Integration test: `GET /parcely` + naseptavac | HIGH |
| Integration test: `GET /adresy/:id.json` a `.xml` | HIGH |
| Model test: `Parcela#hledej_podle_parcely` — SQL injection guard | HIGH |
| Model test: `Adresa.zkus_kod_podle_adresy` — edge cases | MEDIUM |
| Smoke test: `Aktualizace.zpracuj` na fixture XML souboru | MEDIUM |

**Akceptační kritéria:**
- `bundle exec rspec` projde bez failures
- `bundle exec rails test` projde bez failures
- Coverage >= 70% pro `app/controllers/` a `app/models/adresa.rb`, `parcela.rb`

---

### Phase 4 — Architecture Improvements (1–2 týdny, volitelné)
**Cíl:** Strategická zlepšení pro long-term maintainability.

| Item | Effort | Notes |
|------|--------|-------|
| F10: Zvážit `ActionController::API` base | M | Vyžaduje ověření zda HTML views jsou aktivně používané |
| F14: `Aktualizace` pipeline → `upsert_all` | M | HIGH risk, nutný benchmark + staging |
| Rack::Cors middleware | S | Pokud API konzumují browser apps — nevím, ověřit s Martinem |
| `Adresa` class → service object pattern | L | 640-řádkový model s business logikou, autocompleter metody by šly do `AdresaAutocompleter` service |
| Query objects pro komplexní AR queries | L | `zkus_kod_podle_adresy` je 90-řádková metoda s 12 parametry |

---

## 4. Co rozhodně nedělat

**Nepřepisovat raw SQL v autocompleter queries bez benchmarku.** `hledej_podle_obce`, `hledej_podle_ulice`, `zkus_kod_podle_adresy` používají explicitní JOIN pořadí a GROUP BY konstrukty. Na 28.8M řádcích může AR query planner zvolit jiný execution plan než ručně psaný SQL. Jakákoliv změna query logiky musí být změřena na produkčních datech.

**Nepřecházet na Propshaft nebo jiný asset pipeline.** Sprockets + jquery-rails fungují. jQuery autocompleter JS je živý kód, který consumer apps pravděpodobně embedují. Asset pipeline refaktor je risk s nulovým benefitem.

**Nemazat zakomentovaný kód v `adresa.rb` bez audit kolu.** Bloky commentovaného SQL (řádky 153–265, 387–500) dokumentují historii migrace z raw SQL na AR queries. Mají archivní hodnotu — smazat až bude k dispozici git blame a byl potvrzen provoz na Rails 8.

**Nemigrovat na `ActionController::API` bez inventory HTML endpointů.** `autocompleter_test` view, `zrusene_prvky` HTML pagination a `ukaz_na_mase` jsou HTML endpointy. Přechod na API base class by je rozbil.

**Nerozbíjet `Aktualizace` pipeline bez staging environment.** Celý RUIAN import pipeline (`Aktualizace.aktualizuj`) pracuje se stovkami tisíc řádků v transakci. Jakákoliv změna SQL generování vyžaduje test na kopii produkčních dat.

---

## 5. Otevřené otázky pro Martina

1. **Deployment target:** Je aplikace deployed na nějakém serveru nebo je teprve připravovaná? Existuje staging environment kde lze testovat `Aktualizace` pipeline?

2. **Consumer apps:** Které aplikace konzumují autocompleter API? Používají XML nebo JSON format? (Ovlivňuje prioritu XML endpoint maintenance.)

3. **`ukaz_na_mape` a `ukaz_na_nasi_mape`:** Jsou tyto endpointy aktivně používané? `ukaz_na_mape` je hard-broken (URI.escape + HTTP redirect), `ukaz_na_nasi_mape` renderuje template bez layout — je to živé?

4. **`autocompleter_test` jako root:** Root route míří na test/debug view. Je to záměr (interní tool) nebo by měl být root jiný (403/health check)?

5. **`activerecord-session_store` gem:** Je sessions tabulka v DB? Nebo session_store gem byl přidán omylem? (Initializer používá cookie_store, ne activerecord store.)

6. **Aktualizace frekvence:** Jak často běží `rake adresy:aktualizace`? Denně? Je job monitoring nastavený (Sentry cron?)

7. **`ZrusenyPrvek` CRUD:** `ZrusenePrvkyController` má plný CRUD (create/update/destroy) přes HTML views. Kdo může záznamy editovat? Je tam autentizace (application není vidět v kódu)?

8. **`secrets.yml` v config/:** Soubor existuje v config/ — obsahuje production secrets? Je v .gitignore?

---

*Audit provedl Azazel na základě statické analýzy kódu. Dynamická analýza (profiling, query plan inspection) vyžaduje přístup k running instance s produkčními daty.*
