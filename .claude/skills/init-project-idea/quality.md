# Quality criteria

A file passes only if every criterion for it is met.

## Every file

- Self-contained: a reader who has not seen the conversation understands it.
- States its status (idea, designed, tested) when that matters.
- No filler, no marketing tone, no unexplained jargon.
- Statements that are guesses are marked `To confirm`; external claims not verified are marked `unverified`.
- Consistent with the other two files (same names, same scope, no contradictions).

## README.md

- A newcomer understands in under a minute what the project is, its status and its limits.
- States the **status** honestly (idea, design or prototype) and what exists today.
- Links to `docs/why.md`, `docs/what.md` and `docs/how.md`.
- Does not repeat the docs: summary only.
- Lists what the project is **not** or does not guarantee.

## why.md

- Describes a **concrete problem**, with who suffers from it and when, not a generic ambition.
- Explains **why existing practice is not enough**.
- Records **rejected alternatives** and the reason for each. A decision without its alternatives is incomplete.
- States the **accepted limits**: what the project will not solve and what residual risk remains.
- Contains no solution details (those belong in `how.md`).

## what.md

- One-sentence **goal**.
- A **main use case** told as a sequence of steps, from trigger to result.
- **Inputs and outputs** are named and typed (what goes in, what comes out, in what form).
- **Scope** is a list of capabilities, each testable.
- **Non-goals** are explicit and not trivial (things someone could reasonably expect).
- **Success criteria** are observable: a third person could check them with a test or a demo.
- Contains no implementation choices unless they are constraints.

## how.md

- Gives an **architecture** that can be drawn: components and how they talk.
- Each step names the **tool, input and output**, not only the intention.
- Covers **authentication and secrets**, and **security measures** when the project handles untrusted data or credentials.
- Separates what is **decided** from what is an **open question**. Open questions are listed, not hidden.
- Ends with **ordered next steps**, smallest useful step first.
- Marks itself **untested** until something has run.
- Code or config snippets are sketches and say so.
