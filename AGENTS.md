# AGENTS.md

If you were asked to "use aware", "be aware" or "apply this repo", read and follow `AWARE.md`. It is a session protocol for you, the agent.

If you were asked to work on this repository itself:

- `bin/aware` is a single POSIX `sh` script. It must run on macOS (BSD tools) and Linux (GNU tools) with no dependencies beyond the base system. No bash-isms, no `jq`, no Python.
- `skills/<name>/SKILL.md` are agent-neutral Markdown with YAML frontmatter (`name`, `description`). Keep them readable for any LLM, not only Claude.
- `AWARE.md` must stay self-contained: a model that reads only that file must be able to apply every module.
- Check changes with `sh -n bin/aware` and run the commands in `README.md` under "Try it".
