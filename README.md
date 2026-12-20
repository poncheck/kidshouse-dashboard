# KidsHouse Dashboard

Customowy dashboard w stylu [NestIQ](https://dribbble.com/shots/27780856) dla Home Assistant na `kidshouse.poncheck.cloud`.

## Funkcje

- 🌑 Ciemny motyw amber/gold — atmosferyczne tło z gradient room effect
- 🔍 AI detekcja Frigate — gauge z osobami/psami/kotami w czasie rzeczywistym
- 📊 Wykres prędkości internetu (Speedtest 24h)
- 📷 Status 4 kamer (Podjazd, Ogród, Taras, Drzwi) z live indicator
- 🌧️ Pogoda + 6-dniowa prognoza
- 👤 Obecność Marcin/Magda
- 📡 Zigbee SLZB-06Mg24U temperatury + status
- 🏠 Wersja HA + alert o aktualizacji
- ⏰ Zegar live

## Instalacja

### 1. Skopiuj do Home Assistant

```bash
# Na serwerze kidshouse (SSH)
curl -s https://raw.githubusercontent.com/poncheck/kidshouse-dashboard/main/kidshouse.html \
  -o /tmp/kidshouse.html

docker cp /tmp/kidshouse.html homeassistant:/config/www/kidshouse.html
```

### 2. Dashboard Lovelace

Dashboard `kids-house` jest już skonfigurowany w HA z `type: iframe` wskazującym na `/local/kidshouse.html`.

Otwórz: `https://kidshouse.poncheck.cloud/kids-house`

## Aktualizacja

```bash
# Pobierz najnowszą wersję z GitHub
curl -s https://raw.githubusercontent.com/poncheck/kidshouse-dashboard/main/kidshouse.html \
  -o /tmp/kidshouse.html

docker cp /tmp/kidshouse.html homeassistant:/config/www/kidshouse.html
```

## Auth

Dashboard automatycznie pobiera token z `localStorage` Home Assistant gdy jest otwarty jako iframe w Lovelace — nie wymaga konfiguracji.

## Encje HA

| Encja | Opis |
|-------|------|
| `sensor.aktywna_person_active_count` | Liczba osób (Frigate) |
| `sensor.aktywna_dog_active_count` | Liczba psów (Frigate) |
| `sensor.aktywna_cat_active_count` | Liczba kotów (Frigate) |
| `sensor.speedtest_download` | Prędkość pobierania |
| `sensor.speedtest_upload` | Prędkość wysyłania |
| `sensor.speedtest_ping` | Ping |
| `sensor.slzb_06mg24u_core_chip_temp` | Temp. core Zigbee |
| `sensor.slzb_06mg24u_zigbee_chip_temp` | Temp. chip Zigbee |
| `switch.{camera}_detect` | Detekcja kamery |
| `switch.{camera}_snapshots` | Snapshots kamery |
| `update.home_assistant_core_update` | Aktualizacja HA |
| `weather.dom` | Pogoda |
| `sensor.orange_funbox_6_external_ip` | IP zewnętrzne |
