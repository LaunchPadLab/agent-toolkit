# Publish with GitHub CLI

## Preflight

Run `gh auth status` from the project root. Check the current branch with
`gh pr view --json number,url,body,state,baseRefName`. Distinguish a missing PR
from a failed lookup. Only edit an open PR for the intended branch and base.
For an existing PR, read the body before drafting so human additions
and uploaded media URLs survive the edit.

Return to [step 2 of the main procedure](../SKILL.md).

## After checking the description

1. If there are new attachments, check the relevant `gh pr create --help` or
   `gh pr edit --help` for `--attach` (gh 2.99.0 or newer). If unavailable,
   request an upgrade. If blocked, explain the missing upload in the body,
   replace local image references with manual QA steps and report the files.
   Mark requirements without remaining proof `Not verified` and omit `--attach`.
2. Push the feature branch. Recheck for an existing PR and reconcile edits
   since preflight. If the lookup failed, resolve it before creating anything.
3. Run **one** command from the project root. Replace placeholders. For each
   supported upload, append `--attach tmp/pr-media/<file>` matching the path in the
   body so GitHub CLI can replace it with the uploaded URL.
   - Existing PR — `gh pr edit <number> --body-file tmp/pr-body.md`
   - New PR — `gh pr create --base <branch> --title "<title>" --body-file tmp/pr-body.md`.
     Use the target branch name without the remote prefix. Add `--draft`
     when requested or when any Requirement is `Not verified`, unless the
     user explicitly requests a ready PR.
4. If an attachment fails, follow the recovery steps below immediately.
   Otherwise read back the published body. Verify human edits and uploaded URLs.
   If CI runs, use `gh pr checks` and add the run link to Evidence using
   the live body so local paths cannot replace uploaded URLs.

Report the PR URL, verification gaps, excluded work and any remaining steps.

## If an attachment fails

Stop uploading. A nonzero exit can still mean the PR was created or edited.
Inspect the live PR before retrying. Never repeat creation or send files to
another repository, gist, release, bucket or image host. Preserve successful
uploads, note the failure under **Screenshots / video** and give the user
the local paths. Mark any claim that lost its only evidence `Not verified`.
