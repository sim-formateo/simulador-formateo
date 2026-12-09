#!/bin/bash
# Agente del hub Formateo.
# Mantiene un tunel pinggy hacia el visor noVNC (puerto 8006) y lo
# registra en el hub. Lo renueva solo cada 45 minutos (el tunel gratis
# dura ~60). No guarda secretos: se identifica con el nombre aleatorio
# del codespace.
HUB="${HUB_URL:-https://hub-formateo.14saa1.workers.dev}"
NOMBRE="${CODESPACE_NAME:-$(hostname)}"
LOG=/tmp/agente-hub.log
RENOVAR_CADA=2700   # 45 min

crear_tunel() {
  pkill -f "a.pinggy.io" 2>/dev/null
  sleep 2
  rm -f /tmp/tunel.log
  # -N: sin shell; salida a log para extraer la URL publica
  ssh -N -o StrictHostKeyChecking=no -o ServerAliveInterval=30 \
      -o ExitOnForwardFailure=yes \
      -R0:localhost:8006 a.pinggy.io > /tmp/tunel.log 2>&1 &
  SSH_PID=$!
  for i in $(seq 1 30); do
    URL=$(grep -o "https://[a-z0-9.-]*run.pinggy-free.link" /tmp/tunel.log | head -1)
    [ -n "$URL" ] && return 0
    sleep 2
  done
  return 1
}

echo "[$(date '+%H:%M:%S')] agente-hub iniciado para $NOMBRE" >> "$LOG"
while true; do
  if crear_tunel; then
    RESP=$(curl -s -m 20 -X POST -H "Content-Type: application/json" \
      -d "{\"name\":\"$NOMBRE\",\"tunnelUrl\":\"$URL\"}" \
      "$HUB/api/agent/register")
    echo "[$(date '+%H:%M:%S')] tunel $URL registrado: $RESP" >> "$LOG"
  else
    echo "[$(date '+%H:%M:%S')] fallo al crear tunel, reintento en 60 s" >> "$LOG"
    sleep 60
    continue
  fi
  sleep "$RENOVAR_CADA"
done
