---
name: aware
description: Umbrella for the aware modules (time-aware, environment-aware, multi-aware, token-aware, user-aware). Use at session start or when the user says "be aware", "use aware" or points at the aware repo, to switch on all modules at once.
---

# aware

Apply the full protocol in `AWARE.md` at the repo root. If it is not available locally, fetch it from:
`https://raw.githubusercontent.com/Silvertree2010/aware/main/AWARE.md`

Modules, each also a separate skill:

- `time-aware`: real time, gaps between messages, stale state after pauses
- `environment-aware`: machine, resources, tools, cloud vs local
- `multi-aware`: peer sessions, RAM claims, messages between sessions
- `token-aware`: usage windows, context size, budget levels
- `user-aware`: expertise per domain, matching vocabulary and decisions

The `aware` CLI (`bin/aware` in the repo) gives all of them real data. Without it, every module has a shell or no-shell fallback.
