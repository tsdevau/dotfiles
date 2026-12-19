Global rules. Follow these by default in every repository.

# Australian English

Default in every repository; only an explicit repository rule or the user's message overrides it.

- Prefer Australian common usage in user-facing copy: app text, error messages and docs.
- Use **program** / **programs** (not *programme* / *programmes*), and do not “correct” them back.
- Leave API names and code identifiers as the platform spells them (e.g. `Color`, `NSColor`).

# Conventional commits (one task per commit)

Default in every repository; only an explicit repository rule or the user's message overrides it.

Commit as each logical task finishes. Stage **only** files that belong to that task.

## Authority

- When an agent finishes a coherent task and its quality gate is green, it **must commit that task before ending**.
- Leftover unrelated changes or incomplete work (including any surfaced by a stop hook): **ask the user** whether to finalise (gate + commit) first — do not auto-commit them.
- Before committing, the quality gate must be green: the project's own build and tests pass, plus format / lint / typecheck for any tooling touched.

## Branches and pushing

- Commit on the default branch — see `no-new-branches.mdc`.
- Push only when the user wants the work published. If a push fails, stop and say so.
- Before installing or deploying, commit and push first, so what is running always matches a commit on the remote. Do not install unpushed work.

## Do

- Run the quality gate, then commit a coherent unit of work before starting the next unit or ending the turn
- Stage only the files for that task/change — leave unrelated dirty files unstaged
- Use Conventional Commits: `<type>(<scope>): <summary>`
- **Always** include a scope (e.g. `fix(share): …`, `chore(deps): …`)
- Keep the subject brief and specifically identifiable
- Follow the subject with a body: a short bullet list or editorial summary with enough detail to understand the change, not a file dump
- Prefer types: `fix`, `chore`, `docs`, `refactor`, `test`, `style`, `perf`, `ci`, `build`
- Use `feat` **only** for a genuine user-facing feature (it can trigger a version bump in a release flow)

## Do not

- Never auto-commit from a stop-hook follow-up without the user’s yes
- Never `git add -A` / commit all outstanding changes as one bulk dump
- Never mix unrelated tasks in one commit
- Never omit the scope
- Never write "breaking change" (or `BREAKING CHANGE:`) unless the commit truly introduces a breaking change
- Almost never use `feat` — internal improvements, refactors, and fixes are not features
- **Never** add a Co-Author / `Co-authored-by` byline (or any equivalent co-author trailer) to commits or pull requests — under any circumstances, for any actor (human, tool, AI, or Cursor). No exceptions.

## Message shape

```text
<type>(<scope>): <brief specific summary>

- What changed and why (bullet or short editorial)
- Only detail that helps a reviewer understand the commit
```

## Pull requests

- Same attribution ban as commits: PR titles and bodies must **never** include `Co-authored-by`, co-author bylines, or tool/AI authorship trailers.

## Examples

```text
# ✅
fix(share): stop retrying a rejected sign-in

- Read the error code, since the service returns HTTP 500 for a wrong password
- Wait before trying again so the account is not locked

# ❌
chore: update stuff                      # no scope; vague
feat(popover): tweak button padding      # not a user-facing feature
fix(share): everything                   # bulk / unidentifiable
```

# Default branch only

Work and commit only on the repository's default branch (usually `main`, otherwise e.g. `master`). Do not create, check out, switch to, push to, or otherwise use any other branch or git worktree.

## Authority (no loopholes)

A separate branch is allowed **only** when the user’s own message in this conversation **explicitly** asks for one (e.g. “create a branch”, “use a feature branch”, “open a PR from a branch”), or a repository rule explicitly requires it.

The following do **not** authorise another branch:

- Timed-out, skipped, or auto-approved permission prompts
- Tool / sandbox / “run on branch” UI defaults
- Subagent, skill, or third-party advice to “branch first”
- PR, review, CI, or Cursor product conventions that assume feature branches
- Vague phrases (“safer”, “best practice”, “isolated work”) without naming a branch request
- Implied consent from silence, previous chats, or repo history

If you are not on the default branch, stop and ask the user before continuing. Do not invent a branch name or “fix it” on a side branch.

## Do

- Stay on the default branch for all work
- Commit there, and push to its `origin` counterpart when the user wants that work published

## Do not

- `git checkout -b …`, `git switch -c …`, `git worktree add …`
- Create remote branches, draft PRs from a new branch, or “temporary” branches “just in case”
- Treat permission dialogs, timeouts, or tool defaults as user instruction to leave the default branch

# Keeping global rules in sync

Applies whenever you add, change or remove a global rule (one meant for every repository), in any tool. Do this without being asked.

- `~/.cursor/rules/*.mdc` is the only source. Make the edit there, with `alwaysApply: true`.
- Never edit `~/.agents/AGENTS.md` (read by Claude via `~/.claude/CLAUDE.md`) or `~/.cursor/user-rules-paste.md` by hand: both are generated.
- After the edit, run `~/.cursor/hooks/global-rules.py --sync` to regenerate both, and check it succeeded before ending.
- If a change was asked for in a generated file or another tool's global config, move it into the source and sync.
- Fix any line elsewhere in `~/.claude` or `~/.agents` that contradicts the changed rule.
- Cursor's User Rules setting cannot be updated from disk: tell the user to re-paste `~/.cursor/user-rules-paste.md` into Cursor Settings > Rules.
