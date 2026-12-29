# Capture visuals

Show the changed view, component, style or email with seed or development
data. Keep production data and real customer details out of captures.

1. Use the project's documented capture method first, then an existing system
   test at the changed step, then browser automation against the local app.
2. Capture the same flow on the base and HEAD when feasible. Label each
   image. If only the after image is available, explain why. Prefer stills
   unless motion or multiple steps matter.
3. Save files under `tmp/pr-media/`. Check that Git ignores the media and
   `tmp/pr-body.md`. Add missing patterns to the local Git exclude file
   (`git rev-parse --git-path info/exclude`) so neither is committed.
4. Under **Screenshots / video**, use a local reference such as
   `![After: filter applied](tmp/pr-media/after.png)`. Give each video its
   own paragraph. Keep existing uploaded URLs for unchanged captures.

If capture fails, state why under **Screenshots / video** and give manual
steps with expected results under **How to verify**. Mark any requirement
that still lacks proof `Not verified`.

Return to [the main procedure](../SKILL.md). Upload only when publishing.
