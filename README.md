# AZ AI Workshop Starter Kit

Ready-to-use starter kit installed on every student's laptop during **AZ AI Workshop** classes and private 1-on-1 sessions in Goodyear, the West Valley, and Phoenix, AZ.

## New student? Start here first

Open the step-by-step setup guide with big copy buttons for Mac and Windows:

**https://azaiworkshop.com/start**

## First phrase to type inside Claude

After running the one-line install below, open **Claude Desktop**, click the **Code** tab (not Chat), and type:

```text
Start my AI setup
```

You can also paste the text inside `Desktop/AZ-AI-Workshop-Starter/START-HERE-PROMPT.txt` (or [START-HERE-PROMPT.md](START-HERE-PROMPT.md)) straight into any chat window.

## What gets installed

1. **`start-here` setup interview:** Say *"Start my AI setup"*. Your AI asks 2 to 3 short questions at a time, saves your profile directly into `~/.claude/CLAUDE.md` (and mirrors a copy to `Desktop/AZ-AI-Workshop-Starter/my-profile.md`), syncs the rules and short profile summary to your chat app settings, walks through your first easy win one step at a time, and saves it as a repeatable task.
2. **`im-stuck` helper skill:** Say *"Hey, I'm stuck, help me"*. Your AI reads the current chat context, checks safety first (flags scam popups, protects passwords and files), and gives one plain-English step at a time until the problem is fixed.
3. **`repeatable-task` helper skill:** Say *"Save this as a repeatable task"*. Your AI saves a plain-English checklist into `Desktop/AZ-AI-Workshop-Starter/my-repeatable-tasks/` so you can repeat the job anytime with one sentence.
4. **`workshop-setup` onboarding skill:** Say *"Run workshop setup"*. Your desktop AI copies the compact beginner rules (plus your short profile summary, if saved) to the clipboard, opens the right settings screen (**Claude** Profile Preferences, **ChatGPT** Custom Instructions, or **Gemini** Saved info), and either pastes them in directly or leaves them ready for a single `Ctrl+V` / `Cmd+V` and **Save**.
5. **`~/.claude/CLAUDE.md` beginner rules:** Adds the compact `AZ AI Workshop Beginner Rules` block automatically without overwriting any existing notes.
6. **`Desktop/AZ-AI-Workshop-Starter/` quick folder:** Contains `START-HERE-PROMPT.txt`, `PASTE-INTO-SETTINGS.txt`, and `READ-ME-FIRST.txt` (quick help card).
7. **OS helper checks:** Checks if the **Claude in Chrome** extension is installed (opens the Chrome Web Store page if missing), and on Mac opens **Privacy & Security > Accessibility** with a calm 1-line reminder.

## One-line setup (no Git required)

### Windows (PowerShell)
```powershell
$z="$env:TEMP\az-starter.zip"; $d="$env:TEMP\az-starter"; Invoke-WebRequest "https://github.com/azaiworkshop/starter/archive/refs/heads/main.zip" -OutFile $z; Remove-Item -Recurse -Force $d -ErrorAction SilentlyContinue; Expand-Archive -Force $z $d; powershell -ExecutionPolicy Bypass -File "$d\starter-main\install.ps1"
```

### Mac (Terminal)
```bash
curl -fsSL https://github.com/azaiworkshop/starter/archive/refs/heads/main.zip -o /tmp/az-starter.zip && rm -rf /tmp/az-starter && unzip -qo /tmp/az-starter.zip -d /tmp/az-starter && bash /tmp/az-starter/starter-main/install.sh
```

## Optional flags (testing)

- Windows: add `-SkipBrowser` to skip opening the Chrome Web Store tab.
- Mac: add `--no-open` to skip opening System Settings and the Chrome Web Store tab.

## Optional developer install (with Git)

```bash
git clone https://github.com/azaiworkshop/starter.git
```

## Note on AI subscriptions

To let AI perform tasks on a laptop (instead of only chatting on a phone), you need an active paid plan with Claude, ChatGPT/Codex, or Gemini (typically around $20/month billed directly by that company under your own login).

## Need a human?

- **Setup Guide:** https://azaiworkshop.com/start
- **Call (call-only):** (928) 440-0038
- **Email:** john@azaiworkshop.com
- **Web:** https://azaiworkshop.com
