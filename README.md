# LaunchPadLab agent toolkit

This toolkit helps developers and coding agents write pull requests that reviewers
can check against the diff. Authors explain the change and link evidence for each
requirement. GitHub Actions checks the description's structure. Reviewers decide
whether the evidence supports the claims.

LaunchPadLab skills extend [Matt Pocock's skills](https://github.com/mattpocock/skills).
Use his plugin directly for shared workflows such as planning, testing and
code review. Use `open-pr` for PRs. It applies Matt's `pr` guidance to the
project's template and handles publishing.

Each project chooses which files to adopt and maintains its own copies. This
repository uses its own template and workflow. Changes here never update other
LaunchPadLab repositories automatically.

## What to use

| Component | Purpose |
| --- | --- |
| [PR template](.github/PULL_REQUEST_TEMPLATE.md) | Prompts authors for intent, scope, evidence, QA steps, and rollback plans. |
| [PR description lint](.github/workflows/pr-description-lint.yml) | Checks headings, required fields, and evidence format. Warns about missing media for UI changes by default. |
| [PR-Agent setup](docs/pr-agent.md) | Add automatic OpenAI reviews while preserving the author's PR description. |
| [Auto Assign](.github/workflows/auto-assign.yml) | Assigns same-repository PRs to their human authors when opened or marked ready for review. Copy the workflow and [configuration](.github/auto_assign.yml) together, keeping both paths. |
| [Open PR skill](.claude/skills/open-pr/SKILL.md) | Guides Claude Code and Codex through inspecting the diff, gathering evidence, and creating or updating a PR with GitHub CLI. |
| [Cloud agent setup skill](.claude/skills/cloud-agent-setup/SKILL.md) | Interviews a maintainer and prepares project-specific settings for automatic PR review, cloud bug fixes and feature work. |
| [Review instructions](templates/REVIEW.md) | Gives Rails reviewers a starting point for checking requirements, authorization, migrations, and other risks. |

## Required plugin for agent skills

Install Matt's official plugin once in each agent you use for `open-pr` or
toolkit maintenance. Skip agents where it's already enabled. The cloud
setup interview, templates, GitHub Actions and review rules work independently
of the plugin.

**Codex**

```sh
codex plugin marketplace add mattpocock/skills
codex plugin add mattpocock-skills@mattpocock
```

**Claude Code**

```sh
claude plugin install mattpocock-skills@claude-plugins-official
```

In a fresh session, confirm the agent can load `mattpocock-skills:pr`.
Toolkit contributors also use `mattpocock-skills:writing-for-agents` to
maintain skills and instructions. Keep upstream skills in the plugin so
updates reach every project without duplicate local copies.

For Matt's tracker and domain workflows, follow his
[per-project setup](https://github.com/mattpocock/skills#installation-30-second-setup)
with `setup-matt-pocock-skills`. The PR extension only needs the plugin's
`pr` skill.

## Install in a project

Run the examples from the **target project's root**. Set `toolkit` to your local
checkout. If a destination already exists, compare the files and merge the parts
you want to keep. The copy commands prompt before overwriting files.

### PR template and GitHub Actions

Install these together so the fields authors see match the checks they run.

```sh
toolkit=/path/to/agent-toolkit
mkdir -p .github/workflows
cp -i "$toolkit/.github/PULL_REQUEST_TEMPLATE.md" .github/
cp -i "$toolkit/.github/workflows/pr-description-lint.yml" .github/workflows/
```

The workflow runs directly in the project with read access to pull requests.
It checks PRs when opened, edited, reopened, updated with new commits, or marked
ready for review. If you previously installed a workflow that calls this toolkit
with `uses:`, replace that caller with the standalone workflow above.

Adjust the workflow's `env` settings for the project.

| Setting | Default behavior |
| --- | --- |
| `SKIP_AUTHORS` | Skips Dependabot and Renovate. Set an empty string to check every author. |
| `UI_PATH_PATTERN` | Matches Rails UI directories and common frontend file extensions. Adjust the regex for your layout. |
| `REQUIRE_MEDIA` | Warns when a UI change lacks media. Set to `"true"` to fail the check instead. |

### Open PR skill

After [plugin setup](#required-plugin-for-agent-skills), add this instruction
to the project's `AGENTS.md` or `CLAUDE.md`. If both agents share `AGENTS.md`,
Claude Code can [import it](https://code.claude.com/docs/en/memory) with
`@AGENTS.md` in `CLAUDE.md`.

> For PR descriptions, creation and updates, use `open-pr`. It loads
> `mattpocock-skills:pr` and applies the project's template and publishing rules.

Copy the whole directory, including `references/` and the
[fallback template](.claude/skills/open-pr/assets/PULL_REQUEST_TEMPLATE.md).
The skill uses the project's template first. When upgrading an older copy,
bring over both reference files with `SKILL.md`.

```sh
mkdir -p .claude/skills
cp -Ri "$toolkit/.claude/skills/open-pr" .claude/skills/
```

For Codex, link to the same skill from its discovery directory. This keeps one
copy of the instructions for both agents.

```sh
mkdir -p .agents/skills
ln -s ../../.claude/skills/open-pr .agents/skills/open-pr
```

Ask for a PR description to get a local draft without pushing or publishing.
Ask to open a draft PR to publish it on GitHub.
Sign in to GitHub CLI before asking the agent to open or update a PR. Attaching
screenshots or video requires `gh` 2.99.0 or newer. Keep project-specific test,
lint, and screenshot commands in the project's `AGENTS.md` or `CLAUDE.md`.

### Cloud agent setup skill

Copy the whole skill, including both provider guides. Add the link for Codex
if you use it.

```sh
mkdir -p .claude/skills
cp -Ri "$toolkit/.claude/skills/cloud-agent-setup" .claude/skills/
mkdir -p .agents/skills
ln -s ../../.claude/skills/cloud-agent-setup .agents/skills/cloud-agent-setup
```

In a fresh session, invoke `$cloud-agent-setup` in Codex or
`/cloud-agent-setup` in Claude Code. The skill defaults to the agent you're
using and loads only its guide. Name another provider or ask for both to
override the default.

The skill checks the repository, asks about missing settings and returns
a guide in chat. Share credential names only. Use the
[Codex guide](.claude/skills/cloud-agent-setup/references/codex.md) and
[Claude Code guide](.claude/skills/cloud-agent-setup/references/claude.md)
to check access and billing before enabling reviews. If you already run
PR-Agent, decide which reviewers should run automatically.

Verify automatic review on an eligible PR without tagging a bot. Separately
start a fresh cloud task and run the project's focused test. Installing the
skill alone leaves provider settings unchanged.

### Review instructions

```sh
cp -i "$toolkit/templates/REVIEW.md" ./REVIEW.md
```

Adapt the Rails checks to the project's stack and add local rules under
**Project-specific rules**. Point reviewers to `REVIEW.md` from the project's
agent instructions.

## Verify the setup

Commit the files you selected. Once the template is on the default branch,
open a draft PR and confirm the description contains the expected headings.
If you installed the skill, ask the agent to draft a local description from
the branch diff. Confirm it uses both skills, preserves the project's headings,
and maps each requirement to evidence or `Not verified`. With the toolkit
template, risk belongs under TL;DR and recovery under Deploy and rollback.
There should be no extra Summary or Merge Danger headings.

To test the workflow, remove the **Problem** heading from the draft and save.
The **PR description** check should report the missing heading. Restore it,
fill in the remaining sections, and save again. The check should rerun without
a new commit.

## Maintain the toolkit

Follow [AGENTS.md](AGENTS.md) when changing the PR format. Keep the template,
bundled fallback, skill, lint rules, and review guidance in sync. Call out which
files existing projects need to update so maintainers can preserve local changes.

The [toolkit checks](.github/workflows/toolkit-checks.yml) run on pull requests
to this repository. To repeat them locally, install actionlint, Ruby and Python 3. Install
`markdown-it-py==4.0.0` in your Python environment.

```sh
cmp .github/PULL_REQUEST_TEMPLATE.md .claude/skills/open-pr/assets/PULL_REQUEST_TEMPLATE.md
actionlint
python3 test/links.py
ruby test/description_lint.rb
```

The link check verifies relative file paths in Markdown links and images.
It skips remote URLs and heading anchors. The description tests run the workflow
script against local examples without calling GitHub.
