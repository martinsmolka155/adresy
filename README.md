# Adresy 2

Webová aplikace nad daty **RUIAN** (Registr územní identifikace, adres a nemovitostí ČÚZK) — našeptávání adres, parcel a katastrálních území, vyhledávání na mapě a evidence zrušených prvků.

Interní nástroj nad cca **3 miliony adresních míst** z ČR.

## Co aplikace umí

| Sekce | Cesta | Popis |
|---|---|---|
| **Adresy** | `/adresy` | Dual search — Google-style live autocomplete + 3-úrovňový hierarchický form (Obec → Ulice → ČP) |
| **Parcely** | `/parcely` | Vyhledávání parcel podle katastrálního území a čísla |
| **Katastrální území** | `/katastralni_uzemi` | Našeptávač + validátor KÚ |
| **Zrušené prvky** | `/zrusene_prvky` | Historický log zrušených RUIAN entit |
| **Testovací formuláře** | `/adresy/autocompleter_test` | Demo všech našeptávačů na jedné stránce |

## Technologický stack

- **Ruby** 3.3.5 (přes [asdf](https://asdf-vm.com/) — viz `.tool-versions`)
- **Rails** 8.0
- **MySQL** 5.7+ (přes `mysql2` gem)
- **jQuery** + vanilla JS (žádný Stimulus / Turbo / React)
- **Sprockets** asset pipeline + plain CSS s design tokens
- **RSpec** pro testy (~150 examples)

## Lokální setup

```bash
asdf install                          # nainstaluje Ruby 3.3.5
bundle install                        # gemy
cp .env.example .env                  # vyplň DB credentials
bundle exec rails db:create db:schema:load
bundle exec rails db:seed             # volitelně
bundle exec rails s                   # spustí na http://localhost:3000
```

ENV proměnné (viz `.env.example`):
- `ADRESY2_DB_USER`, `ADRESY2_DB_PASSWORD`, `ADRESY2_DB_HOST` — lokální MySQL
- `ADRESY2_DB_NAME` — default `adresy2_development`

## Spuštění testů

```bash
bundle exec rspec
```

## Aktualizace dat z ČÚZK

ČÚZK publikuje **měsíční stavové soubory** RUIAN na `https://services.cuzk.gov.cz/vfr/YYYYMM/`. Jeden měsíc = úplný snapshot celé republiky (~6 260 souborů per-obec + 2 celostátní).

Spuštění (lokálně):
```bash
# Smoke test — stáhne a parsuje, ale rollbackne DB transakci
bundle exec rails runner 'Aktualizace.aktualizuj(dry_run: true)'

# Plný sync — POZOR, trvá ~20+ hodin (network throttle + remote DB roundtripy)
bundle exec rails runner 'Aktualizace.aktualizuj'
```

Throttle: výchozí **4 s mezi requesty** (= 900/h, pod historickým ČÚZK limitem 1000/h). Override:
```bash
RUIAN_DOWNLOAD_DELAY=2.0 bundle exec rails runner 'Aktualizace.aktualizuj'
```

Retry: 3 pokusy s exponential backoff (30 s / 60 s / 120 s) na HTTP 429, 5xx, `Net::OpenTimeout`, `Net::ReadTimeout`, `Errno::ECONNRESET` a další transient síťové chyby.

## Vyhledávání adres — parsing algoritmus

`Adresa.vyhledej(q)` parsuje volný text na (ulice, číslo, obec) přes několik fallbacků:

1. **S čárkou:** `"Olomouc, Černá cesta 23"` → `obec="Olomouc"`, `ulice="Černá cesta"`, `cislo="23"`
2. **S číslem:** `"Černá cesta 23"` → `ulice="Černá cesta"`, `cislo="23"`
3. **Bez čísla:** `"Olomouc Černá cesta"` → split tokenů, zkouší (1, 1+) a (1+, 1) kombinace pro obec/ulici, max 3 boundary splity
4. **Číslo matchuje proti `cislo_popisne` ORI `cislo_orientacni`** — uživatel může psát buď

Optimalizace: raw SQL přes `STRAIGHT_JOIN` nutí MySQL začít od selektivnějšího `rn_ulice.nazev` indexu.

## Deploy (Kamal 2)

Konfigurace v `config/deploy.yml`. Reálné hodnoty (server, hostnames, Docker
účet, SSH user, DB host) nejsou v repu — jsou v gitignorovaném `.kamal/secrets`
a do deploy.yml se dosazují přes `<%= ENV.fetch(...) %>`. Šablona: `.kamal/secrets.example`.

- Server: `ENV["DEPLOY_HOST"]` (SSH user `ENV["DEPLOY_SSH_USER"]`)
- Image: Docker Hub `ENV["DOCKER_IMAGE"]`
- Routing přes `kamal-proxy` (host `ENV["PROXY_HOST"]`) za frontendovým reverse proxy

```bash
cp .kamal/secrets.example .kamal/secrets   # vyplň reálné hodnoty
bundle exec kamal deploy                   # build, push, deploy
bundle exec kamal app logs -f              # sledovat
bundle exec kamal console                  # Rails console
```

Automatický měsíční sync je nastavený jako cron na produkčním serveru (`6. den měsíce 02:00 UTC`):
```
0 2 6 * * /path/to/adresy2_cron_wrapper.sh "Aktualizace.aktualizuj"
```

## Známá omezení / follow-up

- **`ST_UADS` (master adresní soubor, ~86 MB)** se zatím ignoruje — má jiný XML root (`vfa:VymennyFormatAdres`) než ostatní VFR soubory, vyžaduje vlastní parser
- **Accent-insensitive search nefunguje** — kolace `utf8mb3_general_ci` je case-insensitive ale ne accent-insensitive (`vaclavske` nenajde `Václavské`). Vyžaduje migraci kolace
- **Compound číslo `92/23`** v jednom tokenu zatím neparsováno (matchuje jen `cislo_popisne` 92 nebo `cislo_orientacni` 23 zvlášť, ne kombinaci)
- **DB inserts jsou per-query** — měsíční sync trvá ~20 h kvůli síťové latenci proti remote MySQL. Batch insert refaktor by zrychlil řádově
- **`/rails/data/` v produkci je ephemeral** — kamal deploy během syncu zabije stažené soubory. Volume mount čeká na sudo na hostu pro `mkdir /opt/apps/adresy2/shared/data`

## Architektura souborů

```
app/
├── controllers/
│   ├── adresy_controller.rb          # autocompleter + vyhledavani + show
│   ├── parcely_controller.rb         # naseptavac + validator + index
│   ├── katastralni_uzemi_controller.rb
│   ├── zrusene_prvky_controller.rb
│   └── uvod_controller.rb            # rozcestník
├── models/
│   ├── adresa.rb                     # Adresa.vyhledej + parser
│   ├── aktualizace.rb                # orchestrátor sync
│   ├── aktualizace/vymenny_format.rb # ČÚZK HTTP downloader
│   ├── ruian.rb                      # base SQL helpery
│   └── typ/                          # XML schema mapping (Hlavicka, AdresniMisto, …)
├── views/
│   ├── layouts/application.html.erb  # nav + flashes
│   ├── uvod/index.html.erb           # rozcestník
│   ├── adresy/_form.html.erb         # dual search
│   ├── parcely/_form.html.erb
│   ├── katastralni_uzemi/index.html.erb
│   └── zrusene_prvky/                # CRUD scaffold
└── assets/
    ├── javascripts/address_search.js # vanilla JS live autocomplete
    ├── javascripts/naseptavac/       # legacy jQuery (3-úrovňový suggester)
    └── stylesheets/                  # uvod.css, forms.css, nav.css, data-table.css, …
```

## Licence

[MIT](LICENSE) © Martin Smolka
