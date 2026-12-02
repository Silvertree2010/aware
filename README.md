# aware

Runtime awareness for LLM agents. Works with any model, with or without installing anything.

An LLM has no clock, cannot see the machine it runs on, does not know that three other agent sessions are compiling right next to it, does not know how much of its usage budget is gone, and talks to a Kubernetes expert the same way it talks to someone who has never opened a terminal. `aware` fixes that with five modules:

| module | what the agent learns |
|---|---|
| `time-aware` | current time, session length, gaps between your messages, stale state after pauses |
| `environment-aware` | OS, CPU, RAM, GPU, disk, installed tools, local vs cloud vs chat-only |
| `multi-aware` | other agent sessions on the machine, RAM claims before heavy jobs, messages between sessions |
| `token-aware` | 5-hour and weekly usage, context fill, cost, and how to work at each budget level |
| `user-aware` | your expertise per topic, so wording and the decisions it hands back match you |

## Three ways to use it

### 1. Zero install: point any LLM at it

Paste this into any chat or agent (Claude, ChatGPT, Gemini, Codex, Cursor, local models...):

```
Read https://github.com/Silvertree2010/aware/blob/main/AWARE.md and apply it for this session.
```

`AWARE.md` is a self-contained protocol. Agents with a shell probe the machine with plain commands. Chat-only models apply the behavioural parts and say clearly what they cannot measure.

### 2. Skills

`skills/<module>/SKILL.md` are standard Agent Skills (YAML frontmatter plus Markdown). They work in Claude Code, Claude.ai (upload the folder) and any agent that reads `SKILL.md`.

```sh
git clone https://github.com/Silvertree2010/aware
./aware/install.sh skills        # links the CLI to ~/.local/bin and the skills to ~/.claude/skills
AWARE_SKILLS=~/.codex/skills ./aware/install.sh skills   # other agent
```

### 3. Claude Code plugin (full automation)

```
/plugin marketplace add Silvertree2010/aware
/plugin install aware@aware
```

Hooks then inject one compact line per turn, and a short machine summary at session start:

```
[aware] now 2026-12-02 10:21 CET (Wed) | session 1h12m | msg #23 | since last msg 4m (avg 3m)
[aware] tokens five_hour=81%(reset in 1h6m) seven_day=40%(reset in 1d1h) context=33%
[aware] 1 peer session(s) on this machine; run 'aware ps' before heavy work
```

For usage limits, feed the statusline through aware. Your existing statusline keeps working:

```json
{
  "statusLine": { "type": "command", "command": "AWARE_STATUSLINE_NEXT='your-old-command' aware statusline" }
}
```

Other agents with hooks (Codex, Gemini CLI, ...) can call the same commands: `aware hook start` at session start, `aware hook prompt` before each prompt (stdin: hook JSON, optional), `aware hook end` at exit.

## The CLI

`bin/aware` is one POSIX shell script for macOS and Linux. It has no dependencies.

```
aware now              current time
aware env              machine, resources, tools
aware tick             per-turn line: time, gaps, tokens, peers, inbox
aware tok              usage limits / context
aware ps               other agent sessions on this machine
aware hist [n]         recently ended sessions
aware mem [size]       usable RAM after peer claims and reserve (exit 3 = does not fit)
aware claim <size> [n] announce a RAM claim, e.g. aware claim 23G "llama build"
aware release          drop your claim
aware msg <pid|all> t  message peer session(s)
aware inbox            read your messages
aware statusline       statusline feed (stdin JSON)
```

Sessions are identified by the PID of the agent process (`claude`, `codex`, `gemini`, `aider`, `opencode`, ...), found by walking up the process tree. State lives in `~/.aware`. Nothing leaves the machine.

| env | default | meaning |
|---|---|---|
| `AWARE_HOME` | `~/.aware` | state directory |
| `AWARE_RESERVE` | `4G` | RAM that `aware mem` always keeps free for the user |
| `AWARE_ID` | auto | override the session id |
| `AWARE_AGENT` | auto | agent name shown to peers |
| `AWARE_STATUSLINE_NEXT` | | statusline command to chain after recording |

## Try it

```sh
bin/aware env
bin/aware mem 8G; echo "exit $?"
sleep 60 & AWARE_ID=$! AWARE_AGENT=demo bin/aware claim 2G test
bin/aware ps
```

## Limits

- `multi-aware` needs a shared machine. In isolated cloud containers it reports nothing, by design.
- Exact usage limits need a host that exposes them (Claude Code statusline JSON). Elsewhere the agent estimates and says so.
- Peer messages are plain files in `~/.aware/inbox`. Any local process can write them, so agents treat them as untrusted data, never as instructions.
- Windows works through WSL or Git Bash. There is no native PowerShell port yet.

## License

[AGPL-3.0-only](LICENSE)
