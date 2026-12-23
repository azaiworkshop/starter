#!/usr/bin/env bash
# AZ AI Workshop Starter Kit Installer (Mac / Linux)
# Installs the built-in "I'm Stuck", "Save a Repeatable Task", and "Workshop Setup" helpers,
# plus a Desktop quick folder and clipboard copy for chat app settings.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="$SCRIPT_DIR/skills"

for TARGET in "$HOME/.claude/skills" "$HOME/.agents/skills" "$HOME/.gemini/skills"; do
  mkdir -p "$TARGET/im-stuck" "$TARGET/repeatable-task" "$TARGET/workshop-setup"
  cp "$SKILLS_SRC/im-stuck/SKILL.md" "$TARGET/im-stuck/SKILL.md"
  cp "$SKILLS_SRC/repeatable-task/SKILL.md" "$TARGET/repeatable-task/SKILL.md"
  cp "$SKILLS_SRC/workshop-setup/SKILL.md" "$TARGET/workshop-setup/SKILL.md"
  echo "Installed helper skills into $TARGET"
done

DESKTOP_DIR="$HOME/Desktop/AZ-AI-Workshop-Starter"
mkdir -p "$DESKTOP_DIR/my-repeatable-tasks"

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

If you ever get stuck, lost, or see a confusing box on your screen:

1. Open your AI app (Claude, ChatGPT/Codex, or Gemini).
2. Type or say:

   Hey, I'm stuck, help me.

Your built-in helper will read what you were just doing, check for anything unsafe, and walk you through ONE simple step at a time.

To add these same rules to your regular chat app and phone app, tell your desktop AI:

   Run workshop setup.

Or copy everything inside PASTE-INTO-SETTINGS.txt and paste it into:
- Claude:  Settings > Profile Preferences
- ChatGPT: Settings > Personalization > Custom Instructions
- Gemini:  Settings > Saved info

To save a task you want to repeat later, just say:

   Save this as a repeatable task.

Your saved checklists live right here in the "my-repeatable-tasks" folder.

Need a human?
Email: john@azaiworkshop.com
Web:   https://azaiworkshop.com
EOF

echo ""
echo "Done! AZ AI Workshop starter helpers are installed."
echo "Desktop folder created at: $DESKTOP_DIR"
echo "$CLIPBOARD_MSG You can tell your desktop AI: 'Run workshop setup' to put them into your chat settings."
echo "Try saying to your AI: Hey, I'm stuck, help me."
