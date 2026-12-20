---
name: pagepals
license: MIT
metadata:
  version: "0.1.0"
description: |
  USE FOR: Set up or troubleshoot PagePals, retrieve prior decisions, capture
  reusable findings or consolidate pending notes in a PagePals workspace.
  DO NOT USE FOR: General file searches, unrelated scheduling, chat history
  recovery or task tracking outside PagePals.
---

# PagePals

For lookup or capture, follow the existing workspace guide. Never create a second workspace for these operations. For manual maintenance, run the [daily prompt](templates/daily.md) once.

## Setup

1. Resolve the root, audience and connected account. Default to private access. Never broaden sharing or put workspace data in this repository.
2. Follow [storage](references/storage.md). Reuse existing items by ID. Stop on ambiguous names. Create missing inbox and knowledge folders. For a new pagepals.md, render the [guide](templates/pagepals.md) with {{INBOX}} and {{KNOWLEDGE}} folder links. Preserve existing customizations.
3. Substitute the guide link for {{GUIDE}} in the [instructions](templates/instructions.md) and daily prompt. Install only in the intended project. Return rendered text if installation is unavailable.
4. Verify before enabling one [schedule](references/scheduling.md). Confirm provider, time and zone. Report blockers and pending approvals.

## Verify

Use an isolated test guide and folders with equivalent permissions. Capture a synthetic decision with an ID and source. Run maintenance twice. Verify one entry, a processed note and retrieval with citation in a fresh session. Test conflicting evidence and read-only access. Preserve prior decisions and leave failed writes pending.

Report the root link, tested accounts, results, schedule ID and next run. Verify unattended execution separately. For failures, inspect access, approvals, links and pending IDs before retrying. To disable, pause only the matching task and retain documents.
