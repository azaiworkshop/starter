#!/usr/bin/env bash
# AZ AI Workshop Starter Kit Installer (Mac / Linux)
# Installs the built-in "Start Here", "I'm Stuck", "Save a Repeatable Task",
# and "Workshop Setup" helpers, plus a Desktop quick folder and clipboard copy
# for chat app settings.

set -euo pipefail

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

Walk me through these 3 steps by asking only 2 to 3 short questions at a time. Wait for my reply before moving to the next step. Never dump a big list of questions.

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

Step 3: Save, Wire Rules, and Run My First Win
After I answer Steps 1 and 2:
1. Save a plain-English summary of my answers to Desktop/AZ-AI-Workshop-Starter/my-profile.md (if you have file access; otherwise give it to me in one clean box to save).
2. Walk me through pasting the AZ AI Workshop Beginner Rules into my chat app settings (Claude Profile Preferences, ChatGPT Custom Instructions, or Gemini Saved info) so "Hey, I'm stuck, help me" works in normal chats and on my phone too.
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

if command -v pbcopy >/dev/null 2>&1; then
  printf '%s' "$SETTINGS_BLOCK" | pbcopy
  CLIPBOARD_MSG="Rules copied to your clipboard too."
else
  CLIPBOARD_MSG="Rules saved to PASTE-INTO-SETTINGS.txt on your Desktop."
fi

cat <<'EOF' > "$DESKTOP_DIR/READ-ME-FIRST.txt"
AZ AI WORKSHOP - QUICK HELP CARD
================================

1. FIRST TIME? Start your guided setup:

   Start my AI setup.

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
Web:              https://azaiworkshop.com
Starter Kit:      https://github.com/azaiworkshop/starter
EOF

echo ""
echo "Done! AZ AI Workshop starter helpers are installed."
echo "Desktop folder created at: $DESKTOP_DIR"
echo "$CLIPBOARD_MSG You can tell your AI: 'Start my AI setup' to begin."
echo "Other handy phrases: 'Hey, I'm stuck, help me' | 'Save this as a repeatable task' | 'Run workshop setup'"
