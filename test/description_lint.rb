# Run the standalone workflow script with a local replacement for the GitHub API.
require "json"
require "open3"
require "tmpdir"
require "yaml"

step = YAML.load_file(".github/workflows/pr-description-lint.yml")
           .fetch("jobs").fetch("lint").fetch("steps").first
valid = File.read("test/valid-description.md")
cases = {
  "valid" => [valid, nil],
  "missing heading" => [valid.sub("## Problem", ""), 'Missing heading "Problem"'],
  "missing evidence artifact" => [valid.sub("`cmp`", "comparison"), "Evidence line has no artifact"]
}

Dir.mktmpdir do |dir|
  gh = File.join(dir, "gh")
  File.write(gh, <<~'SH')
    #!/bin/sh
    case "$*" in
      "api repos/example/toolkit/pulls/1") printf '%s\n' "$PR_JSON" ;;
      "api --paginate repos/example/toolkit/pulls/1/files --jq .[].filename") echo README.md ;;
      *) exit 2 ;;
    esac
  SH
  File.chmod(0755, gh)

  cases.each do |name, (body, error)|
    env = step.fetch("env").merge(
      "PATH" => "#{dir}:#{ENV.fetch('PATH')}", "GITHUB_STEP_SUMMARY" => nil,
      "REPO" => "example/toolkit", "PR_NUMBER" => "1", "GH_TOKEN" => "",
      "PR_JSON" => JSON.generate(body: body, user: { login: "author" })
    )
    output, status = Open3.capture2e(env, "bash", "-ec", step.fetch("run"))
    expected = error || "PR description follows the template."
    unless status.exitstatus == (error ? 1 : 0) && output.include?(expected)
      abort "#{name} failed (expected #{expected}):\n#{output}"
    end
    puts "Passed: #{name}"
  end
end
