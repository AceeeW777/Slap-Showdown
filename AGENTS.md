# Slap Showdown team instructions

The Executive Producer (project owner) decides scope and approves releases. ChatGPT leads game design, balance and acceptance criteria. Codex leads implementation, verification and technical handoff.

## Before work

Read PROGRESS.md, TASKS.md and BUGS.md, then check GAME_DESIGN.md for relevant rules. Check the current branch and local changes. For Studio work, verify the connected place against PROGRESS.md before editing. Preserve unrelated and unsaved work. Confirm conflicts with the producer.

## Definition of done

After **every completed development task**, including Studio-only changes, update documentation before handing off.

1. Update PROGRESS.md with the result, evidence, remaining risks and next step. Update TASKS.md with completion or follow-up criteria.
2. Append a dated entry under Unreleased in CHANGELOG.md. Distinguish Studio edits from published changes.
3. Update GAME_DESIGN.md when mechanics, values or player experience change. Record new or resolved defects in BUGS.md with reproduction steps and verification evidence.
4. Check the diff and links. Report tests actually run and any blocked checks. Include relevant docs with authorized commits. If access is blocked, retain local updates and report pending sync.

Keep rewards, timing validation and permissions server-authoritative. Use isolated test data for persistence tests. Never commit credentials or player data. Never publish, change visibility or overwrite unrelated work without explicit approval. This documentation repository does not automatically back up Studio changes.
