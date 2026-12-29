# Claude Code

## Managed GitHub review

1. Check [eligibility](https://code.claude.com/docs/en/code-review).
   Managed review requires GitHub and a Team or Enterprise organization.
   Zero Data Retention, HIPAA configuration and customer-managed encryption
   keys currently exclude it. Verify the organization's data policy before
   considering another route. Reviews read the diff and surrounding code
   without building or testing. No workflow file or cloud bootstrap is needed.
2. Follow [Code Review setup](https://code.claude.com/docs/en/code-review-setup).
   A Claude Owner or Claude Ship admin enables **Review** under
   **Organization settings → Claude Ship**. A GitHub organization owner
   installs and links the Claude GitHub App for the selected repositories.
   The connected GitHub account needs write access to add each repository.
   Select **Code review** and leave unrelated features unchanged.
3. Check [usage credits and spending limits](https://code.claude.com/docs/en/code-review-costs).
   Reviews draw on organization credits separately from included plan usage.
   Recommend a monthly Code Review cap in [usage settings](https://claude.ai/admin-settings/usage).
   Estimate ongoing cost from the pilot's average cost per run and expected
   monthly runs. Exhausted credits or limits can cause skipped reviews.
   Start with **Standard** and **Once after PR creation** for a cost-conscious
   pilot. This includes reopen and ready-for-review events. Check **Review
   runs** explicitly because newly added repositories can start at **After
   every push**. Choose that for ongoing checks or **Manual** for opt-in use.
4. Merge review-specific guidance into root `REVIEW.md` first. Check
   [branch protection and rule selection](https://code.claude.com/docs/en/code-review-customize)
   to see which default or base branch copy applies. A PR cannot test its
   own edits to these rules. Keep shared conventions in `CLAUDE.md` or
   `AGENTS.md`.
5. Look for the **Claude Code Review** check on a ready, same-repository PR.
   Automatic runs skip drafts and forks. A maintainer with write access can
   request a separate review with `@claude review`.

## Alternative for custom CI triggers or unavailable managed review

If policy permits, offer [Claude Code GitHub Actions](https://code.claude.com/docs/en/github-actions).
Explain runner costs and authentication separately. For GitHub.com, a repository
admin with GitHub CLI signed in can run `/install-github-app` in local Claude
Code. This can store a secret and publish a branch. Choose the PR review
workflow, inspect its permissions and triggers, then merge after approval.

For manual setup, use the linked review example with the Claude GitHub App,
an approved Actions secret such as `ANTHROPIC_API_KEY`, and a `pull_request`
trigger. Include opened and ready-for-review events, adding synchronize for
repeat reviews. Gate privileged jobs to trusted authors on same-repository,
non-draft PRs. Keep credentials away from untrusted checkout scripts. Limit
tools to review and comment, cap runtime and verify the Actions run and
posting permissions. Avoid duplicate managed runs and overlapping mentions.

## Hosted sessions for fixes and features

Confirm [cloud session access](https://code.claude.com/docs/en/claude-code-on-the-web)
for the user's plan, seat and role. Connect GitHub and grant repository access
at [Claude Code](https://claude.ai/code). Select or create an environment.
For organization-hosted runners, check the operator's image and policy before
using any Anthropic-hosted defaults below.

- **Network access** — choose Limited with required registry and service
  domains, or None for offline work. Session environment variables are
  visible to commands and unavailable during setup. For supported hosts use
  scoped network secrets. During setup prefix only the trusted command with
  `with-network-secrets` after checking proxy and host support.
- **Setup script** — review root Bash commands for Ubuntu. Install missing
  stable tools and keep setup under roughly five minutes for snapshot reuse.
  Only the filesystem survives. A running database or container needs
  restarting. Keep required failures visible.
- **Session start** — for supported single-repository sessions, merge a
  `SessionStart` command hook with matcher `startup|resume` into the project's
  `.claude/settings.json`. For cloud-only work guard the script with
  `[ "${CLAUDE_CODE_REMOTE:-}" = true ] || exit 0`, then
  `cd "$CLAUDE_PROJECT_DIR" || exit 1`. Refresh changed dependencies and
  start services only if needed. User-level hooks stay local. For hosted
  multi-repository sessions or project threads that skip repository hooks,
  give the explicit per-repository startup command in the task instructions.
- **Refresh** — save changes and start a new session. Check setup logs,
  verify the hook actually ran or invoke the bootstrap directly, and check
  service readiness again after resume. Change the setup script to rebuild
  stale toolchains. See [cloud environment settings and hook examples](https://code.claude.com/docs/en/cloud-environments).
