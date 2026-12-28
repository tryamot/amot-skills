---
name: amot-team
description: Use inside an Amot terminal for Techlead work and subterminals - creating an agent or subterminal, delegating a task to other terminals, waiting for answers - and whenever a message "[Amot] Tarefa MSG-n" arrives. Gatilhos - "crie um agente", "crie um subterminal", "delegue", "peça ao TERM-2", "[Amot] Tarefa MSG-", "create a sub-agent", "delegate this".
---

# Amot team

There is no Amot MCP server. The only interface is the `amot` CLI, already on
the PATH of every terminal Amot opens. Do not run `--help`, do not look for an
MCP, do not read Amot's code: use the commands below. If a command fails, tell
the user the error in one sentence and stop.

## Who am I

Run `amot team whoami` first. It says whether this terminal is a **Techlead**
(it can create and command subterminals), a **subterminal** (it receives
tasks) or a plain terminal (no team; the user makes a terminal Techlead on
the canvas).

## You received "[Amot] Tarefa MSG-n"

A task typed into your terminal by Amot. Do the work, then always answer:

| Result | Run |
|---|---|
| done | `amot team reply MSG-3 "what you did, short"` |
| could not do it | `amot team reply MSG-3 --failed "why"` |

`amot team inbox` lists your open tasks. A task failed with "interrompida"
was lost when Amot closed: its Techlead sends it again.

## As a Techlead

| Want | Run |
|---|---|
| create a subterminal | `amot team spawn Frontend` (add `--agent claude`, `codex`, `opencode` or `shell`) |
| list my subterminals | `amot team list` |
| send a task | `amot team ask TERM-2 TERM-3 "the task"` |
| send to all | `amot team ask --all "the task"` |
| send and wait | `amot team ask TERM-2 --wait "the task"` |
| send again after a timeout | same command plus the `--key` the error printed |
| wait for tasks | `amot team wait MSG-1 MSG-2` (first one: `--any`) |
| tasks I sent | `amot team inbox` |
| what a subterminal shows now | `amot team peek TERM-3 --lines 60` |
| cancel a task | `amot team cancel MSG-1` |
| close a subterminal | `amot team close TERM-3` |
| a Web card chained to me | `amot team web localhost:5173` (then `amot-web`) |
| a Device card chained to me | `amot team device` (then `amot-device`) |

Waiting stops after `--timeout` seconds (default 600). Add `--json` to parse
any of them. A repeated `ask` with the same `--key` gives back the same tasks
instead of creating copies. To talk to another Techlead, or to move or chain
cards, open `amot-techlead`.

## Limits

12 subterminals per Techlead; 20 open tasks per subterminal; 32 KiB per task
text (longer: write it to a file and send the path). Write each task so it
stands alone: the subterminal does not see your conversation.
