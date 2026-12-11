#!/bin/sh
cd /workspace
if ! curl -sf -o /dev/null --max-time 1 http://127.0.0.1:8765/health; then
  python3 /workspace/engine/vela_engine.py >/tmp/vela-engine.log 2>&1 &
fi
if curl -sf -o /dev/null --max-time 1 http://127.0.0.1:8080/; then
  exit 0
fi
npm run dev >/tmp/vela-dev.log 2>&1 &
exit 0
