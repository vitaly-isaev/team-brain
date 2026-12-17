#!/usr/bin/env bash
# Team Brain auto sync: save your changes, get the team's changes, send yours.
#
#   bash tools/sync.sh                  sync once
#   bash tools/sync.sh --watch [min]    sync every N minutes (default 10)
#   bash tools/sync.sh --pause [min]    pause auto sync (default 60 min), ends by itself
#   bash tools/sync.sh --resume         end the pause now
#
# Order matters: first commit your own work, then pull, then push. So nothing is
# lost, and a conflict stops the sync instead of being sent to the team.
# It never solves a conflict by itself: it stops and tells you what to do.

set -u
cd "$(dirname "$0")/.." || exit 1

MAX_MB=20
PAUSE_FILE=".git/team-brain-pause"

say() { printf '%s  %s\n' "$(date +%H:%M)" "$*"; }

busy() { [ -d .git/rebase-merge ] || [ -d .git/rebase-apply ] || [ -f .git/MERGE_HEAD ]; }

stop_conflict() {
  say "STOP: conflict. Nothing was sent. Your files are safe."
  git -c core.quotepath=false diff --name-only --diff-filter=U | sed 's/^/      /'
  say "Tell your AI agent: \"fix the sync conflict\". Don't delete anything by hand."
}

sync_once() {
  if [ ! -d .git ]; then say "This folder is not a git repo yet."; return 2; fi

  # Setup not finished: raw docs may still have private things in them
  if [ -f SETUP.md ]; then
    say "Setup is not finished (SETUP.md is here). Auto sync waits until it is done."; return 0
  fi

  # Pause: a person asked for time to finish bigger work
  if [ -f "$PAUSE_FILE" ]; then
    until=$(cat "$PAUSE_FILE" 2>/dev/null || echo 0); now=$(date +%s)
    if [ "$now" -lt "$until" ] 2>/dev/null; then
      say "Paused, $(( (until - now + 59) / 60 )) min left. Skipping."; return 0
    fi
    rm -f "$PAUSE_FILE"; say "Pause is over. Syncing again."
  fi

  # An unfinished conflict from last time: don't touch anything
  if busy || [ -n "$(git diff --name-only --diff-filter=U)" ]; then stop_conflict; return 2; fi

  if [ -z "$(git config user.name)" ] || [ -z "$(git config user.email)" ]; then
    say "STOP: git doesn't know who you are. Ask your AI agent to set your git name and email."
    return 2
  fi

  # 1. Save your own work first
  git add -A
  if ! git diff --cached --quiet; then
    if git diff --cached -U0 | grep -qE '^\+(<<<<<<< |=======$|>>>>>>> )'; then
      git reset -q
      say "STOP: a file still has conflict marks (<<<<<<<). Nothing was saved."
      say "Tell your AI agent: \"finish the sync conflict\"."
      return 2
    fi
    big=""
    while IFS= read -r f; do
      [ -f "$f" ] || continue
      size=$(wc -c < "$f" | tr -d ' ')
      if [ "$size" -gt $((MAX_MB * 1024 * 1024)) ]; then big="$big\n      $f"; fi
    done < <(git -c core.quotepath=false diff --cached --name-only --diff-filter=AM)
    if [ -n "$big" ]; then
      git reset -q
      say "STOP: a file is bigger than $MAX_MB MB. Git keeps it forever, so it is not sent:"
      printf '%b\n' "$big"
      say "Keep big files out of the folder and put a link to them instead."
      return 2
    fi
    areas=$(git -c core.quotepath=false diff --cached --name-only \
      | awk -F/ '{ print (NF > 1 ? $1 : "root") }' | sort -u | head -3 | paste -sd, - | sed 's/,/, /g')
    git commit -q -m "sync($(git config user.name)): $areas" && say "Saved: $areas"
  else
    say "No changes of yours."
  fi

  if [ -z "$(git remote)" ]; then say "No GitHub repo connected yet: saved on this computer only."; return 0; fi

  # 2. Get the team's work. Your work is already saved, so no stash is needed.
  if ! git pull -q --rebase 2>/dev/null; then
    if busy; then stop_conflict; return 2; fi
    say "Could not get updates (offline?). Will try again."; return 1
  fi

  # 3. Send yours
  if git rev-parse --abbrev-ref '@{u}' >/dev/null 2>&1; then git push -q 2>/dev/null
  else git push -q -u origin HEAD 2>/dev/null; fi
  if [ $? -ne 0 ]; then say "Could not send (offline?). Saved here, will try again."; return 1; fi
  say "In sync with the team."
}

case "${1:-}" in
  --pause)
    min=${2:-60}; echo $(( $(date +%s) + min * 60 )) > "$PAUSE_FILE"
    say "Auto sync paused for $min min. It ends by itself. End now: bash tools/sync.sh --resume" ;;
  --resume)
    rm -f "$PAUSE_FILE"; say "Pause ended." ;;
  --watch)
    min=${2:-10}
    say "Auto sync every $min min. Close this terminal tab to stop."
    while true; do
      sync_once; code=$?
      if [ $code -eq 2 ]; then say "Auto sync stopped. Fix the problem above, then reopen the folder."; break; fi
      sleep $(( min * 60 ))
    done ;;
  *)
    sync_once ;;
esac
