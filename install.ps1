# AZ AI Workshop Starter Kit Installer (Windows PowerShell)
# Installs the built-in "I'm Stuck" helper, "Save a Repeatable Task" helper,
# and "Workshop Setup" helper for Claude, Codex/Agents, and Gemini desktop tools,
# plus a Desktop quick folder and clipboard copy for chat app settings.

$ErrorActionPreference = "Stop"

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$skillsSrc = Join-Path $scriptDir "skills"

$targets = @(
  (Join-Path $HOME ".claude\skills"),
  (Join-Path $HOME ".agents\skills"),
  (Join-Path $HOME ".gemini\skills")
)

foreach ($target in $targets) {
  New-Item -ItemType Directory -Force -Path $target | Out-Null
  foreach ($skillName in @("im-stuck", "repeatable-task", "workshop-setup")) {
    $dest = Join-Path $target $skillName
    New-Item -ItemType Directory -Force -Path $dest | Out-Null
    Copy-Item -Force (Join-Path $skillsSrc "$skillName\SKILL.md") (Join-Path $dest "SKILL.md")
  }
  Write-Host "Installed helper skills into $target"
}

$desktopDir = Join-Path ([Environment]::GetFolderPath("Desktop")) "AZ-AI-Workshop-Starter"
$tasksDir = Join-Path $desktopDir "my-repeatable-tasks"
New-Item -ItemType Directory -Force -Path $tasksDir | Out-Null

$settingsBlock = @"
AZ AI Workshop Beginner Rules:
- Keep answers short, calm, and in plain 6th-grade English. Avoid tech jargon.
- Always show me what you plan to do before sending emails or messages, moving or deleting files, or spending money. Never delete original files without asking first.
- Never ask me for passwords, credit card numbers, Social Security numbers, or bank logins.
- If I say "Hey, I'm stuck, help me" (or "I'm lost", "what is this popup", or "it stopped working"):
  1. Look back at our chat first so I do not have to re-explain. Summarize what we were doing in one short sentence.
  2. Check safety first. If a popup says my computer has a virus, is locked, or asks me to call a phone number, tell me NOT to call it and NOT to click inside it, and help me close the tab safely.
  3. Give ONE simple step at a time (say "top left corner" or "the blue Save button"). Never dump a long list. End with one quick check-in question.
- If I say "Save this as a repeatable task": write a short plain-English checklist with the exact one-sentence phrase to run it again next time (and save it in my AZ-AI-Workshop-Starter/my-repeatable-tasks folder if you have file access).
"@

Set-Content -Path (Join-Path $desktopDir "PASTE-INTO-SETTINGS.txt") -Value $settingsBlock -Encoding UTF8

try {
  Set-Clipboard -Value $settingsBlock
  $clipboardMsg = "Rules copied to your clipboard too."
} catch {
  $clipboardMsg = "Rules saved to PASTE-INTO-SETTINGS.txt on your Desktop."
}

$readmeText = @"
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
"@

Set-Content -Path (Join-Path $desktopDir "READ-ME-FIRST.txt") -Value $readmeText -Encoding UTF8

Write-Host ""
Write-Host "Done! AZ AI Workshop starter helpers are installed."
Write-Host "Desktop folder created at: $desktopDir"
Write-Host "$clipboardMsg You can tell your desktop AI: 'Run workshop setup' to put them into your chat settings."
Write-Host "Try saying to your AI: Hey, I'm stuck, help me."
