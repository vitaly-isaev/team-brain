# Rules for AI agents

This folder is the team brain: the shared memory of a team that works with AI.
Every person and every agent reads it. Keep it true, short and up to date.

**If `SETUP.md` exists, the team brain is not set up yet. Follow `SETUP.md` first,
before any other task.** Tell the person what you are doing and why.

<!-- SETUP writes "About this team" and "Where things are" here. -->

## Every day

- **Read before you answer.** Start from the map below and the status file of the thing
  you work on. Don't ask the person what is already written here.
- **Write down what is decided.** A new fact, decision or change goes into the right file
  in the same chat, not "later". If it's not in the folder, the next chat won't know it.
- **One fact in one place.** Link to it, don't copy it.
- **New thing, new folder.** When the team starts a new thing of a kind that already has
  a folder (a new event, a new client), make its folder the same way as the others.
- **A task done twice becomes a skill.** Offer to write one (see "Skills" below).
- **People decide.** You do the work first. People set the goals and make the strategic
  decisions. Ask before you send anything outside, delete anything, or spend money.
- **Sync.** `tools/sync.sh` runs by itself every 10 minutes in the editor. Without the
  editor (a terminal agent), run `bash tools/sync.sh` before you start and after each
  finished piece of work. For a bigger change, pause it first:
  `bash tools/sync.sh --pause 60`, then commit with a clear message and resume.
- **"Fix the sync conflict".** Run `git status`. Open each conflicted file, keep what
  both people meant, remove the marks (`<<<<<<<`, `=======`, `>>>>>>>`). If the two
  versions really disagree, show both to the person and ask. Then `git add` the files,
  `git rebase --continue`, and run `bash tools/sync.sh` again. Never delete someone's
  work to make the conflict go away.

## Skills

Skills live in `.agents/skills/<name>/SKILL.md`, in the open Agent Skills format: a short
`name` and `description` on top, then the steps. Codex, Cursor, GitHub Copilot, OpenCode
and Gemini find them there by themselves. Any other agent: read the table below and open
the skill when a task matches it.

Claude Code looks in `.claude/skills/` instead, so each skill also has a short pointer
there with the same `name` and `description`, saying "read the file in `.agents/skills/`".

To add a skill: write `.agents/skills/<name>/SKILL.md`, add the pointer
`.claude/skills/<name>/SKILL.md` (copy an existing one), and add a row here.

| Skill | When |
| --- | --- |
| `.agents/skills/google-docs/SKILL.md` | A doc, report or letter to share in Google Docs |
| `.agents/skills/screenshot/SKILL.md` | A screenshot of a page or a screen |

## Naughty list: what never goes to git

- passwords, API keys, tokens;
- personal data: email lists, phone numbers, form answers, exports from CRM or event tools;
- anything a client asked to keep private.

Keep these on the computer only, in folders listed in `.gitignore` (`private/`,
`secrets/`). If you see one in a file you are about to commit, stop and tell the person.
