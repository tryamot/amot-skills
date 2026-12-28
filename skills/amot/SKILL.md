---
name: amot
description: Use whenever you run inside an Amot terminal (AMOT_TERMINAL is set) or the user mentions Amot, the canvas, a World, a card code like TERM-2 or NOTE-1, a Context Zone or chains. Entry point - says how to talk to Amot (the `amot` CLI, there is no MCP) and which amot-* skill to open. Gatilhos - "amot", "no canvas", "neste World", "o que é o amot?".
---

# Amot

There is no Amot MCP server. The only interface is the `amot` CLI, already on
the PATH of every terminal Amot opens. Do not run `--help`, do not look for an
MCP, do not read Amot's code: use the commands in these skills. If a command
fails, tell the user the error in one sentence and stop.

## What Amot is

A desktop canvas. Each **World** holds cards: terminals (`TERM-2`), notes
(`NOTE-1`), folders, files and Context Zones. You are an agent running in one
terminal card. What you may read is your **context** (see `amot-context`).

## Your terminal's environment

| Variable | Meaning |
|---|---|
| `AMOT_TERMINAL` | the card of this terminal (commands use it by default) |
| `AMOT_ACTOR` | who acts; pass it as `--by "$AMOT_ACTOR"` |
| `AMOT_WORLD_DB` | the World this terminal belongs to |
| `AMOT_BROKER`, `AMOT_TERMINAL_TOKEN` | used by `amot team` |

Lines starting with `[workspace] ensure_shared` are stderr noise: add `2>/dev/null` (PowerShell: `2>$null`).

## Which skill to open

| The user asks about | Open |
|---|---|
| what this terminal sees, what is connected or chained, a card code | `amot-context` |
| creating or reading a note | `amot-notes` |
| Techlead, subterminals, delegating, a message "[Amot] Tarefa MSG-n" | `amot-team` |
| seeing or operating a web page or a build (screenshot, click, type, eval) | `amot-web` |
| seeing or operating an Android phone or emulator (screenshot, tap, install apk, logcat) | `amot-device` |
| a file the user dropped or pasted (PDF, image, document) | `amot-file` |
| talking to another Techlead, moving or chaining cards, "[Amot] mensagem de" | `amot-techlead` |

## Quick commands

| Want | Run |
|---|---|
| what this terminal sees / every card on the canvas | `amot context` / `amot components` |
| which terminal am I | `amot team whoami` |

## Errors

- `amot: command not found`: you are not in a terminal opened by Amot. Say so.
- "Este terminal pertence a outro World": ask the user to reopen the terminal
  from the canvas.
- "pertence a outro operador": this card belongs to another person; stop.

## What does not exist

No MCP. The CLI creates notes (`amot note add`) and subterminals
(`amot team spawn`); only a Techlead edits notes (`amot note edit`) and moves
or chains cards (`amot canvas`). Say so instead of searching.
