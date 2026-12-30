#!/usr/bin/env bash
# AZ AI Workshop Starter Kit Installer (Mac / Linux)
# Installs the built-in "Start Here", "I'm Stuck", "Save a Repeatable Task",
# and "Workshop Setup" helpers, adds beginner safety rules to ~/.claude/CLAUDE.md
# without overwriting existing notes, checks for the Claude in Chrome extension,
# opens macOS Accessibility settings (unless --no-open), and builds a Desktop quick folder.

set -euo pipefail

NO_OPEN=0
for ARG in "$@"; do
  case "$ARG" in
    --no-open)
      NO_OPEN=1
      ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="$SCRIPT_DIR/skills"

for TARGET in "$HOME/.claude/skills" "$HOME/.agents/skills" "$HOME/.gemini/skills"; do
  mkdir -p "$TARGET/start-here" "$TARGET/im-stuck" "$TARGET/repeatable-task" "$TARGET/workshop-setup"
  cp "$SKILLS_SRC/start-here/SKILL.md" "$TARGET/start-here/SKILL.md"
  cp "$SKILLS_SRC/im-stuck/SKILL.md" "$TARGET/im-stuck/SKILL.md"
  cp "$SKILLS_SRC/repeatable-task/SKILL.md" "$TARGET/repeatable-task/SKILL.md"
  cp "$SKILLS_SRC/workshop-setup/SKILL.md" "$TARGET/workshop-setup/SKILL.md"
  echo "Installed helper skills into $TARGET"
done

DESKTOP_DIR="$HOME/Desktop/AZ-AI-Workshop-Starter"
mkdir -p "$DESKTOP_DIR/my-repeatable-tasks"

cat <<'EOF' > "$DESKTOP_DIR/START-HERE-PROMPT.txt"
Start my AI setup. You are my calm, plain-English setup helper from AZ AI Workshop.

Keep every answer short, friendly, and in plain 6th-grade English. Skip tech jargon. Never use em-dashes or en-dashes.

First, tell me this shortcut: "If you already chatted with Claude Chat, ask Chat: 'Summarize who I am and what I do in 8 short bullet points.' Then paste that here so you don't repeat yourself."

Walk me through these 3 steps by asking only 2 to 3 short questions at a time. Wait for my reply before moving to the next step. Never dump a big list of questions. Skip anything already answered if I pasted a summary.

Step 1: Work and Pain Points
Ask me:
- What I do day to day for work or home life.
- Whether I am on Windows or Mac.
- Which apps or files eat up the most time, and what is ONE annoying repeat task I want off my plate first.

Step 2: Voice and Style
Ask me:
- How I normally talk to clients, coworkers, or friends (short and direct, warm, or casual).
- Whether I prefer talking with voice dictation (Win+H on Windows or Fn twice on Mac) or typing.
- Optional: ask if I want to paste 1 or 2 real messages I wrote so you can match my voice.

Step 3: Save, Sync Both Sides, and Run My First Win
After I answer Steps 1 and 2:
1. If you have file access, write my plain-English profile into ~/.claude/CLAUDE.md under the heading "# AZ AI Workshop Student Profile" (ended with <!-- end:az-ai-workshop-student-profile -->). Create ~/.claude/ if missing. Never erase existing content in ~/.claude/CLAUDE.md; only replace that managed section if it already exists. Also mirror a copy to Desktop/AZ-AI-Workshop-Starter/my-profile.md. (If you only have chat access, give me my short profile in one clean box to save.)
2. Combine the compact AZ AI Workshop Beginner Rules block with a short "About Me:" summary from my profile, copy it to my clipboard, and run workshop-setup (or walk me through pasting into Claude Profile Preferences, ChatGPT Custom Instructions, or Gemini Saved info) so both Claude Code AND Claude Chat stay in sync.
3. Pick my #1 easiest win from Step 1 and walk me through completing it live, ONE simple step at a time. Wait for me to say done before giving the next step.
4. Once it works, save the steps as a plain-English checklist in Desktop/AZ-AI-Workshop-Starter/my-repeatable-tasks/ (or give me a short checklist to copy) with the exact one-sentence phrase to run it again next time.

Safety rules at all times:
- Never ask me for passwords, credit card numbers, Social Security numbers, or bank logins.
- Never delete original files, send emails or messages, or spend money without showing me first and asking for my yes.
- If I ever see a popup saying my computer has a virus, is locked, or asks me to call a phone number, tell me NOT to call it and NOT to click inside it, and help me close the tab safely.
EOF

SETTINGS_BLOCK="$(cat <<'EOF'
AZ AI Workshop Beginner Rules:
- Keep answers short, calm, and in plain 6th-grade English. Avoid tech jargon.
- Always show me what you plan to do before sending emails or messages, moving or deleting files, or spending money. Never delete original files without asking first.
- Never ask me for passwords, credit card numbers, Social Security numbers, or bank logins.
- If I say "Hey, I'm stuck, help me" (or "I'm lost", "what is this popup", or "it stopped working"):
  1. Look back at our chat first so I do not have to re-explain. Summarize what we were doing in one short sentence.
  2. Check safety first. If a popup says my computer has a virus, is locked, or asks me to call a phone number, tell me NOT to call it and NOT to click inside it, and help me close the tab safely.
  3. Give ONE simple step at a time (say "top left corner" or "the blue Save button"). Never dump a long list. End with one quick check-in question.
- If I say "Save this as a repeatable task": write a short plain-English checklist with the exact one-sentence phrase to run it again next time (and save it in my AZ-AI-Workshop-Starter/my-repeatable-tasks folder if you have file access).
EOF
)"

printf '%s\n' "$SETTINGS_BLOCK" > "$DESKTOP_DIR/PASTE-INTO-SETTINGS.txt"

# Add beginner rules into ~/.claude/CLAUDE.md only if not already present
CLAUDE_DIR="$HOME/.claude"
CLAUDE_MD="$CLAUDE_DIR/CLAUDE.md"
mkdir -p "$CLAUDE_DIR"
touch "$CLAUDE_MD"

if ! grep -q "AZ AI Workshop Beginner Rules" "$CLAUDE_MD"; then
  if [ -s "$CLAUDE_MD" ]; then
    printf '\n\n# %s\n' "$SETTINGS_BLOCK" >> "$CLAUDE_MD"
  else
    printf '# %s\n' "$SETTINGS_BLOCK" > "$CLAUDE_MD"
  fi
  echo "Added AZ AI Workshop Beginner Rules to $CLAUDE_MD"
else
  echo "AZ AI Workshop Beginner Rules already present in $CLAUDE_MD"
fi

if command -v pbcopy >/dev/null 2>&1; then
  printf '%s' "$SETTINGS_BLOCK" | pbcopy
  CLIPBOARD_MSG="Rules copied to your clipboard too."
else
  CLIPBOARD_MSG="Rules saved to PASTE-INTO-SETTINGS.txt on your Desktop."
fi

cat <<'EOF' > "$DESKTOP_DIR/READ-ME-FIRST.txt"
AZ AI WORKSHOP - QUICK HELP CARD
================================

Setup Guide: https://azaiworkshop.com/start

1. FIRST TIME? Open Claude Desktop, click the Code tab (not Chat), and type:

   Start my AI setup

   (Or paste everything from START-HERE-PROMPT.txt into Claude, ChatGPT, or Gemini.)

2. STUCK, LOST, OR SEE A CONFUSING BOX? Type or say:

   Hey, I'm stuck, help me.

   Your built-in helper will read what you were just doing, check for anything unsafe, and walk you through ONE simple step at a time.

3. SAVE A TASK YOU WANT TO REPEAT LATER:

   Save this as a repeatable task.

   Your saved checklists live right here in the "my-repeatable-tasks" folder.

4. PUT THESE SAME RULES INTO YOUR CHAT APP AND PHONE APP:

   Run workshop setup.

   Or copy everything inside PASTE-INTO-SETTINGS.txt and paste it into:
   - Claude:  Settings > Profile Preferences
   - ChatGPT: Settings > Personalization > Custom Instructions
   - Gemini:  Settings > Saved info

Need a human?
Call (call-only): (928) 440-0038
Email:            john@azaiworkshop.com
Setup Guide:      https://azaiworkshop.com/start
Web:              https://azaiworkshop.com
Starter Kit:      https://github.com/azaiworkshop/starter
EOF

# Mac Privacy & Security reminder + optional auto-open
PRIVACY_NOTE=""
if [ "$NO_OPEN" -eq 0 ] && [ "$(uname -s 2>/dev/null || echo unknown)" = "Darwin" ]; then
  open "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility" 2>/dev/null || true
  PRIVACY_NOTE="Mac tip: Switch Claude ON under Accessibility and Screen & System Audio Recording, then click Quit & Reopen if your Mac asks."
fi

# Check for Claude in Chrome extension
EXT_PATH="$HOME/Library/Application Support/Google/Chrome/Default/Extensions/fcoeoabgfenejglbffodgkkbkcdhcgfn"
EXT_URL="https://chromewebstore.google.com/detail/claude/fcoeoabgfenejglbffodgkkbkcdhcgfn"
EXT_NOTE=""
if [ ! -d "$EXT_PATH" ]; then
  if [ "$NO_OPEN" -eq 0 ] && command -v open >/dev/null 2>&1; then
    open "$EXT_URL" 2>/dev/null || true
    EXT_NOTE="Opened the Claude in Chrome page so you can click Add to Chrome."
  else
    EXT_NOTE="Tip: Install Claude in Chrome from: $EXT_URL"
  fi
fi

echo ""
echo "Done! Now open Claude Desktop, click the Code tab (not Chat), and type: Start my AI setup"
echo "Desktop folder created at: $DESKTOP_DIR"
echo "$CLIPBOARD_MSG"
if [ -n "$PRIVACY_NOTE" ]; then
  echo "$PRIVACY_NOTE"
fi
if [ -n "$EXT_NOTE" ]; then
  echo "$EXT_NOTE"
fi
echo "Other handy phrases: 'Hey, I'm stuck, help me' | 'Save this as a repeatable task' | 'Run workshop setup'"
