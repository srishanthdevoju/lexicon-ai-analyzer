# Lexicon AI

A single-user contract analysis workspace with React, FastAPI, and Groq-compatible inference. Built from the contract intelligence components of srishanthdevoju/Lexicon_ai.

## Run the demo
Open this repository in GitHub Codespaces. Set GROQ_API_KEY as a Codespaces secret or in smart_document/backend/.env using the example alongside it. The dev container installs dependencies and starts both services. Open forwarded port 5173 (private). Choose Open workspace, upload a text-based PDF or paste a contract, then inspect the summary, risks, clauses and report. AI operations need a valid model key. Keep the API and forwarded port private to your own workspace.

For local development use Node 22 and Python 3.12, run npm install and pip install -r smart_document/backend/requirements.txt, then bash scripts/start.sh. Open http://localhost:5173. Logs are in /tmp/lexicon-api.log and /tmp/lexicon-ui.log.

## Configuration
Use .env.example for optional browser auth. Without Supabase auth the app opens a single-user local workspace. Backend credentials belong in smart_document/backend/.env. For database persistence initialize a new Supabase database using smart_document/backend/schema.sql. Never publish backend secrets. The development proxy forwards /api requests to FastAPI. Keep this prototype single-user until authorization and isolation are independently verified.
