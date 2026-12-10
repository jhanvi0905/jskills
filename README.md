# jskills

Skills for Claude Code and Cursor that build software by deciding at the boundary: settle only what blocks the next slice, build it thin, and record the decisions that are hard to undo.

## Skills

You run each of these yourself; the model does not start them on its own.

| Skill | What it does |
|---|---|
| `/propose` | Agree the direction of a change and settle only what blocks the first slice. |
| `/plan-stages` | Cut the agreed direction into thin end-to-end slices. |
| `/decide-at-boundary` | Make a design decision when the build reaches it, from what the code and runs show. |
| `/record-decision` | Write the one full record of a hard-to-reverse decision, with an ID others cite. |
| `/encode-decisions` | Turn recorded decisions into seams, types, guards and tests. |
| `/maps` | Decision maps for specific kinds of systems. Today: agent architecture. |

## Install

```bash
git clone https://github.com/jhanvi0905/jskills.git ~/jskills
~/jskills/scripts/link-skills.sh            # dry run: shows what it would link
~/jskills/scripts/link-skills.sh --apply    # links each skill into ~/.claude/skills and ~/.cursor/skills
```

The script never replaces a folder or link it did not make; it reports a clash and stops. `git pull` updates the skills in place. To remove them:

```bash
~/jskills/scripts/link-skills.sh --uninstall --apply
```

## Contributing

`git config core.hooksPath .githooks` turns on the commit-msg hook.

## License

MIT
