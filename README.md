# Team Brain

A starter folder for working with AI as a team.

One shared folder for your whole team. Every person and every AI agent reads it.
New chat, new person, new agent: nobody starts from zero.

Developers have worked like this for years: one folder in git, everyone in sync.
This template lets anyone do the same, no coding needed.

**You don't design the folders. The agent does.** It asks about your team, reads your
docs and builds a structure that fits *your* work: an event team gets something
different from an agency or a startup.

## Start in 15 minutes

1. **Make your copy.** Click **Use this template** (top right), then
   **Create a new repository**. Pick **Private**.
2. **Get it on your computer.** In your editor: clone the new repository
   (in VS Code: Source Control, Clone Repository). Or in a terminal:

   ```
   git clone https://github.com/<you>/<your-repo>.git
   ```

3. **Open the folder** in a tool with an AI agent (see the list below).
4. **Say hi to the agent:**

   > Let's set up our team brain.

   The agent sees `SETUP.md` and starts. It asks you a few questions, one at a time.
5. **Drop your docs** into `input/` when it asks: exports, notes, emails, decks.

The rest is the agent's job. You check what it built and say what to change.

## How the setup works

While `SETUP.md` is in the folder, the brain is not set up yet. Every agent reads
`AGENTS.md` first, and `AGENTS.md` tells it to run `SETUP.md` before anything else.

| Step | What happens |
| --- | --- |
| 1. Interview | The agent asks about the team, the roles, what you work on, what repeats |
| 2. Docs | You drop your docs into `input/`. The agent reads all of them |
| 3. Analysis | It shows what it found: the main things you work on, facts, gaps, conflicts |
| 4. Structure | It proposes folders for *your* team, one line about each. You say yes or change it |
| 5. Build | It creates the folders and files, writes the map and the rules into `AGENTS.md` |
| 6. Share | It checks privacy, pushes to your private repo, shows how to invite the team |
| 7. Done | It deletes `SETUP.md`. From now on it works by the rules in `AGENTS.md` |

Want to start over? Put `SETUP.md` back from this template.

## Share with your team

Everyone on the team needs a free GitHub account. Then:

1. **Invite.** In your repo on GitHub: **Settings**, **Collaborators**, **Add people**.
   Type their GitHub name or email.
2. **They accept** the invitation from their email.
3. **They get the folder:** sign in to GitHub in their editor (VS Code: the account icon
   at the bottom left), then **Clone Repository** and pick the repo.

On the free plan you can invite as many people as you want to a private repo. Everyone
invited can read and change everything.

Bigger team, or you need roles (some people only read)? Create a free **organization**:
the **+** menu at the top right, **New organization**. Move the repo there and invite
people to the organization once.

The free plan is enough. Paid plans add developer features you don't need here.

## Automatic sync

Nobody needs to remember git. While the folder is open in VS Code, Cursor, Antigravity
or Kiro, `tools/sync.sh` runs every 10 minutes: it saves your changes, gets the team's
changes and sends yours. Claude Code also syncs when a chat starts.
It starts after setup is finished: until then your raw docs stay on your computer.

- **The first time**, the editor asks to allow automatic tasks: Command Palette,
  **Tasks: Allow Automatic Tasks**, then **Developer: Reload Window**. The agent helps
  during setup. Then you see the **Team Brain: auto sync** tab in the terminal panel.
- **A conflict** (two people changed the same lines): the sync stops and sends nothing.
  Tell the agent: "fix the sync conflict".
- **Bigger work** you want to finish first: run the task **Team Brain: pause sync for
  1 hour**. The pause ends by itself.
- Files bigger than 20 MB are not sent: git keeps every version forever.
- Windows needs Git for Windows (it brings `bash`).

## Pick a tool with an agent

Any of these works. If your team already uses one, take that one.

| Tool | What it is |
| --- | --- |
| **VS Code** + an agent extension | A free code editor. Add an agent: Claude Code, Codex or GitHub Copilot |
| **Cursor** | A code editor with an agent built in |
| **Codex** | OpenAI's agent: desktop app, VS Code extension or terminal |
| **Antigravity** | Google's editor where agents do the work |
| **Kiro** | An editor with an agent, from AWS |
| **OpenCode** | A free open-source agent for the terminal, works with many AI models |

Not sure? Start with VS Code and the Claude Code or Codex extension.
Chat apps in the browser (ChatGPT, Claude, Gemini) are not enough here:
the agent must see your folder and change files in it.

Different people on the team can use different tools: they all read the same folder.

## Santa's system, if you were at the talk

| Santa | Your team brain |
| --- | --- |
| The list | Shared files: everyone reads the same facts |
| Elves | AI agents: they do the work first |
| Tools | Skills: a task you do twice becomes a skill |
| Checks it twice | People check the work and make the decisions |
| Naughty list | Private things stay out of git: passwords, personal data |

## What's inside

| Path | What it is |
| --- | --- |
| `README.md` | You are here |
| `SETUP.md` | First run: the agent follows it once, then deletes it |
| `AGENTS.md` | Rules for every AI agent. Grows with your team |
| `CLAUDE.md` | Points Claude Code to `AGENTS.md` |
| `prompts.md` | Prompts to copy: the first one, and a few for every day |
| `input/` | Drop your docs here |
| `.agents/skills/` | Skills for every agent: Google Docs with formatting, screenshots |
| `.claude/` | Short pointers so Claude Code finds the same skills, and its sync on start |
| `tools/sync.sh` | Automatic sync with the team |
| `.vscode/` | Starts the auto sync when you open the folder |
| `.gitignore` | The naughty list: what never goes to git |

## For AI agents

Read `AGENTS.md`. If `SETUP.md` exists, follow it now, before anything else.
