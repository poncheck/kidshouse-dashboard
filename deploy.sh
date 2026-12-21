#!/bin/bash
# Deploy KidsHouse dashboard z GitHub → HA
# Uruchom na serwerze kidshouse: bash <(curl -s https://raw.githubusercontent.com/poncheck/kidshouse-dashboard/main/deploy.sh)

set -e

HA_TOKEN="${HA_TOKEN:-__REPLACE_ME__}"

if [ "$HA_TOKEN" = "__REPLACE_ME__" ]; then
  echo "Ustaw token: export HA_TOKEN='twój_token' && bash deploy.sh"
  exit 1
fi

echo "→ Pobieram kidshouse.html z GitHub..."
curl -fsSL \
  "https://raw.githubusercontent.com/poncheck/kidshouse-dashboard/main/kidshouse.html" \
  -o /tmp/kidshouse.html

echo "→ Podmieniam token..."
sed -i "s|__HA_TOKEN__|${HA_TOKEN}|" /tmp/kidshouse.html

echo "→ Kopiuję do kontenera..."
docker cp /tmp/kidshouse.html homeassistant:/config/www/kidshouse.html

echo "✓ Gotowe! Otwórz: https://kidshouse.poncheck.cloud/kids-house"
