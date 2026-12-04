---
inclusion: always
---

# SIGNAL-99 Crew plugin repository

This repository holds only the Kiro Crew app. The server, web panel, protocol packages and shared Skill live in the core repository, https://github.com/leftlive/signal99, pinned by `SIGNAL99_SOURCE_REVISION`.

- Plugin source: `crew-app/` (manifest `app.json`, Crew agent `agents/`, sidebar `exchange.jsx`, desktop windows `desktop/`, backend entry `backend.mjs`).
- Build and smoke check: `./build.sh <fresh-output-dir>` with the Node version in `.nvmrc`. It fetches the pinned core, builds it with this plugin source and runs `crew-app/smoke.mjs`.
- Change core behaviour (triage, pages, receiver, Skill) in the core repository first, then move `SIGNAL99_SOURCE_REVISION` to the new core commit.
- The other steering files and all specs in `.kiro/` are copied from the pinned core revision so the plugin follows the same protocol, design and product rules. Treat them as read-only here; edit them in the core repository.
- The Crew agent's user-facing name is Dead-Line Dan. UI text is English only.
