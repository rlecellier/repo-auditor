# Quality criteria

These criteria check the **capture** of the pitch, not a design. A file passes only if every criterion for it is met.

## Every file

- Self-contained: a reader who has not heard the pitch understands it.
- Readable: dictation errors and repetitions fixed; sentences complete.
- Guesses are marked `To confirm`; external claims not verified are marked `unverified`.
- Everything that is not in the pitch is marked as such: `To confirm (not in the pitch)`, or `To confirm` on an implicit point made explicit.
- Nothing added: no solution, tool, library, architecture, step or next step the user did not give.
- Consistent with the other files: same feature name, same scope, no contradiction.

## feature.yaml

- Exactly four keys: `name`, `type`, `status`, `created`.
- `name` matches the folder name: short, English, kebab-case.
- `type` is a value from the table in `SKILL.md`, or `unknown`.
- `status` is `idea`. `created` is today's date (YYYY-MM-DD).

## why.md

- States the problem the user described, in the user's terms.
- Long-term vision and ideas dropped in the pitch are each in their own section, apart from the feature.
- *Fit with the project* names each conflict with the project's `docs/why.md`, `what.md` and `how.md`.
- Open questions include every vague point and every doubt the user expressed.

## what.md

- One-sentence goal: what the user wants now, not the long-term vision.
- Scope lists only capabilities the user stated, or clearly implied (marked `To confirm`).
- Inputs, outputs, non-goals and success criteria appear only if the pitch talks about them; otherwise `To confirm (not in the pitch)`.

## how.md

- The user's build ideas, faithfully restated, and nothing else.
- Ideas and open questions are in separate sections.
- If the user gave no idea, the file says so in one line.
