# /commit-dev - Run Gates, Commit, And Warn On Drift

When this command is invoked:

1. summarize the working-tree changes briefly
2. propose a short, accurate commit message and confirm with the user
3. run `scripts/commit-dev` with that message
4. report what was committed, which gates ran, and any drift warnings the
   script surfaced
5. remind the user to push with `git push` and follow up with `/merge-to-main`
   when ready to open a PR

Follow:

- `AGENTS.md`
