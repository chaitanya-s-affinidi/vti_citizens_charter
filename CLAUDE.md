# Government Feedback Loop

<!-- Add project-specific Claude instructions here. -->

## Skills

Project skills live in `tools/skills/`. Both Claude Code (`.claude/skills/`) and Gemini (`.agent/skills/`) read from the same directory via symlinks.

To add a skill: place it in `tools/skills/<skill-name>/` with a `SKILL.md` file.

## OKF Index (Step 0)

Query the index before loading cold docs:
`bash ~/workspace/tools/common/scripts/query-okf.sh tenants/naadi/ [--type=X] [--status=Y] [--tags=a,b]`.
Domain map: `concepts.okf.yaml` (`query-concepts.sh tenants/naadi --list`).
