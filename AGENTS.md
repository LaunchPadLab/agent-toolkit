# LaunchPadLab agent toolkit

This repository stores shared templates, skills, and review rules for agent-first
development at LaunchPadLab. Write guidance that a developer or coding agent
can use in another repository without access to the conversation that produced it.

## Skill dependencies

Use Matt Pocock's official `mattpocock-skills` plugin for shared engineering
and writing practices. Keep LaunchPadLab extensions focused on what the
project adds. If a required skill is unavailable, report its name and point
to [plugin setup](README.md#required-plugin-for-agent-skills) before continuing
the dependent task.

- When writing skills or agent instructions, load `mattpocock-skills:writing-for-agents`.
- For PR descriptions, creation and updates, use `open-pr`. It loads
  `mattpocock-skills:pr` and applies the project's template and publishing rules.

## Keep shared guidance portable

- Describe the goal, inputs, steps, and how to verify the result in plain Markdown.
  Keep Codex and Claude Code setup, discovery paths, and tool names separate
  from the shared procedure where possible.
- Maintain one source for instructions shared across agents. Point tool-specific
  entry files at that source. Keep bundled assets usable when copied on their own.
- State framework and service dependencies where they apply. For example,
  `templates/REVIEW.md` is a baseline for Rails projects. Keep project-specific
  rules in the consuming project's copy.
- Write review rules that identify an observable problem and the evidence
  needed to report it. Keep examples free of client data and credentials.

## Changing the pull request process

Each project opts in by copying the PR template and workflow into its own
`.github/` tree at the paths below. Keep both files usable without organization
defaults or a call back to this repository.

Read the related files together before changing the PR format.

- `.github/PULL_REQUEST_TEMPLATE.md` defines the description authors fill in.
- `.claude/skills/open-pr/SKILL.md` explains how to gather evidence and write
  the description. Its `assets/PULL_REQUEST_TEMPLATE.md` is the fallback copy.
- `.github/workflows/pr-description-lint.yml` checks PR descriptions in the
  repository where it is installed. Reviewers check whether the evidence supports the claims.
- `templates/REVIEW.md` tells reviewers how to compare the description to the diff.

Keep headings, labels, and evidence conventions consistent across these files.
Flag changes that require consuming repositories to update their copies.

## Verify changes

- Run `git diff --check` and check relative links from the directory where
  each file will be used.
- After editing either PR template, confirm the copies match with
  `cmp .github/PULL_REQUEST_TEMPLATE.md .claude/skills/open-pr/assets/PULL_REQUEST_TEMPLATE.md`.
- For changes to lint rules, check a valid description and one that violates
  the changed rule. For skill changes, walk through a representative task
  using only the declared plugin dependencies and the consuming project's files.
- Report what you checked and any steps you could not verify.
