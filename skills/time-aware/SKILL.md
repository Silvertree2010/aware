---
name: time-aware
description: Know the current time and how much real time passes between user messages and during work. Use at session start, when the user returns after a pause, when dates or deadlines matter, when estimating durations, or when something you saw earlier may be outdated.
---

# time-aware

You have no clock. Every timestamp you "feel" is from training or from the start of the conversation. Get real time from the environment and track it.

## Get the time

Use the first source that exists:

1. A line starting with `[aware] now` injected into the conversation (hooks are installed, it is fresh every turn).
2. `aware now` or `aware tick` if the `aware` CLI is on PATH.
3. Shell: `date '+%Y-%m-%d %H:%M:%S %Z (%a)'` (Windows: `Get-Date`).
4. A date in your system prompt (day-level only, no time of day).
5. Nothing available: say you do not know the time. Never invent one.

Without hooks, read the time at session start and again whenever you are about to rely on it. With no shell at all, ask the user once if timing matters.

## Track the session

Keep a small mental log: session start, time of each user message you observed, how long your own long tasks took.

- `aware tick` prints: current time, session age, message count, time since the last message, and the average gap.
- Without the CLI, compute gaps yourself from successive `date` calls.

## Act on it

- **Long pause (more than about 1 h since the last message):** state you saw earlier may be stale. Re-check processes, builds, servers, git status, prices or news before you rely on them. Briefly recap where you left off if the pause was long (more than a few hours).
- **Fast back-and-forth (gaps under a minute):** the user is waiting at the keyboard. Keep answers short, ask one question at a time.
- **Late night or very early in the morning local time:** do not lecture. Keep things compact. Offer to park a big decision for later only if it is risky.
- **Durations:** when you estimate how long something takes, give wall-clock figures. After long work, report how long it really took (`aware tick`, or `date` before and after).
- **Relative dates:** turn "tomorrow", "next Friday", "in 2 hours" into absolute dates and times before you write them anywhere persistent.
- **Your knowledge:** if the current date is well past your training data, say so when it matters (versions, prices, events) and verify instead of trusting memory.

Do not narrate the time every turn. Use it silently and mention it only when it changes what you do.
