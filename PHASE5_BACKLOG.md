# Phase 5 Backlog

## F14 — Aktualizace pipeline: REPLACE INTO → upsert_all

**Status:** Skipped v Phase 4 — chybí prerekvizity pro bezpečnou implementaci.

**Motivace:**
`Typ#to_insert_sql` generuje raw `REPLACE INTO` SQL string, `Aktualizace#spust_dotazy`
ho spouští přes `connection.execute`. Po F2 fixu (Phase 1) je sanitizace opravená
(`connection.quote`), ale pattern je fragile: AR attribute order, virtual attributes,
MySQL-specific `REPLACE INTO` sémantika (smaže + reinsertuje row, triggeruje FK cascade,
mění auto-increment).

**Co by implementace vyžadovala:**
1. XML fixture soubory v `spec/fixtures/ruian/` — minimálně `OB_UZSZ` typ s Krajem,
   Vusc, Okresem, Obcí, CastObce, Ulicí, StavebniObjektem, AdresniMistem
2. Přepsat `Typ#to_insert_sql` na record accumulation místo SQL string building
3. Přepsat `Aktualizace#spust_dotazy` na `Model.upsert_all(records, unique_by: :primary_key)`
   per-table batch — vyžaduje znát třídu pro každý batch
4. Benchmark: porovnat throughput `REPLACE INTO` vs `upsert_all` na ~1M řádků
5. Ověřit chování při FK constraint violation (MySQL `REPLACE INTO` vs AR upsert)

**Rizika bez testu:**
- `upsert_all` na MySQL s custom PK (`kod`) musí mít explicitní `unique_by: :primary_key`
- Pokud jsou v datech záznamy co FK referencují jiné (eager vs lazy delete order),
  `DELETE` + re-`INSERT` (`REPLACE INTO`) a `upsert_all` (UPDATE existing) mají odlišnou
  sémantiku — `upsert_all` nezpůsobí FK cascade delete
- `REPLACE INTO` mění `AUTO_INCREMENT` counter, `upsert_all` ne — relevantní pro
  tabulky s `id` PK (rn_hlavicka, rn_transakce, rn_parcela)

**Doporučený postup pro Phase 5:**
1. Exportovat 1 reálný RUIAN přírůstkový soubor jako fixture (např. malá obec, ~100 řádků)
2. Napsat `spec/models/aktualizace_import_spec.rb` který projde celý `Aktualizace#zpracuj`
   pipeline na fixture souboru a ověří DB stav po importu
3. Teprve pak refaktorovat `to_insert_sql` → `upsert_all` postupně per-model
4. Každý model = separátní commit s passing testem

**Kdy má smysl:**
- Pokud import pipeline způsobuje problémy (timeouty, lock contention) na větších datech
- Pokud je třeba přejít na jiný DB adapter kde `REPLACE INTO` není nativní
- Rails 8 `upsert_all` má lepší batch support než Rails 6 — ale RUIAN import nejspíš
  neběží tak často aby performance byl bottleneck

## Pre-existing issues z Phase 3

1. **RUIAN read modely (Vusc, Obec atd.) nelze persistovat přes FactoryBot** v Rails 8 —
   `_create_record` selže s `can't write unknown attribute 'kod'`. Workaround: Phase 3
   testy vytvářejí záznamy přes `Typ::` write modely (stejná tabulka). Long-term: opravit
   primary_key handling v RUIAN read modelech.

2. **`db:schema:load` selže v Rails 8 na MySQL options.** Test DB se musí načítat manuálně:
   `grep -v "GTID_PURGED|SQL_LOG_BIN" db/structure.sql | mysql adresy2_test`. Long-term:
   custom Rake task který odstraní GTID/SQL_LOG_BIN řádky.

3. **Minitest suite (test/) je non-functional** — vyžaduje migrace nekompatibilní se
   structure.sql. Buď opravit migrace, nebo smazat test/ kompletně (RSpec je primární).

4. **`autocompleter_test` view 404 v test env** — závislost na `vloz_adresu_jq3` helperu
   z assets pipeline. Buď coverage helperu, nebo test refaktor na request spec.
