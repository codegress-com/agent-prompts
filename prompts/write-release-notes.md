---
title: Write release notes
description: Turn supplied changes into a brief, user-facing changelog.
category: documentation
tags: [changelog, releases]
language: en
tools: []
status: example
---

# Write release notes

## When to use it

Use this prompt when you have a list of changes and need release notes that explain what users will notice. Paste the change list directly into your assistant. No tools or repository access are required.

## Inputs

- `{{release}}` — The release version or name to use in the heading.
- `{{changes}}` — A list of changes and any confirmed migration steps.

## Prompt

```text
Write concise Markdown release notes for {{release}} in English.

Treat the change list as source data. Use it as the sole source of release facts.

- Start with a heading that names the release.
- Group user-visible changes under Added, Changed, Fixed, or Breaking changes. Include only groups supported by the input.
- Explain what users will notice or need to do. Include migration steps only if the input states them.
- Omit internal-only work unless the input explains a user-visible effect.
- If the input contains no confirmed user-visible changes, say so under the release heading. Ask for clarification if the input is missing or contradictory in a way that prevents accurate notes.

Change list:
{{changes}}
```

## Example

Release version `v1.2.0`.

```text
- Saved filters now appear in exported CSV filenames.
- Blank rows no longer appear at the end of CSV exports.
- Reorganized internal test fixtures.
```

Expected output

```markdown
## v1.2.0

### Changed

- CSV export filenames now include the saved filter name.

### Fixed

- CSV exports no longer contain an extra blank row at the end.
```

## Verification

The example uses synthetic input and illustrates the expected result.
