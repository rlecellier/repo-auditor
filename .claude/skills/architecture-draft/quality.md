# Quality criteria for architecture.md

The draft passes only if every point is met.

## Traceability

- Every input, output and scope capability of `what.md` appears in a component or a step, or in *Open* with the reason.
- Every idea of `how.md` is used, or listed in *Open* with the reason it is not.
- Every tool comes from `docs/research/landscape.md` (the decision, or a `use` or `maybe` row), or is marked `unverified`.
- Non-goals, constraints and success criteria from `why.md` and `what.md` are respected; none is contradicted (for example, a decision rule that would block a case a success criterion says must pass).

## Content

- An **architecture that can be drawn**: components and how they talk, from the trigger to the result.
- Each **step** names its tool, input and output.
- **Authentication and secrets**: each credential, where it lives, which component reads it. "None" is stated if there is none.
- **Security measures** when the project handles untrusted data or credentials: threat, then measure.
- **Decided** and **Open** are separate. Each decision names its source. Own design choices are marked `To confirm` and appear in *Open*.
- **Research questions** for a future landscape pass are listed, not answered.
- **Ordered next steps**, smallest useful step first.

## Form

- Status says `untested`; snippets are called sketches.
- Same language as the foundation docs.
- About 150 lines or fewer.
