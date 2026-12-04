# SIGNAL-99 for Kiro Crew

**The native Kiro Crew app for SIGNAL-99 — a 1990s one-way pager for your AI agents.**

[Interactive Showcase](https://leftlive.github.io/signal99/showcase/) · [Core Repository](https://github.com/leftlive/signal99) · [Releases (v0.2.2)](https://github.com/leftlive/signal99-crew/releases/tag/v0.2.2)

---

**SIGNAL-99** puts **Dead-Line Dan** on the night shift inside Kiro Crew. Enable the app and walk away—routine agent chatter gets binned silently, and your desktop D1 pager buzzes **once** only when an outage or human decision actually needs you.

## What You Get in Kiro Crew

- **Native TX-01 Control Panel:** Watch live inbound events, Dan's triage decisions with plain-English reasons, and one-tap shift controls (`Deep`, `Release`, `On-call`, `After hours`).
- **Automatic Session Watching:** SIGNAL-99 monitors your active Crew chats automatically. When a session starts waiting on you, the pager rings `404`; as soon as you reply, the pending page auto-resolves.
- **Dead-Line Dan Assistant (`@signal99-pager` MCP):** Click **Chat with Dan, the on-call assistant** to change shift rules in plain English, ignore specific sessions, or wire up Codex, Claude Code, and CI webhooks.
- **Floating D1 Pager & Zero Extra Keys:** Uses your existing Kiro sign-in automatically—no separate API key. Pair with the native macOS floating D1 pager or the browser Web Receiver.

## Quick Install (v0.2.2)

Requires **Kiro Crew 0.14.1+** (macOS or Linux) and **Node.js 24** (or 22.12+).

1. Download and extract `signal99-crew.tar.gz` from [Releases](https://github.com/leftlive/signal99-crew/releases/tag/v0.2.2).
2. In Kiro Crew, install from local path, select the extracted `signal99` folder, and approve the trust prompt once.
3. **You're on shift.** Open **SIGNAL-99** in the Crew sidebar—it reuses your signed-in Kiro account and starts watching your sessions automatically.

> Updating from an earlier version? Approve any new permissions and restart Kiro Crew once if prompted so Dan loads the latest tools.

## Build from Source

```bash
./build.sh
```

Fetches the pinned [SIGNAL-99 core revision](SIGNAL99_SOURCE_REVISION), runs the backend and stdio smoke checks, and builds `dist/signal99` and `dist/signal99-crew.tar.gz`.

## Built with Kiro

This repository includes [`.kiro/`](.kiro/) with the shared SIGNAL-99 specs and steering files plus Crew-specific steering (`crew-plugin.md`), the scoped `signal99-crew-dev` agent, and the automated build-check hook.

## License

[MIT License](LICENSE)
