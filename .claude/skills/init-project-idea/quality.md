# Quality criteria

These criteria check the **capture** of the pitch, not a design. A file passes only if every criterion for it is met.

## Every file

- Self-contained: a reader who has not heard the pitch understands it.
- Readable: dictation errors and repetitions fixed; sentences complete.
- Everything not in the pitch is marked: `To confirm (not in the pitch)` for a gap, `To confirm` for an implicit point made explicit or a guess, `unverified` for an external claim or a named tool or concept.
- Nothing added: no component, diagram, step, tool, library, security measure, secret storage, test plan or next step the user did not give.
- Consistent with the other files: same project name, same scope, no contradiction.

## README.md

- Says in a few lines what the project is, for whom, and its status (`idea` when written by this skill).
- Links to `docs/why.md`, `docs/what.md` and `docs/how.md`.
- Summary only; no content that is not in the docs.

## why.md

- States the problem in the user's terms: who has it and when, or `To confirm (not in the pitch)`.
- Current practice, alternatives and accepted limits appear only as the user gave them; otherwise `To confirm (not in the pitch)`.
- Long-term vision and ideas dropped in the pitch are each in their own section, apart from the project's scope.
- Open questions include every vague point and every doubt the user expressed.

## what.md

- One-sentence goal: what the user wants now, not the long-term vision.
- Main use case, inputs, outputs, non-goals and success criteria appear only as far as the pitch tells them; otherwise `To confirm (not in the pitch)`.
- Scope lists only capabilities the user stated, or clearly implied (marked `To confirm`).
- Scope says what the first version includes, as the user said it, or `First version: To confirm (not in the pitch)`.
- What the user puts outside the project is in *Non-goals*.

## how.md

- The user's build ideas, faithfully restated, and nothing else.
- Ideas and open questions are in separate sections.
- If the user gave no idea, the file says so in one line.

## project.yaml

- Exactly three keys: `name`, `status`, `created`.
- `name` is short, kebab-case, and the same name as in the README (`To confirm` in the README if guessed).
- `status` is one of `idea`, `researched`, `designed`. `created` is a date (YYYY-MM-DD).
