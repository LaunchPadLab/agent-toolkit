---
name: open-pr
description: Open or update a GitHub pull request with a description a reviewer can check against the diff. Fills the PR template with the intent, testable requirements, scope, evidence that was actually run, screenshots for UI changes and deploy notes, then creates the PR with gh. Use this whenever the user asks to open, create, raise, put up, submit or ship a PR, to get a branch up for review, or to write or fix a PR description, and also after pushing fixes to a branch that already has a PR, even if they only say "PR this" or "get this reviewed".
---

# Open a pull request

The PR description is a handoff. The reviewer is usually another agent with no memory of this session and often no access to the ticket. It judges the diff against what the description says was intended. So the description has two jobs: state the intent clearly, and make only claims the reviewer can check.

A thin but true description is better than a full one with a wrong claim. A description that says something the diff does not do costs more review time than it saves, and it teaches reviewers not to trust the next one.

Project rules win. If the repository's `AGENTS.md` or `CLAUDE.md` says how to test, lint, run the app or capture screenshots, follow that over anything here.

## 1. Get set up

- Read `AGENTS.md` / `CLAUDE.md` for the project's test, lint, run and screenshot commands.
- Find the base branch (the repository's default branch unless the user names another) and fetch it. Everything below is measured against `git diff <base>...HEAD`.
- Check the working tree. If you are on the base branch, or there are uncommitted changes, ask whether to branch or commit before going on: the PR can only contain what is committed, and it is the user's call what belongs in it. If nobody is there to ask, leave uncommitted work out and say so in the final report.
- Find the template. Look for `.github/PULL_REQUEST_TEMPLATE.md` in the repo (also the root and `docs/`, any letter case). If the repo has none, the org default applies but is not in the checkout, so fetch it:
  `gh api repos/<org>/.github/contents/.github/PULL_REQUEST_TEMPLATE.md -H "Accept: application/vnd.github.raw"`
  Fetching matters because `gh pr create --body-file` does not apply the template for you. If there is no org default either, use the copy bundled with this skill at `assets/PULL_REQUEST_TEMPLATE.md`, and say in the final report that the repo has no template of its own. Start from real template text every time and do not rebuild the headings from memory: the CI lint matches them exactly, including `### Screenshots / video` and `### How to verify` under `## QA` and the bold `**Ticket:**`, `**Risk:**` and `**Size:**` labels.
- Check that `gh` is signed in (`gh auth status`). If the diff changes UI, also check that it can attach media: `gh pr create --help` lists `--attach` (gh 2.99.0 or newer). If it does not, ask the user to upgrade `gh`; if that cannot happen now, handle it as a failed attach (step 7).

## 2. Understand the change

- Read the whole diff. The diff is what the reviewer sees, so work that happened in this session but is not in the diff (uncommitted, reverted, abandoned) stays out of the description.
- Find the ticket from the branch name, the commits or the user's request. Read it if a tracker tool is connected, and copy its acceptance criteria into the PR, because the reviewer may not be able to open the link.
- The Problem section is the one thing you cannot derive from the diff. If the intent is unclear and the user is present, ask. If nobody is there to ask, write what you know and mark it "Not verified: intent inferred from the diff".

## 3. Check scope before writing

Agents tend to bundle several objectives into one PR, and bundled PRs get rejected more often.

- A PR should have one objective. If the diff holds several unrelated ones, say so and offer to split it before opening anything. Name each objective and the commits or files behind it, so the user can answer in one line.
- Move drive-by refactors and formatting changes out, or list them under "In scope" so they are not a surprise.
- Write the title last: imperative, one change, 72 characters or fewer. If it needs "and", that is a sign to split.

## 4. Gather evidence

Evidence is whatever was actually run in this session, with something the reviewer can open or re-run.

- Run the project's tests and linters for the affected area. Keep the exact command and the summary line of the output.
- For each Requirement, name the test or check that proves it. A Requirement with no proof gets "Not verified", which is a normal and useful thing to write.
- For migrations, run migrate, rollback, then migrate again with the project's command, and keep the output.
- Never write "tested locally" or "all tests pass" without the command and output behind it.
- Before pasting output, remove tokens, credentials and personal data.

## 5. Capture visuals (UI changes only)

Do this when the diff changes anything a user sees: views, components, styles, emails.

Choose the first option that is available:

1. The capture method documented in the project's `AGENTS.md` / `CLAUDE.md`.
2. An existing system test for the flow, with a screenshot taken at the changed step.
3. A browser automation tool available in this session, pointed at the local app.
4. If none of these work, say so in the Screenshots section and give manual steps instead. Do not skip the section silently.

Guidelines:

- Show the exact flow that changed. Include a "before" from the base branch when it is cheap to get; otherwise show "after" only and say so.
- Use seed or development data. Never capture production data or real customer details.
- Save files under `tmp/pr-media/` and do not commit them. If `git check-ignore tmp/pr-media` prints nothing, the project does not ignore `tmp/`, so add `tmp/pr-media/` and `tmp/pr-body.md` to `.git/info/exclude`. That keeps them out of commits without changing the repo for anyone else.
- Prefer still images. Use a short video or GIF only when the change is about motion or a multi-step interaction.

## 6. Write the description

Write the body to `tmp/pr-body.md`, starting from the template text. Keep every heading and the hidden comments. If a section does not apply, write "N/A: <reason>" on one line.

| Section | What goes in it |
|---|---|
| TL;DR | The outcome in 1-2 sentences. Ticket link, or "N/A: no ticket". Risk as Low, Medium or High with a one-line reason. Size from `git diff --shortstat <base>...HEAD`. |
| Problem | Why the change exists and what it is meant to achieve. Not a tour of the diff. |
| Requirements | 3-7 testable criteria, written out in full. |
| Scope | In scope, out of scope, and follow-ups with ticket links. If a follow-up has no ticket, say "no ticket yet" and do not invent one. |
| Review focus | The riskiest part of the change and the kind of feedback wanted. Say where to look, never what to skip. |
| Decisions and trade-offs | Choices made during this session and the alternatives rejected. This is the only place session context survives, and it stops reviewers reopening settled points. |
| Evidence | One bullet per check: `<what was verified> -> <artifact>`. The artifact is a link, a file path, or the command and its output in backticks. An unproven Requirement gets its own bullet ending in "Not verified". |
| QA, Screenshots / video | The images from step 5, or "N/A: no UI change". |
| QA, How to verify | Numbered steps with expected results, for local and deployed. Give the preview URL if one exists; otherwise "N/A: no preview environment". |
| Deploy and rollback | Migrations, data changes, jobs, flags, env var names (never values), and how to roll back. |

Many projects lint the description in CI, and the lint reads it literally. It fails on a missing heading, an empty section, a bare "N/A" with no reason, a Ticket, Risk or Size with no value, a Risk that does not start with Low, Medium or High, and an Evidence bullet with no artifact. Writing to the table above passes it.

Reference each image by its local path, for example `![After: filter applied](tmp/pr-media/after.png)`. `gh` swaps the path for the uploaded URL when the same file is attached. It looks for the path next to the body file first and then in the working directory, so run `gh` from the repository root. Put a video reference alone in its own paragraph so it renders as a player.

## 7. Open or update the PR

- Push the branch.
- Check for an existing PR with `gh pr view --json number,url,body`. If there is one, read its current body first and keep anything a person added, along with image URLs that are already uploaded, then update with `gh pr edit --body-file tmp/pr-body.md` (add `--attach` for new media only).
- Otherwise create it:

```
gh pr create \
  --base <base> \
  --title "<title>" \
  --body-file tmp/pr-body.md \
  --attach tmp/pr-media/before.png \
  --attach tmp/pr-media/after.png
```

- Open it as a draft (`--draft`) when any Requirement is "Not verified", unless the user asked otherwise. A reviewer should not spend time on a PR the author has not finished checking.
- If attaching fails, stop there. Do not upload the media to another repo, a gist, a release, a public bucket or an image host: private screenshots have leaked that way. `gh` still creates or updates the PR with whatever did upload and exits non-zero, so look at the PR before retrying and never run `gh pr create` a second time. Leave a line in the Screenshots section saying the attach failed and where the files are, and tell the user.
- Once CI has started, add the run link to Evidence (`gh pr checks`).

## 8. Check your own work and report

Re-read the body against the diff before finishing:

- Is every claim visible in the diff or backed by an artifact?
- Does each Requirement have an Evidence line or "Not verified"?
- Are there empty headings, leftover placeholders or secrets?

Then tell the user the PR URL, what is "Not verified", and anything they still need to do, such as setting env vars.

## When pushing fixes after review

The description has to stay true to the current diff. After each round of fixes, update Evidence, add newly settled points to "Decisions and trade-offs", and adjust Scope if it changed.
