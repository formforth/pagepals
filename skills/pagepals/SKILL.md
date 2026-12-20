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

For a lookup or capture, open the configured workspace guide and follow its corresponding section. For a manual merge, follow the daily prompt once. Do not provision another workspace for these operations.

## 1. Set up

1. Resolve the intended folder, audience and connected account. For scheduling, resolve one provider, local time and time zone. Ask only for missing choices that affect access or execution. Use an isolated private folder by default. Never broaden sharing to fix access.
2. Follow [storage](references/storage.md). Within the chosen root, find or create two folders named inbox and knowledge and a document named pagepals.md. Reuse existing IDs. Stop on ambiguous names. Keep actual notes, credentials and account links outside this source repository.
3. Populate a new guide from [pagepals.md](templates/pagepals.md), replacing {{INBOX}} and {{KNOWLEDGE}} with stable folder links. Preserve existing guidance on reruns. For updates, compare and merge only requested changes.
4. Replace {{GUIDE}} in [instructions](templates/instructions.md) and [daily](templates/daily.md) with the guide link. Use the user's working language. Install the short instruction only in the intended agent or project. If unavailable, return the rendered text.
5. Follow [scheduling](references/scheduling.md). Run the verification below before enabling unattended writes. If access is missing, return the next required action and the rendered prompt. Never claim registration from prompt generation.

## 2. Verify

Use a unique synthetic topic in an isolated test folder with the same access model. Render a test guide pointing only there. Use the intended writer, scheduler and reader accounts.

- Capture one synthetic decision with an ID and a source. Run the daily prompt twice. Reopen storage and confirm one topic, one occurrence of the ID and a processed note.
- Try a conflicting note. Confirm the original decision survives and the conflict is visible. With read-only access, confirm no note is marked processed.
- In a fresh conversation, retrieve the decision and its source by topic. Remove only disposable fixtures you created, if allowed.
- Report the root link, tested identities, read and write results, schedule ID, time zone, next run and any pending approval. Distinguish a manual test from a verified unattended run. Verify the first scheduled result separately.

For diagnostics, check account, scope, guide links, last run, pending approvals and unresolved inbox IDs before retrying. To disable maintenance, pause only the matching schedule and preserve the documents.
