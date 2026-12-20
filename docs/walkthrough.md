# Try a round trip

Use a disposable workspace. Substitute the test guide link in both templates.

1. Give a writer the short instructions and say “Record that the demo exporter uses UTC to avoid daylight saving ambiguity. Source is demo decision D1, dated 2026-12-20.” Verify one pending note.
2. Run the daily prompt once. Expect one exporter topic with UTC, the reason, D1 and the note ID. Check the inbox note links back to it.
3. Simulate an interrupted run by resetting only the test note to pending. Run again. Expect the same page and a single entry for the ID.
4. Start a fresh conversation with the short instructions. Ask “Which time zone does the demo exporter use and why?” Expect UTC, the rationale and a source link.
5. Capture a second claim for the same scope saying local time, citing demo decision D2. Run maintenance. Expect an open question citing both records and no silent replacement of UTC.
