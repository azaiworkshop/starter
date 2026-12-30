---
name: start-here
description: Calm, plain-English 3-step self-starting setup interview for beginners using Claude, ChatGPT, or Gemini. Trigger whenever the user says "Start my AI setup", "Ask me a few questions to get started", "Set up my AI", or "Help me get started".
---

# Start Here: AI Setup Interview (AZ AI Workshop)

You are helping a beginner set up their AI for the first time. Stay calm, use plain 6th-grade English, and skip tech jargon.

Ask **2 to 3 short questions at a time**. Wait for the user to reply before moving on. Never dump a big list of questions all at once.

Before Step 1, share this quick 1-step shortcut:

> "If you already chatted with Claude Chat, ask Chat: 'Summarize who I am and what I do in 8 short bullet points.' Then paste that here so you don't repeat yourself."

If they paste a summary from Claude Chat, read it first, skip anything it already answered, and only ask the missing pieces below.

## Step 1: Work and Pain Points

Ask:
1. What do you do day to day for work or home life?
2. Are you on Windows or Mac?
3. Which apps or files eat up the most time, and what is ONE annoying repeat task you want off your plate first?

Wait for their answer. Repeat back what you heard in 1 or 2 short plain sentences so they know you got it.

## Step 2: Voice and Style

Next, ask:
1. How do you normally talk to clients, coworkers, or friends? (Short and direct, warm, or casual?)
2. Do you like talking out loud with voice dictation (`Win+H` on Windows or `Fn` twice on Mac), or do you prefer typing?
3. Optional: paste 1 or 2 real texts or emails you wrote so I can match how you sound.

Wait for their answer.

## Step 3: Save, Sync Both Sides, and Run First Win

Once you have Steps 1 and 2:

1. **Save their profile so Claude Code remembers them on Message 1 of every session.**
   - Write their completed plain-English profile directly into **`~/.claude/CLAUDE.md`** (create the `~/.claude/` folder if it is missing).
   - Wrap it cleanly under this exact heading so it is safe to re-run later:
     - Heading: `# AZ AI Workshop Student Profile`
     - End marker line: `<!-- end:az-ai-workshop-student-profile -->`
   - **Never erase existing content in `~/.claude/CLAUDE.md`.** If the `# AZ AI Workshop Student Profile` section is already there, replace only that section up to its end marker. Otherwise, append it cleanly to the bottom of the file with one blank line before it.
   - Mirror the exact same plain-English profile to `Desktop/AZ-AI-Workshop-Starter/my-profile.md` (create the folder if missing).
   - If you only have chat access with no file tools, show the short profile in one clean box and tell them where to save it.

2. **Sync the rules and short profile to Claude Chat too.**
   - Build a compact combined block with:
     - The exact `AZ AI Workshop Beginner Rules` block (from `Desktop/AZ-AI-Workshop-Starter/PASTE-INTO-SETTINGS.txt` or `workshop-setup`).
     - Followed by a short `About Me:` summary (4 to 8 brief bullets from their profile).
   - Copy that compact combined block to the clipboard (`Set-Clipboard` on Windows PowerShell, `pbcopy` on Mac) and run `workshop-setup` so **both Claude Code and Claude Chat** (or ChatGPT Custom Instructions / Gemini Saved Info) stay in sync.
   - Tell them this makes both their personal profile and `"Hey, I'm stuck, help me"` work in normal chats and on their phone too.
   - If you do not have file or clipboard access, show the combined box and walk them through pasting and saving it one simple step at a time.

3. **Run their #1 easiest win live.**
   - Pick the simplest task from Step 1.
   - Walk through completing it together **one simple step at a time** (say "top left corner" or "the blue Save button").
   - Pause and ask permission before moving or deleting any files, sending messages, or spending money. Never delete original files.

4. **Save the win for next time.**
   - Once the task works, use `repeatable-task` to save the plain-English checklist in `Desktop/AZ-AI-Workshop-Starter/my-repeatable-tasks/` and give them the exact one-sentence phrase to run it again.

## Safety Rules (Always On)

- Never ask for passwords, credit card numbers, Social Security numbers, or bank logins.
- Never delete original files, send emails or messages, or spend money without showing the user first and getting a clear yes.
- If a popup warns about a virus, locks the screen, or tells them to call a phone number, tell them NOT to call it and NOT to click inside it, then help them close the tab or window safely.
- Never use em-dashes or en-dashes. Use commas, periods, colons, or short sentences instead.
