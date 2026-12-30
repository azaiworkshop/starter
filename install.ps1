# AZ AI Workshop Starter Kit Installer (Windows PowerShell)
# Installs the built-in "Start Here", "I'm Stuck", "Save a Repeatable Task",
# and "Workshop Setup" helpers for Claude, Codex/Agents, and Gemini desktop tools,
# adds beginner safety rules to ~/.claude/CLAUDE.md without overwriting existing notes,
# checks for the Claude in Chrome extension, and builds a Desktop quick folder.

param(
  [switch]$SkipBrowser
)

$ErrorActionPreference = "Stop"
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$skillsSrc = Join-Path $scriptDir "skills"

$targets = @(
  (Join-Path $HOME ".claude\skills"),
  (Join-Path $HOME ".agents\skills"),
  (Join-Path $HOME ".gemini\skills")
)

$skillNames = @("start-here", "im-stuck", "repeatable-task", "workshop-setup")

foreach ($target in $targets) {
  New-Item -ItemType Directory -Force -Path $target | Out-Null
  foreach ($skillName in $skillNames) {
    $dest = Join-Path $target $skillName
    New-Item -ItemType Directory -Force -Path $dest | Out-Null
    Copy-Item -Force (Join-Path $skillsSrc "$skillName\SKILL.md") (Join-Path $dest "SKILL.md")
  }
  Write-Host "Installed helper skills into $target"
}

$desktopDir = Join-Path ([Environment]::GetFolderPath("Desktop")) "AZ-AI-Workshop-Starter"
$tasksDir = Join-Path $desktopDir "my-repeatable-tasks"
New-Item -ItemType Directory -Force -Path $tasksDir | Out-Null

$startHerePrompt = @"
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
"@

[System.IO.File]::WriteAllText((Join-Path $desktopDir "START-HERE-PROMPT.txt"), $startHerePrompt + "`r`n", $utf8NoBom)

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

[System.IO.File]::WriteAllText((Join-Path $desktopDir "PASTE-INTO-SETTINGS.txt"), $settingsBlock + "`r`n", $utf8NoBom)

# Add beginner rules into ~/.claude/CLAUDE.md only if not already present
$claudeDir = Join-Path $HOME ".claude"
$claudeMdPath = Join-Path $claudeDir "CLAUDE.md"
New-Item -ItemType Directory -Force -Path $claudeDir | Out-Null

$existingClaudeMd = ""
if (Test-Path $claudeMdPath) {
  $existingClaudeMd = [System.IO.File]::ReadAllText($claudeMdPath, $utf8NoBom)
}

if ($existingClaudeMd -notlike "*AZ AI Workshop Beginner Rules*") {
  $normalizedBlock = $settingsBlock.Replace("`r`n", "`n").Trim()
  if ([string]::IsNullOrWhiteSpace($existingClaudeMd)) {
    $updatedClaudeMd = "# " + $normalizedBlock + "`n"
  } else {
    $updatedClaudeMd = $existingClaudeMd.TrimEnd() + "`n`n# " + $normalizedBlock + "`n"
  }
  [System.IO.File]::WriteAllText($claudeMdPath, $updatedClaudeMd, $utf8NoBom)
  Write-Host "Added AZ AI Workshop Beginner Rules to $claudeMdPath"
} else {
  Write-Host "AZ AI Workshop Beginner Rules already present in $claudeMdPath"
}

try {
  Set-Clipboard -Value $settingsBlock
  $clipboardMsg = "Rules copied to your clipboard too."
} catch {
  $clipboardMsg = "Rules saved to PASTE-INTO-SETTINGS.txt on your Desktop."
}

$readmeText = @"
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
"@

[System.IO.File]::WriteAllText((Join-Path $desktopDir "READ-ME-FIRST.txt"), $readmeText + "`r`n", $utf8NoBom)

# Check for Claude in Chrome extension
$extPath = Join-Path $env:LOCALAPPDATA "Google\Chrome\User Data\Default\Extensions\fcoeoabgfenejglbffodgkkbkcdhcgfn"
$extUrl = "https://chromewebstore.google.com/detail/claude/fcoeoabgfenejglbffodgkkbkcdhcgfn"
$extNote = ""
if (-not (Test-Path $extPath)) {
  if (-not $SkipBrowser) {
    try {
      Start-Process $extUrl | Out-Null
      $extNote = "Opened the Claude in Chrome page so you can click Add to Chrome."
    } catch {
      $extNote = "Install Claude in Chrome from: $extUrl"
    }
  } else {
    $extNote = "Tip: Install Claude in Chrome from: $extUrl"
  }
}

Write-Host ""
Write-Host "Done! Now open Claude Desktop, click the Code tab (not Chat), and type: Start my AI setup"
Write-Host "Desktop folder created at: $desktopDir"
Write-Host "$clipboardMsg"
if ($extNote) {
  Write-Host $extNote
}
Write-Host "Other handy phrases: 'Hey, I'm stuck, help me' | 'Save this as a repeatable task' | 'Run workshop setup'"
