# Government Feedback Loop

<!-- Add project-specific Claude instructions here. -->

## Skills

Project skills live in `tools/skills/`. Both Claude Code (`.claude/skills/`) and Gemini (`.agent/skills/`) read from the same directory via symlinks.

To add a skill: place it in `tools/skills/<skill-name>/` with a `SKILL.md` file.
