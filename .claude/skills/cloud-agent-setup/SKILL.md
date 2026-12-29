---
name: cloud-agent-setup
description: Interview a maintainer and inspect their project to set up or tune automatic GitHub PR reviews and cloud environments for bug fixes and feature work in Codex, Claude Code, or both.
---

# Set up cloud agents

Deliver a project-specific setup guide in chat. Treat automatic review and
running the application as separate decisions. Only change files, connect
accounts, incur charges or publish work when the user authorizes that action.

Default to the agent running this skill. In Codex, read only the
[Codex guide](references/codex.md). In Claude Code, read only the
[Claude Code guide](references/claude.md). Follow an explicit provider
request instead, loading both guides only when requested. Ask which
provider to configure only if neither the request nor the running agent
identifies one. Both agents share this directory, so its path is ambiguous.

## 1. Inspect the project

Start in the target checkout. Read the project instructions, contributor guide,
review rules and CI workflows. Identify existing review apps or workflows,
their triggers and what they already check. Mark provider dashboard settings
unknown unless you can see them or the user confirms them.

For runnable tasks, follow the CI job and local bootstrap scripts into version
files, manifests, lockfiles, service definitions and example configuration.
Record working directories, commands and source paths. Flag conflicting
versions or missing steps. Inspect scripts before recommending them, especially
ones that reset data or deploy. If there's no checkout, ask for the relevant
sanitized excerpts.

Use variable **names** only for credentials. Never collect secret values, dump
the environment, read private dotfiles or copy local credentials into a setup
script, log or snapshot.

## 2. Interview the maintainer

Show the findings briefly. Ask the unanswered questions in short rounds of
two or three, wait for answers and use them to choose the next round. Offer
concrete choices based on the project. Accept "unknown" and give a way to
check it. Skip questions that cannot change the plan.

- **Scope.** Do you need automatic PR review, bug fixes, feature work or a combination?
  Which repositories, branches and packages are in scope? Which code host
  and organization own them?
- **Account and app settings.** Which plan, roles, GitHub App installations
  and repository grants do you have? Who controls billing and data policies?
  Are hosted execution, private dependencies and network access permitted?
- **Review.** Whose PRs should trigger reviews and when? How should drafts,
  forks, bots and repeat pushes be handled? What budget and existing reviewers
  should we account for? Which two regressions do reviewers often catch?
- **Application.** What must work from a clean checkout? Confirm test mode,
  services, ports, health checks, seed data, background jobs, browser needs
  and which integrations can use fakes. Which tests must pass before handoff?
- **Local machine.** Which OS, architecture, shell and version manager do
  you use? What do you start manually or get from Docker, shell startup,
  local certificates, VPN, private registries or user-level agent settings
  that CI doesn't supply? Which step is slow or unreliable?
- **Access.** Which variable names and hosts are needed during installation
  versus execution? Which can use disposable test values? Who can provision
  the remaining access and who may use the prepared environment?

Check the linked docs for changing eligibility, controls and defaults when
available. Flag unverified options. If a requested trigger, host or access
policy is unsupported, explain the gap and offer an allowed alternative.

## 3. Return the setup

For each requested workflow, give the owner, prerequisites, exact settings
and a verification step. Distinguish required steps from tuning choices.
For both providers, share the project commands once and show where each
provider uses them. Identify overlaps with existing automation. Recommend
one automatic reviewer and a second on demand unless the user wants both.

**Automatic review.** Give the repository scope, trigger, expected exclusions,
cost controls and proposed review rules with file paths. For each rule state
the failure, evidence to cite and any safe exception. Leave repeatable lint
and test gates in CI. A review-only request can finish without app setup.

**Bug fixes and features.** Supply paste-ready commands or configuration for
each applicable field in the provider guide. Include the working directory
and shell. Reuse the project's scripts and translate laptop-only steps into
cloud equivalents. Mark unresolved inputs and withhold unsafe commands.

1. Pin runtimes from project evidence. Install system packages and locked
   dependencies non-interactively. Cache stable tools. Refresh dependencies
   when manifests, lockfiles, runtime or setup scripts change, or installed
   artifacts are absent. Record success only after installation succeeds.
2. Start required services idempotently. Wait for readiness with a timeout,
   prepare an isolated test database and fixtures, then start the app if
   needed. Use fakes for paid or production services. Surface failures.
3. List each variable name, purpose, phase, provider field, allowed host
   and owner. Prefer narrow, short-lived test access. Keep untrusted PR
   code away from credentials and privileged runners.
4. Give the fastest relevant test, lint, build and broader CI commands.
   For fixes, show how to reproduce the failure and rerun after the change.
   For features, map an acceptance case to a test and a user-visible check.

## 4. Verify each requested outcome

Run authorized checks where possible. Label each result local, cloud or
pending, with evidence and the next step for any blocker.

- **Review** — use a representative eligible PR without a mention. Check the
  reviewer or check run on the expected commit, then compare a follow-up
  push with the chosen cadence. A manual review only tests connectivity.
  Check for duplicate runs. To roll back, restore the previous trigger.
- **Execution** — compare a clean setup and a second fresh task using saved
  state. Verify versions, service readiness and a focused test in both.
  Confirm the intended tests actually ran. Report missing entry points,
  skipped suites and zero discovered tests as gaps.
  Check a dependency change refreshes correctly. Record setup and test
  times, then tune the slowest step. Verify a failure is visible when a
  required service is missing. Include how to rebuild stale state.
- Report remaining dashboard actions, access gaps and untested assumptions.
  Never claim a live setup from a proposed configuration or local test.
