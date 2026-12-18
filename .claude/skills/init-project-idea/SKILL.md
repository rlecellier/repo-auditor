---
name: init-project-idea
description: Turn a spoken or written pitch of a project idea into README.md, docs/why.md, docs/what.md and docs/how.md from templates, in one pass without an interview. Use when the user pitches a new idea, or when one of these files is missing or too thin.
---

# Init project idea

This skill formats an initial pitch. The user explains the idea once, loosely, often by voice. From that pitch alone, produce the four foundation files in one pass. Refining happens later, in another session.

| File | Role | Template |
| --- | --- | --- |
| `README.md` | Entry point: what it is, status, doc index, known limits | `templates/README.md` |
| `docs/why.md` | Why the project exists | `templates/why.md` |
| `docs/what.md` | What we intend to build | `templates/what.md` |
| `docs/how.md` | How we intend to build it | `templates/how.md` |

`quality.md` (same folder as this file) defines what a good version of each file looks like. Read it before writing and again before finishing.

## Workflow

1. **Inventory.** Check which of the four files exist. Compare existing ones with `quality.md`. Classify each as `missing`, `thin` or `ok`. Only write `missing` and `thin` files. Never rewrite an `ok` file.
2. **Read the pitch.** The source is the conversation and any existing README or docs. The pitch is usually enough. Extract the problem, the intent, the approach, the constraints and the decisions already made.
3. **Write now.** Produce the files in order: `why`, `what`, `how`, then `README`. Follow the templates and drop their instructions. Do not wait for more input.
4. **Handle gaps without stalling.**
   - Default: fill the gap with a reasonable guess and mark it `To confirm`. Collect these in the report.
   - Ask a question **only** if a wrong guess would make a whole file useless (for example, the goal itself is unclear). Ask at most **two** questions, once, in a single AskUserQuestion call, and propose a default for each. If the user does not answer, continue with the defaults.
   - Never ask about style, wording, structure or details that can be revised later.
5. **Check.** Re-read each file against `quality.md`, fix failures, then stop. Do not iterate further.
6. **Report briefly.** List the files written, the guesses marked `To confirm`, and the open questions. End there. The user will refine in a later session.

## Rules

- **Format, don't redesign.** Keep the user's intent, wording of decisions and priorities. Do not add features, scope or architecture the pitch did not contain. Where the pitch is silent, say so in `Open questions` instead of inventing.
- **Language:** write in the language of the pitch. Keep the four files consistent.
- **No research.** Do not search the web for tools or competitors. That is the job of `landscape-research`. Needed external facts become open questions in `how.md`.
- **No invented facts.** A claim about an external tool, price, limit or behavior must come from the user, or be marked `unverified`.
- **Status honesty.** `how.md` describes an approach and is marked untested until something has run. The README states the project status.
- **Short.** Prefer a tight page to a long one. If a section has nothing real to say, say so in one line.
