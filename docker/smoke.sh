#!/usr/bin/env bash
# Fumée de l'image Docker : sert-elle bien le site ? Pages sans « .html »,
# worker pdf.js en JavaScript, 404, redirection du « / » final (sans sortir
# du site) et en-têtes de sécurité fixes. Partagé par les jobs « image »
# (export testé) et « image-source » (construction depuis les sources).
#
# Usage : docker/smoke.sh <image> [port]
set -euo pipefail

image=${1:?usage: docker/smoke.sh <image> [port]}
port=${2:-8080}
base="http://127.0.0.1:$port"
name="cachety-smoke-$$"

docker run -d --rm --name "$name" -p "127.0.0.1:$port:8080" "$image" >/dev/null
trap 'docker stop "$name" >/dev/null' EXIT

up=
for _ in $(seq 30); do
  if curl -fs -o /dev/null "$base/"; then up=1; break; fi
  sleep 1
done
[ -n "$up" ] || { echo "l'image ne répond pas sur $base" >&2; exit 1; }

fail=0
ko() { echo "  ÉCHEC : $*" >&2; fail=1; }

# chemin, statut attendu, type attendu (préfixe)
check() {
  local status type
  read -r status type < <(curl -s -o /dev/null -w '%{http_code} %{content_type}\n' "$base$1")
  echo "$1 → $status $type"
  [ "$status" = "$2" ] && [[ "$type" == "$3"* ]] || ko "$1 : attendu $2 $3"
}

# chemin, nom d'en-tête, valeur attendue
header() {
  local value
  value=$(curl -s -o /dev/null -D - "$base$1" | tr -d '\r' \
    | awk -v h="$(tr '[:upper:]' '[:lower:]' <<<"$2")" -F': ' 'tolower($1) == h { print $2 }')
  echo "$1 → $2: $value"
  [ "$value" = "$3" ] || ko "$1 : $2 attendu « $3 »"
}

# chemin, Location attendue telle qu'envoyée (vide : aucune redirection).
# On lit l'en-tête brut : curl ne résout pas « /\ » comme un navigateur.
location() {
  local value
  value=$(curl -s -o /dev/null -D - --path-as-is "$base$1" | tr -d '\r' \
    | awk -F': ' 'tolower($1) == "location" { print $2 }')
  echo "$1 → Location: $value"
  [ "$value" = "$2" ] || ko "$1 : Location attendue « $2 »"
}

check / 200 text/html
check /fr 200 text/html
check /en/sign 200 text/html
check /pdfjs/pdf.worker.min.mjs 200 text/javascript
check /manifest.webmanifest 200 application/manifest+json
check /cette-page-nexiste-pas 404 text/html

# « / » final : redirection relative, sur le site seulement.
check /fr/ 301 text/html
location /fr/ /fr
location '/fr/sign/?a=1' '/fr/sign?a=1'
# « /\evil.example » : un navigateur y lit « //evil.example », un autre site.
check '/%5Cevil.example/' 404 text/html
location '/%5Cevil.example/' ''
# nginx fusionne les « / » : la cible reste un chemin du site.
location '//evil.example/' /evil.example

# En-têtes fixes du bloc /* de public/_headers, sur toutes les réponses.
for path in / /fr/ /cette-page-nexiste-pas; do
  header "$path" X-Frame-Options DENY
  header "$path" X-Content-Type-Options nosniff
  header "$path" Referrer-Policy no-referrer
  header "$path" Cross-Origin-Opener-Policy same-origin
done
# La page intégrée s'affiche en cadre sur le site même (aperçu de /partners).
header /embed/en X-Frame-Options SAMEORIGIN
header /embed/en X-Content-Type-Options nosniff

# Revalidation à chaque chargement, comme sur Cloudflare Pages : après une
# mise à jour de l'image, le navigateur ne doit pas resservir l'ancienne
# page (ni l'ancien sw.js) tant que sa fraîcheur heuristique court.
for path in / /fr /sw.js; do
  header "$path" Cache-Control no-cache
done

[ "$fail" = 0 ] || { echo "fumée : échec" >&2; exit 1; }
echo "fumée : OK"
