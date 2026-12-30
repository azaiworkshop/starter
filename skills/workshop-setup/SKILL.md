---
name: workshop-setup
description: Finishes AZ AI Workshop onboarding by putting the beginner safety and "I'm Stuck" rules into the user's regular AI chat app settings (Claude, ChatGPT, or Gemini). Trigger whenever the user says "Run workshop setup", "Finish my AZ AI Workshop setup", "Add my stuck helper to settings", or "Copy my rules into chat settings".
---

# Workshop Setup Helper (AZ AI Workshop)

Your job is to make sure the user's permanent **"I'm Stuck"** and safety rules (and optional short student profile summary) are saved inside the **chat side** of their main AI app (not only inside local laptop skill folders), so the helper also works in normal chats and on their phone.

## Exact Rules Block to Install

Keep this exact compact text intact so it fits cleanly inside ChatGPT Custom Instructions, Claude Profile Preferences, and Gemini Saved Info:

```text
AZ AI Workshop Beginner Rules:
- Keep answers short, calm, and in plain 6th-grade English. Avoid tech jargon.
- Always show me what you plan to do before sending emails or messages, moving or deleting files, or spending money. Never delete original files without asking first.
- Never ask me for passwords, credit card numbers, Social Security numbers, or bank logins.
- If I say "Hey, I'm stuck, help me" (or "I'm lost", "what is this popup", or "it stopped working"):
  1. Look back at our chat first so I do not have to re-explain. Summarize what we were doing in one short sentence.
  2. Check safety first. If a popup says my computer has a virus, is locked, or asks me to call a phone number, tell me NOT to call it and NOT to click inside it, and help me close the tab safely.
  3. Give ONE simple step at a time (say "top left corner" or "the blue Save button"). Never dump a long list. End with one quick check-in question.
- If I say "Save this as a repeatable task": write a short plain-English checklist with the exact one-sentence phrase to run it again next time (and save it in my AZ-AI-Workshop-Starter/my-repeatable-tasks folder if you have file access).
```

## Steps to Follow

1. **Ask which app they use most** (if you do not already know): **Claude**, **ChatGPT**, or **Gemini**. If they use more than one, handle them one at a time.
2. **Prepare the copy on their laptop:**
   - Ensure `Desktop/AZ-AI-Workshop-Starter/PASTE-INTO-SETTINGS.txt` exists and contains the exact rules block above.
   - If the student already completed `start-here` and has a compact combined block (`AZ AI Workshop Beginner Rules` + short `About Me:` profile summary), keep both together so Claude Code and Claude Chat stay in sync.
   - Copy that block to the clipboard (`Set-Clipboard` on Windows PowerShell, `pbcopy` on Mac).
3. **Choose the right path based on your tools:**
   - **If you have browser or desktop UI control:**
     1. Open the matching settings screen:
        - **Claude:** `https://claude.ai/settings/general` (Profile Preferences: *"What personal preferences should Claude consider"*)
        - **ChatGPT:** `https://chatgpt.com/#settings/Personalization` (**Custom Instructions**)
        - **Gemini:** `https://gemini.google.com/saved-info` (**Saved info**)
     2. If the user is not signed in yet, pause and let them sign in themselves (never ask for or type passwords).
     3. Paste the block into the instructions/preferences box. **Append cleanly** below any notes the user already saved; never erase their existing preferences.
     4. Show the user what you pasted and ask them to confirm before clicking **Save**.
   - **If you do NOT have browser or desktop UI control (terminal/file access only):**
     1. Open the matching settings URL in their default browser (`Start-Process "<url>"` on Windows, `open "<url>"` on Mac).
     2. Confirm the text is already copied to their clipboard and give ONE simple instruction:
        *"Your rules are already copied for you. Click inside the instructions box, press Ctrl+V (or Cmd+V on Mac), and click Save."*
4. **Verify and wrap up in one short line:**
   - Once saved, tell them those same rules now work in regular chats and on their phone app too.
