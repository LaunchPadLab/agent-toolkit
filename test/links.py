"""Check local file targets in tracked Markdown, including reference links and images."""

from pathlib import Path
from subprocess import check_output
from urllib.parse import unquote, urlsplit

from markdown_it import MarkdownIt

parser = MarkdownIt()
errors = []
for name in check_output(["git", "ls-files", "-z", "*.md"]).decode().split("\0"):
    if not name:
        continue
    source = Path(name)
    for block in parser.parse(source.read_text()):
        for token in block.children or []:
            href = token.attrGet("href") or token.attrGet("src")
            if not href:
                continue
            url = urlsplit(href)
            if url.scheme or url.netloc or not url.path or url.path.startswith("/"):
                continue
            if not (source.parent / unquote(url.path)).exists():
                errors.append(f"{source}:{block.map[0] + 1}: missing target {href}")

if errors:
    raise SystemExit("\n".join(errors))
print("Local Markdown file targets exist.")
