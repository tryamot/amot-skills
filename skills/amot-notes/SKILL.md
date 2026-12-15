---
name: amot-notes
description: Use inside an Amot terminal when the user asks to create a note on the canvas, save something as context or memory, or read what a note says. Gatilhos - "crie uma nota", "anote isso", "salve como contexto", "o que diz a nota?", "leia a nota", "create a note", "save this as a note".
---

# Amot notes

There is no Amot MCP server. The only interface is the `amot` CLI, already on
the PATH of every terminal Amot opens. Do not run `--help`, do not look for an
MCP, do not read Amot's code: use the commands below. If a command fails, tell
the user the error in one sentence and stop.

## Create a note

```sh
amot note add --by "$AMOT_ACTOR" "The text of the note"
```

- `--by "$AMOT_ACTOR"` is required; the variable is already set.
- Quote the whole text. For several lines, put them in one quoted argument.
- It prints `Note criada: NOTE-3` and puts the note next to this terminal,
  inside its Context Zone. Tell the user its code.
- In a World with chains the new note is not chained to you: to read it
  later, ask the user to chain it to this terminal.

## Read a note

Notes are read through the context of this terminal:

| Want | Run |
|---|---|
| see which notes this terminal can read | `amot context` |
| read one | `amot context show NOTE-1` |

A note on the canvas that is not in your context cannot be read. Say so and
ask the user to put it in your Context Zone or chain it to this terminal
(see `amot-context`).

## What the CLI cannot do

- list every note's text, edit, rename, move or delete a note;
- connect or chain a note to a terminal.

The user does these on the canvas. Say so instead of searching for a command.
