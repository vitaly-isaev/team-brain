# First run: set up the team brain

You are the AI agent. This file means the team brain is not set up yet.
Follow these steps with the person, then delete this file.

How to talk: simple words, the language the person writes in, **one question at a time**.
Show progress: "Step 2 of 7". Don't build anything before step 4 gets a yes.

## 1. Interview

Say in two lines what will happen (questions, docs, a proposed structure, about 15 minutes
plus reading time). Then ask, one by one, and keep the answers:

1. What is the team called, and what does it do?
2. Who is on the team? For each person: name, role, what they do.
3. What do you work on? Name the main **things** the work is split into: events, clients,
   products, campaigns, courses, deals... Which of them repeat?
4. What do you do again and again every week? (Future skills.)
5. Who outside the team do you work with: partners, clients, suppliers?
6. Where does the information live now: email, Google Drive, Notion, chats, CRM?
7. What is private and must never go to git?
8. Which languages does the team use? Which one for files?
9. What do you want AI to help with first?

Skip what the person already answered. Stop at 9 questions; the docs will tell the rest.

## 2. Docs

Ask the person to drop everything they have into `input/`. Help them export from Google
Docs, Notion, email or chats if they ask. Personal data (email lists, form answers,
CRM exports) goes to `private/`, not `input/`. Wait until they say "done".

## 3. Analysis

Read every file in `input/`. Then show a short summary:

- the main things the work is about (each event, client, product... by name);
- what kind of documents repeat (plans, reports, briefs, invoices...);
- key facts and decisions you found;
- conflicts: two docs that say different things;
- gaps: what is missing and who could know it.

Ask about the conflicts and the most important gaps.

## 4. Propose the structure

Design folders for **this** team, from the interview and the docs. Rules:

- **`context/` always:** who we are, the team (`team.md`), goals, how we work,
  partners, words we use.
- **One top folder per kind of thing** from question 3, named the way the team calls it
  (`events/`, `clients/`, `products/`...). Inside: **one folder per thing**. Dated things
  get the date first: `events/2026.12.10-winter-meetup/`.
- **Each thing's folder starts with `status.md`:** where we are, what's next, who does what,
  open questions. Same set of files in every folder of one kind.
- **`templates/`** for documents that repeat (from the analysis).
- **Skills** for tasks from question 4, the way `AGENTS.md` says (`.agents/skills/` plus a pointer in `.claude/skills/`).
- **`input/`** keeps the originals. **`private/`** for personal data, never in git.
- **Small and flat.** Two levels deep is usually enough. No folder without content.

For ideas, not to copy:

| Team | Could look like |
| --- | --- |
| Event team | `context/`, `events/<date-name>/`, `partners/`, `templates/` (brief, run sheet, report) |
| Agency or freelancers | `context/`, `clients/<client>/`, `offers/`, `templates/` (proposal, report) |
| Startup | `context/`, `product/`, `customers/`, `fundraising/`, `decisions/` |
| Marketing team | `context/`, `campaigns/<date-name>/`, `content/`, `brand/`, `reports/` |

Show the tree with one line about each folder and wait for a yes. Change it as the person
says.

## 5. Build

- Create the folders and files. Write them from the docs, in plain Markdown.
- Mark what you guessed with **(check)**.
- Don't copy the same fact into two files: put it in one place and link to it.
- Write the skills the person agreed to.

## 6. Update `AGENTS.md`

Replace the comment line in `AGENTS.md` with two sections:

- **About this team:** two or three lines, the team, the languages, special rules
  the person gave you.
- **Where things are:** a table, folder → what's in it → which file to read first.

Add new skills to the skills table.

## 7. Privacy, share, sync, finish

1. **Privacy.** Check every file you made against the naughty list. Add the team's
   private folders and file types to `.gitignore`. Ask if the raw files in `input/`
   may go to git; if not, add `input/*` and `!input/README.md` to `.gitignore`.
2. **Share.** Check `git remote -v`:
   - a repo made with "Use this template" is already theirs: check on GitHub it is
     **Private**;
   - no remote, or this template's remote: create a private repo, for example with
     `gh repo create <name> --private --source . --push` (remove the old remote first).
   Check `git config user.name` and `user.email`; if empty, ask and set them.
   Show how to invite the team: "Share with your team" in `README.md`.
3. **Auto sync.** If the person uses VS Code, Cursor, Antigravity or Kiro, help them
   allow automatic tasks: Command Palette, "Tasks: Allow Automatic Tasks", then
   "Developer: Reload Window". This is their own choice: ask first. Then ask them to
   look at the terminal panel for the "Team Brain: auto sync" tab. Windows: check that
   Git for Windows is installed (`bash` comes with it).
4. **Finish.** Delete this file (`SETUP.md`). Commit ("Set up the team brain") and push.
5. **Show daily use:** sync runs by itself; a few prompts from `prompts.md`; what to do
   on a conflict.
