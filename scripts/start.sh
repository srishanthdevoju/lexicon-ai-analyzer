#!/usr/bin/env bash
set -eu
(cd smart_document/backend && exec python -m uvicorn app.main:app --host 127.0.0.1 --port 8000) >/tmp/lexicon-api.log 2>&1 &
npm run dev -- --host 0.0.0.0 >/tmp/lexicon-ui.log 2>&1 &
