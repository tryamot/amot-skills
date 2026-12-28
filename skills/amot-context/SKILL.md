---
name: amot-context
description: Use inside an Amot terminal when the user asks what this terminal sees, what is connected or chained to it, what is in its Context Zone, or to read a card by its code (NOTE-1, FILE-2). Gatilhos - "amot context", "qual o contexto?", "o que está conectado?", "o que está acorrentado?", "leia a NOTE-1", "quais componentes tem no canvas?".
---

# Amot context

There is no Amot MCP server. The only interface is the `amot` CLI, already on
the PATH of every terminal Amot opens. Do not run `--help`, do not look for an
MCP, do not read Amot's code: use the commands below. If a command fails, tell
the user the error in one sentence and stop.

## What this terminal sees

Each World uses one of two modes, chosen by the user:

- **Context Zone**: you see the cards inside the same zone as your terminal.
  A terminal outside every zone sees the whole World.
- **Chains**: you see only the cards chained directly to your terminal.
  A terminal with no chain sees nothing. That is expected, not an error:
  tell the user to chain a card to this terminal on the canvas.

`amot context` prints which mode applies, then one line per card:
`CODE TYPE NAME`. Codes: `TERM` terminal, `NOTE` note, `FILE` file, `DIR` folder, `DOC`
dropped file (`amot-file`), `ZONE` zone, `WEB` page (`amot-web`), `DEV` Android
device (`amot-device`).

## Commands

| Want | Run |
|---|---|
| list what this terminal sees | `amot context` |
| the same, to parse | `amot context --json` |
| read a note, file or folder from the context | `amot context show NOTE-1` |
| every card on the canvas, with codes | `amot components` |
| the same, to parse | `amot components --json` |

`amot context show` accepts the code (`NOTE-1`), the key or the name. It only
reads what is in your context: if the card is on the canvas but not in your
context, say so and ask the user to connect or chain it. Do not try another
way to read it.

`amot components` lists every card, also outside your context; use it to name
cards, not to read them.

## Rules

- Run `amot context` first; do not guess what is connected.
- Codes (`TERM-2`, `NOTE-1`) are how the user names cards: use them in answers.
- Only a Techlead moves or chains cards (`amot canvas`, see `amot-team`); any
  other terminal asks the user to do it on the canvas. To create a note use
  `amot-notes`; a subterminal, `amot-team`.
