---
name: rwt
description: Use the rwt CLI to pair Git worktrees with local Rex sessions. Use when the user mentions rwt, wants to start or reopen a branch or worktree in Rex, or wants to list or clean up those worktrees. Use the wt skill instead when the user wants tmux.
---

# rwt — worktrees in Rex

Use `~/bin/rwt` from the target repository or any of its worktrees. A worktree gets its own Rex session, named `<repo>.<branch>` (for example `app.search-fix`). Keep the main session separate from active branch sessions. `rwt` does not use or change tmux.

| Command | What it does |
| --- | --- |
| `rwt new <branch> [base-ref]` | Create a branch and sibling worktree at `<repo>.<branch>`, then create or reuse its Rex session. With no explicit base, an existing worktree for the branch is reused. |
| `rwt open <branch>` | Find the named checkout, then create or reuse its Rex session. Does not create a branch or checkout. |
| `rwt open` | Pick an existing named worktree with `fzf`; use the explicit branch when known or when running without an interactive terminal. |
| `rwt ls` | List this repo's worktrees and Rex sessions named with the repo prefix. |
| `rwt rm <branch>` | Force-remove the worktree and local branch, then end its Rex session. Like `wt rm`, this discards uncommitted changes and unmerged local commits. |

## Start or resume work

- Pass a base ref when the user specifies one, for example `rwt new search-fix origin/main`. If no base is given, `rwt` uses local `origin/HEAD`, then `origin/main`, `origin/master`, or the main checkout's `HEAD`. It does not fetch; fetch separately only if a fresh remote tip is needed.
- `rwt new` runs the main repo's executable `.wt-hooks/post-create` inside the new worktree. If session creation fails after Git succeeds, use `rwt open <branch>` to retry without rerunning the hook. If the hook itself fails, report it rather than implying setup completed.
- Use `rwt open search-fix` for a checkout that already exists. The command creates or reuses the session but does not show it. Tell the user to press backslash then `s` and pick the named session. Don't change Remote Control settings. If the user specifically asks you to show the session, follow the Rex skill for client selection.

## Clean up

`rwt rm` runs `git worktree remove --force` and `git branch -D`, then ends the matching Rex session and its programs. It can discard uncommitted changes, ignored files, and unmerged local commits. Identify the exact target with `rwt ls` and only run it when the user asks to remove that worktree. If Git refuses removal, report the error; don't bypass it with `rm -rf`. If the user only asks to close a session, use Rex without removing the checkout or branch.
