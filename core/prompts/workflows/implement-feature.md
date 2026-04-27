Read the shared project context in this order:

1. `AGENTS.md`
2. `project.manifest.yaml`
3. `docs/meta/setup-brief.md` if it exists
4. `docs/meta/stack-profile.md` if it exists
5. the selected stack packs under `stacks/`
6. the target spec directory under `docs/specs/{feature-name}/`
7. `docs/notes/compliance-review.md` if it exists
8. `docs/notes/privacy-review.md` in older repos that have not migrated yet

Then implement the feature with this workflow:

1. confirm the target spec exists and read:
   - `README.md`
   - `contract.md`
   - `acceptance-tests.md`
   - `compliance-impact.md` or legacy `privacy-impact.md` in older repos
   - `technical-design.md`
   - `implementation-slices.md`
   - `decisions.md`
2. identify the smallest viable implementation slice to ship next
3. if the spec is underspecified, or if the feature changes privacy,
   accessibility, tracking, vendor, exportability, or AI assumptions while
   `compliance-impact.md` or `docs/notes/compliance-review.md` is stale, stop
   and call out the exact gap before coding
4. implement code and tests that satisfy the current slice without overbuilding
5. run the relevant stack-aware validation commands
6. update docs when behavior, workflow, setup assumptions, or compliance
   assumptions changed
7. summarize:
   - what was implemented
   - what remains
   - what was verified

Keep the implementation grounded in the selected stack packs and the checked-in
repo structure. Do not invent new infrastructure or patterns unless the spec or
existing codebase requires them.
