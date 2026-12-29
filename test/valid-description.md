## TL;DR

Keep both template copies in sync.

- **Ticket:** N/A: maintenance
- **Risk:** Low because only the fallback template changes.
- **Size:** 1 line

## Problem

The fallback omits a heading.

## Requirements

1. Both copies match.

## Scope

Update the bundled fallback.

## Review focus

Check heading order.

## Decisions and trade-offs

Keep the fallback usable on its own.

## Evidence

- Template comparison -> `cmp` exited 0.

## QA

### Screenshots / video

N/A: no UI change

### How to verify

Compare the files and expect no differences.

## Deploy and rollback

Revert the fallback change.
