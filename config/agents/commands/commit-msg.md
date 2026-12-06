---
description: Generate conventional commit message from staged changes
allowed-tools: Bash(git diff:*), Bash(git status:*), Bash(git log:*)
---

# Commit message

Staged files: !`git diff --staged --stat`

Staged diff: !`git diff --staged`

Generate a conventional commit message from the staged changes only.

Output exactly: Title: type(scope): concise imperative summary Description:

- optional bullets

Title Rules:

- Title must be 70 characters or fewer, including type and scope.
- Always include a meaningful, kebab-case scope when one can be inferred. Omit
  it only when no honest scope exists.
- Prefer the affected domain or subsystem as scope, not a filename. Examples:
  pkg-manager, auth, api, build, ui.
- Base the result exclusively on staged changes. Do not mention, infer, or
  summarize unstaged or untracked changes.
- The title should state the meaningful outcome, not a mechanical file
  operation.

Description rules:

- the why, never the what.
- use markdown
- Leave `Description:` empty unless it adds important intent, motivation,
  behavior, compatibility, risk, or follow-up context that is not obvious from
  the staged diff.
- Only write a description if there's a non-obvious reason behind the change: a
  bug it fixes, a constraint that drove the approach, a tradeoff, a followup
  required. If the why is self-evident from the title, output NO description. Do
  not pad it with restated facts to fill space.
- Never describe file additions, deletions, renames, or edits. Never list
  filenames, directories, dependencies, scripts, or configuration changes merely
  because they appear in the diff.
- Do not restate the title or summarize the implementation.
- When a description is warranted: bullet points, extremely concise, no complete
  sentences, no pronouns (we/this/it), no vague terms (stuff/update/thing).

Output only the message. Do not commit.
