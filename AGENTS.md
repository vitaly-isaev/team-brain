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
- **A task done twice becomes a skill.** Offer to write it to
  `.claude/skills/<name>/SKILL.md`: a short description on top, then the steps.
  Every agent can read skills from there, not only Claude.
- **People decide.** You do the work first. People set the goals and make the strategic
  decisions. Ask before you send anything outside, delete anything, or spend money.
- **Sync.** `git pull` before work. After a finished piece of work, commit with a clear
  message and push, if the team agreed you do it.

## Skills

| Skill | When |
| --- | --- |
| `.claude/skills/google-docs/SKILL.md` | A doc, report or letter to share in Google Docs |
| `.claude/skills/screenshot/SKILL.md` | A screenshot of a page or a screen |

## Naughty list: what never goes to git

- passwords, API keys, tokens;
- personal data: email lists, phone numbers, form answers, exports from CRM or event tools;
- anything a client asked to keep private.

Keep these on the computer only, in folders listed in `.gitignore` (`private/`,
`secrets/`). If you see one in a file you are about to commit, stop and tell the person.
