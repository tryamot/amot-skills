# Amot skills

Skills that teach coding agents (Claude Code, Codex, OpenCode) running in
[Amot](https://www.amot.tech) terminals how to see and act on the canvas.

| Skill | What it teaches |
|---|---|
| `amot` | entry point: there is no MCP, the `amot` CLI is on the PATH, the terminal's variables, common errors, which skill to open |
| `amot-context` | what this terminal sees (Context Zone or chains), `amot context`, `amot components` |
| `amot-notes` | create a note, read a note from the context |
| `amot-team` | Techlead and subterminals, `amot team`, answering "[Amot] Tarefa MSG-n" |
| `amot-techlead` | talking to another Techlead, moving and chaining cards, answering "[Amot] mensagem de TERM-n" |
| `amot-web` | see and operate a web page or a build through a Web card: screenshot, click, type, eval, serve |
| `amot-device` | see and operate an Android phone or emulator through a Device card: screenshot, tap, swipe, install, logcat |
| `amot-file` | read a file the user dropped into the canvas (PDF, image, text) through its card |

## No MCP: the CLI is the interface

Amot has no MCP server. Every terminal Amot opens has the `amot` CLI on its
PATH and the variables it needs (`AMOT_TERMINAL`, `AMOT_ACTOR`, ...). The
skills tell agents exactly which command to run, so they act at once instead
of exploring.

## Install

**From Amot** (recommended): the installer offers to install them, and the
canvas has *Preferences > Skills* to install or update them per agent. Amot
ships the skills that match its own CLI.

**From this repository:**

```powershell
powershell -ExecutionPolicy Bypass -File install.ps1            # all agents
powershell -ExecutionPolicy Bypass -File install.ps1 -Agent codex
```

```sh
sh install.sh                  # all agents
sh install.sh --agent claude
```

The scripts replace each `amot*` skill folder whole and remove the old
`amot-terminal`, `amot-portal` and `amot-tasks` skills (only when their
`SKILL.md` says `name:` with that same name).

| Agent | Folder |
|---|---|
| Claude Code | `~/.claude/skills/<name>/SKILL.md` |
| Codex | `~/.agents/skills/<name>/SKILL.md` |
| OpenCode | `~/.config/opencode/skills/<name>/SKILL.md` |

## Em português

Skills que ensinam os agentes dos terminais do Amot (Claude Code, Codex,
OpenCode) a ver e agir no canvas. O Amot não tem MCP: a interface é o CLI
`amot`, que já está no PATH de todo terminal aberto pelo Amot.

Instale pelo próprio Amot (o instalador pergunta, e no canvas há
*Preferências > Skills*) ou por estes scripts: `install.ps1` no Windows,
`install.sh` no macOS e no Linux, com `-Agent`/`--agent` para escolher um
agente só.

## License

MIT
