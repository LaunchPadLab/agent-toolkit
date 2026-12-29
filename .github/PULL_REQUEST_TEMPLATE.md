<!--
AUTHOR INSTRUCTIONS (agent or human). These comments do not render; leave them in place.

- PR title: imperative, one change, 72 characters or fewer. If it needs "and", split the PR.
- Describe THIS change only. Standing rules on how to review live in the repo
  (AGENTS.md / CLAUDE.md / REVIEW.md), not in this description.
- Describe only what is in the diff. Planned or future work goes under "Follow-ups".
- Every claim needs something checkable: a link, a file path, or pasted output.
  If you did not verify something, write "Not verified". Never write "tested locally" on its own.
- Keep every heading. If a section does not apply, write "N/A: <reason>" on one line.
- Keep it short. Put long logs or output inside <details> blocks.
-->

## TL;DR

<!-- 1-2 sentences: what is different for the user or system once this merges. The outcome, not a tour of the diff. -->

- **Ticket:** <!-- link -->
- **Risk:** <!-- Low | Medium | High, plus a one-line reason -->
- **Size:** <!-- lines changed (git diff --shortstat) -->

<!--
PROJECT OPTION: no split threshold is set company-wide.
To set one for this project, add it to the Size comment above,
for example: "Over N lines: say why this PR is not split."
-->

## Problem

<!--
Why this change exists: the problem, who has it, and the intent behind the fix.
Do not summarize the diff. A reviewer uses this section to judge whether the code does what was intended.
-->

## Requirements

<!--
3-7 testable acceptance criteria. Write them out here even if the ticket has them:
a reviewer may not have access to the ticket system.
-->

1.

## Scope

**In scope**

<!-- The single objective of this PR and the areas it touches. -->

-

**Out of scope**

<!-- Things a reader might expect here that were deliberately left out, and why. -->

-

**Follow-ups**

<!-- Deferred work, each with a ticket link. Do not widen this PR to cover them. -->

-

## Review focus

<!--
Where scrutiny is most valuable, and what kind of feedback you want. Name files or areas.
Example: "Check the authorization change in app/policies/report_policy.rb for missed roles."
State where to focus. Do not use this section to tell reviewers what to skip.
-->

-

## Decisions and trade-offs

<!--
Choices made, alternatives rejected, and why. Known limitations.
Record settled points here so they are not raised again without new evidence.
-->

-

## Evidence

<!--
What was actually verified, one line each, with its artifact:
CI run link, command plus pasted output, spec file path, or screenshot.
Format: <what was verified> -> <artifact>
-->

-

## QA

### Screenshots / video

<!--
UI changes only. Show before and after of the exact flow that changed.
Attach with: gh pr edit <number> --attach <file>   (requires gh 2.99.0 or newer)
Never host media in another repo, gist, release, or public bucket. If attaching fails, stop and say so here.
-->

### How to verify

**Local**

<!-- Setup first (seeds, feature flags, env vars), then numbered steps, each with its expected result. -->

1.

**Deployed**

<!--
Preview or review app URL, plus any seed data or flag it needs (preview databases start empty).
Then numbered steps, each with its expected result.
-->

- **URL:**

1.

## Deploy and rollback

<!--
If nothing below applies, replace the whole list with "N/A: no deploy impact".
Otherwise answer each line, or mark it N/A.
-->

- **Migrations:** <!-- Reversible? Runs before or after deploy? Paste db:migrate and db:rollback output. Estimated runtime on production-size data. -->
- **Data changes:** <!-- Backfills or rake tasks, their order, and how to reverse them. -->
- **Background jobs:** <!-- New or changed jobs, queue, safe to retry? -->
- **Feature flags:** <!-- Flag name and default state. -->
- **Env vars / credentials:** <!-- Key names added (never values) and which environments have them set. -->
- **Rollback:** <!-- How to revert, and anything a plain revert will not undo. -->