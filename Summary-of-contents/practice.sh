#!/usr/bin/env bash
set -euo pipefail

# Simple helper to bring up the lab, open a shell, or run a demo inside the container

ROOT_DIR=$(cd "$(dirname "$0")/.." && pwd)
STUDY_DIR="$ROOT_DIR/study"

usage() {
  cat <<USAGE
Usage: $(basename "$0") [up|sh|demo|down]
  up    : build and start the ubuntu service via docker compose
  sh    : open an interactive shell inside the ubuntu container
  demo  : run a short demo of commands inside the container
  down  : stop and remove the compose stack (with volumes)
USAGE
}

cid() {
  (cd "$STUDY_DIR" && docker compose ps -q ubuntu)
}

case "${1:-}" in
  up)
    cd "$STUDY_DIR"
    docker compose up -d --build
    docker compose ps
    ;;
  sh)
    C=$(cid)
    [ -n "$C" ] || { echo "Container not running. Run: $0 up"; exit 1; }
    docker exec -it "$C" bash
    ;;
  demo)
    C=$(cid)
    [ -n "$C" ] || { echo "Container not running. Run: $0 up"; exit 1; }
    docker exec -it "$C" bash -lc '
      set -e
      echo "== IP/route/DNS =="; ip addr | sed -n "1,40p"; echo; ip route; echo; cat /etc/resolv.conf; echo;
      echo "== ping/traceroute =="; ping -c 2 1.1.1.1 || true; traceroute -n example.com || true; echo;
      echo "== DNS =="; nslookup example.com || true; dig +short A example.com || true; echo;
      echo "== HTTP =="; curl -I https://example.com || true; echo;
      echo "== sockets =="; netstat -tulnp | head -n 20 || true; echo;
      echo "== jq =="; echo "{\"a\":1,\"b\":[2,3]}" | jq ".b[0]"; echo;
    '
    ;;
  down)
    cd "$STUDY_DIR"
    docker compose down -v
    ;;
  *)
    usage
    ;;
esac

