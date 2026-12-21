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
- It prints `Note criada: NOTE-3`. The note lands next to this terminal
  (inside its Context Zone) and is chained to it, so it is in your context.
  Tell the user its code.

## Read a note

Notes are read through the context of this terminal:

| Want | Run |
|---|---|
| see which notes this terminal can read | `amot context` |
| read one | `amot context show NOTE-1` |

A note on the canvas that is not in your context cannot be read. Say so and
ask the user to put it in your Context Zone or chain it to this terminal
(see `amot-context`).

## Edit a note (Techlead only)

A Techlead can rewrite the notes of its context, so a loop does not pile up
copies:

| Want | Run |
|---|---|
| replace the text | `amot note edit NOTE-2 "new text"` |
| add to the end | `amot note edit NOTE-2 --append "more text"` |
| change the title | `amot note edit NOTE-2 --title "Title"` |

A terminal that is not a Techlead cannot edit: tell the user. What you save
is readable by `amot context show` right away, from any terminal that has the
note in its context.

## What the CLI cannot do

- list every note's text in one command (use `amot context show` for each);
- edit a note that is not in your context, or from a terminal that is not a
  Techlead.

The user does these on the canvas. Say so instead of searching for a command.
