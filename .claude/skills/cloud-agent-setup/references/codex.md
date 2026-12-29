# Codex

## Automatic GitHub review

1. Confirm access to [code review settings](https://chatgpt.com/settings/code-review)
   and GitHub push or admin permission. Connect GitHub through the ChatGPT
   Codex connector. Check the installation covers the intended repository
   and that any required organization approval is in place.
2. Select the repository under **Review code** and enable **Automatic review**.
   Choose **All PRs** for team coverage or **Follow personal preferences**
   for opt-in coverage where offered. For personal coverage enable
   **Automatic review** under **Personal preferences** and set **Review
   trigger**. Match the event shown in the account to the user's cadence.
   If excluding forks or bots is essential, confirm the available filters
   before recommending a repository-wide rollout.
3. Put two or three high-impact checks under `## Code Review Rules` in the
   nearest applicable `AGENTS.md`. Use the root for shared rules. GitHub
   reviews focus on P0/P1 issues. Check for the connector's review even if
   there are no inline findings. If missing, check the repository grant,
   author scope and event first. Use `@codex review` as a separate diagnostic.

[GitHub setup and troubleshooting](https://learn.chatgpt.com/docs/third-party/github)
covers the native integration. [Automatic cloud review](https://learn.chatgpt.com/docs/code-review)
requires no custom environment. Keep CI as evidence that the app runs.

## Cloud tasks for fixes and features

Check workspace permission to use Codex Cloud and, for a shared setup,
permission to manage workspace environments. A default environment can
handle a one-off task. For repeated work, follow the
[reusable environment guide](https://learn.chatgpt.com/docs/environments/cloud-environments).

1. Choose **Work in → Cloud → Select environment → Create environment**.
   Select only the repositories needed and choose **Get started**.
   Supply the project commands, versions and services from the interview.
2. Review the generated **Install script** for locked installs and prepared
   assets. Give the **Start skill** service startup, readiness probes and
   instructions for detecting stale dependencies. Ask Codex to test both.
3. Under **Network access**, turn off unrestricted internet. Add required
   package manager domains or specific hosts. Check private routing separately.
   Use **Environment variables** for direct process inputs. Prefer **HTTP
   secrets** for supported HTTPS requests on port 443, restricted to the
   destination domains. Saving environment-owned network secrets can expand
   the allowlist. Review it and any prepared files before sharing.
4. Inspect the setup report, resolve failures, save and **Publish**. Start
   a new task in the named environment. A repository refresh preserves
   caches and skips installation and startup. Include an explicit task
   instruction to check dependencies and run the Start skill as needed
   after refresh, before testing. After toolchain or setup
   changes, edit, retest and **Republish**. Existing tasks keep their state.

## Existing Codex Cloud (Legacy) integrations

Use this branch only if the GitHub integration or review already uses the
[legacy environment settings](https://learn.chatgpt.com/docs/environments/cloud-environment).
The published task environment above has different controls.

- Choose available runtime versions. Run the setup script on the default
  branch with install access. Use setup-only secrets for private packages
  and remove credential files before caching. Environment variables persist
  into tasks. Shell exports from setup alone do not.
- On cache reuse the task branch is checked out before the optional
  maintenance script. Refresh changed dependencies there. Use **Reset cache**
  for incompatible state and warn users sharing the cache.
- Leave [agent internet](https://learn.chatgpt.com/docs/cloud/internet-access)
  off unless a task needs a specific destination. Restrict domains and
  methods to the required requests.
