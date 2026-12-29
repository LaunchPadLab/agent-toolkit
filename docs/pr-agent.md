# Add PR-Agent reviews to a GitHub repository

[PR-Agent](https://github.com/marketplace/actions/the-pr-agent) sends PR content,
including diffs, to OpenAI. Confirm the project permits this and has an API
budget. Reviews appear on the PR and leave the author's description intact.

1. In the target repository, open **Settings → Secrets and variables → Actions →
   New repository secret**. Save a project OpenAI API key as `OPENAI_KEY`.
   GitHub supplies `GITHUB_TOKEN` automatically.
2. From the target project's root, copy the [workflow](../.github/workflows/pr-agent.yml)
   from your local toolkit checkout. It works independently of the PR template and lint.

   ```sh
   mkdir -p .github/workflows
   cp -i /path/to/agent-toolkit/.github/workflows/pr-agent.yml .github/workflows/
   ```

3. Commit the file on a branch in the target repository and open a draft PR.
   Confirm **PR-Agent / review** skips the draft. Mark it ready and check for
   a successful run, a review from `github-actions[bot]`, and an unchanged description.

Reviews run when a person opens, reopens, or marks a non-draft PR ready in the
same repository. Forks, bots, comments, and new commits don't trigger reviews.
To review new commits, close and reopen the PR. Each review can incur API charges.

If the job fails, check its Actions log for a missing secret, OpenAI model access
or quota errors, or restrictions on Docker actions and write permissions.
To disable reviews, remove the workflow. Remove the secret if nothing else uses it.

## Optional project settings

Keep the workflow portable. Put project-specific rules in `.pr_agent.toml` at
the target repository's root. PR-Agent already reads the root `AGENTS.md`.

```toml
[pr_reviewer]
extra_instructions = "For permission changes, identify who gains access and cite the affected code."
```

Adapt the rule to your project. The [toolkit configuration](../.pr_agent.toml)
focuses on portable files and workflow security. It hides the tests and effort
sections because most changes here are documentation. Keep test feedback enabled
for application code. Verify the settings on a new PR after merging them into
the default branch.
