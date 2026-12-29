---
name: open-pr
description: Extend Matt Pocock's pr skill with the project template when drafting, opening or updating a GitHub pull request.
---

# Open a pull request

First load `mattpocock-skills:pr` from Matt Pocock's official plugin. If it
isn't available, stop before drafting or publishing and ask the user to
[install or enable the plugin](https://github.com/mattpocock/skills#installation-30-second-setup)
for this agent.

Use Matt's guidance for the content. The project template controls the
headings and labels. Write for a reviewer who may lack access to the ticket.
Follow the project's `AGENTS.md` or `CLAUDE.md` for local commands and conventions.

## 1. Choose the outcome

- **Description only** — write or revise the body locally. Stop after the checks
  in step 4. Leave the branch and GitHub unchanged.
- **Publish** — when asked to open a PR (including a draft PR) or update one
  on GitHub, start with the preflight in [Publishing](references/publishing.md).
  Return there after step 4.

## 2. Establish intent and scope

1. Use the requested base or the repository's default branch. Fetch the base
   and use its up-to-date ref for `git diff <base>...HEAD`. Read the whole diff
   and check `git status`. Leave uncommitted work out and report it. If publishing
   from the base branch or including local edits, confirm what to branch or
   commit first, then recheck the diff. Stop on an empty diff.
2. Find the ticket from the request, branch or commits. Read it when accessible.
   Capture the problem, who experiences it and the acceptance criteria in full.
   Ask about unclear intent. If no answer is available, label any inference
   `Not verified: intent inferred from the diff`.
3. Identify the single objective. For unrelated changes, name the files or
   commits behind each objective and offer to split before publishing.
   Account for incidental changes that remain under **In scope**.

## 3. Gather evidence

Run the project's affected tests and linters against the committed change.
If local edits affect the result, use a clean checkout or mark the check
unverified. Save exact commands and output summaries. Redact credentials and
personal data.

- **Changed behavior** — when feasible, run the same scenario with the same
  inputs on the base and HEAD. Record both observed results. If only the
  current result is available, say so and explain why. Never infer a test
  result from the diff.
- **UI or email** — follow [Capture visuals](references/ui-media.md) for
  screenshots or a manual fallback.
- **Migrations** — in a disposable local database, run the project's migrate,
  rollback and migrate sequence. Record each result and any data a rollback loses.

## 4. Write and check the body

Use the project's `PULL_REQUEST_TEMPLATE.md` in `.github/`, the root or `docs/`
in that order, ignoring case. Otherwise use the [bundled template](assets/PULL_REQUEST_TEMPLATE.md)
and report the fallback. Check `.github/workflows/pr-description-lint.yml` for
local requirements and media settings if present.

Start with the template text. Preserve headings, labels, hidden comments and
human additions. Fill each section or write `N/A: <reason>`. Write to
`tmp/pr-body.md` under the project root. Keep it out of commits and preserve
any previous draft before reusing the path. Adapt the following guidance to
the project's sections.

Map the plugin's sections into the template once. Keep the plugin's
standalone headings out of the toolkit body.

| Matt's section | Where it goes in the toolkit template |
| --- | --- |
| Summary | State the outcome in TL;DR. Put the smallest useful visual in TL;DR or Review focus when it clarifies the change. |
| Evidence | Pair observed before and after results under Evidence. Place UI captures under Screenshots / video. |
| Merge Danger | Start Risk with Low, Medium or High and name who or what is exposed. Explain reversibility, persistent effects and recovery steps under Deploy and rollback. |

- **TL;DR** — link the ticket or give a reason for its absence. Take Size
  from `git diff --shortstat <base>...HEAD`.
- **Scope** — link deferred work under Follow-ups or say `no ticket yet`.
- **Review focus** — point to the riskiest decision and the feedback needed.
- **Evidence** — map every Requirement to a check. Use one bullet per check
  in the form `<what was verified> -> <artifact>` with a link, file path or
  command and result. Examples for a checkout change, if observed:
  - Out-of-stock orders avoid charges -> `bin/test checkout` returned
    `1 charge` before and `0 charges` after.
  - Failed payments release reserved inventory -> Not verified
- **QA** — fill **Screenshots / video** even for nonvisual changes
  (`N/A: no UI change`). Give numbered steps with expected results for local
  and deployed verification. Include the preview URL or explain why none exists.

After fixes, refresh Scope, Decisions and trade-offs, and Evidence against
the new diff. Write the title last, imperative and at most 72 characters.

Re-read the body against the diff. Check that each artifact supports the
specific claim, each unproven requirement says `Not verified`, and no
placeholders or secrets remain.

**Description only** ends here. Return the title, body or requested file,
verification gaps and any excluded work. **Publish** continues with
[Publishing](references/publishing.md).
