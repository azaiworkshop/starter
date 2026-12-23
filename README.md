# AZ AI Workshop Starter Kit

Ready-to-use starter repository installed on every student's laptop during **AZ AI Workshop** classes and private 1-on-1 sessions in the West Valley and Phoenix, AZ.

## What gets installed

1. **`im-stuck` helper skill:** Anytime a student says *"Hey, I'm stuck, help me"*, their AI reads the current chat context, checks safety first (flags scam popups, protects passwords and files), and gives **one plain-English step at a time** until the problem is fixed. Also includes the compact copy-paste chat settings block at the bottom of the skill.
2. **`repeatable-task` helper skill:** Anytime a student says *"Save this as a repeatable task"*, their AI saves a plain-English checklist into `Desktop/AZ-AI-Workshop-Starter/my-repeatable-tasks/` so they can repeat the job anytime with one sentence.
3. **`workshop-setup` onboarding skill:** Anytime a student says *"Run workshop setup"*, their desktop AI copies the compact beginner rules to the clipboard, opens the right settings screen (**Claude** Profile Preferences, **ChatGPT** Custom Instructions, or **Gemini** Saved info), and either pastes them in directly (when browser/UI control is available) or leaves them ready for a single `Ctrl+V` / `Cmd+V` and **Save**.
4. **`Desktop/AZ-AI-Workshop-Starter/PASTE-INTO-SETTINGS.txt`:** Offline copy-paste backup of the exact compact rules block (also copied straight to the clipboard during install).
5. **`Desktop/AZ-AI-Workshop-Starter/READ-ME-FIRST.txt`:** Offline quick-reference card right on their Desktop.

## One-line setup (no Git required)

### Windows (PowerShell)
```powershell
$z="$env:TEMP\az-starter.zip"; $d="$env:TEMP\az-starter"; Invoke-WebRequest "https://github.com/azaiworkshop/starter/archive/refs/heads/main.zip" -OutFile $z; Remove-Item -Recurse -Force $d -ErrorAction SilentlyContinue; Expand-Archive -Force $z $d; powershell -ExecutionPolicy Bypass -File "$d\starter-main\install.ps1"
```

### Mac (Terminal)
```bash
curl -fsSL https://github.com/azaiworkshop/starter/archive/refs/heads/main.zip -o /tmp/az-starter.zip && rm -rf /tmp/az-starter && unzip -qo /tmp/az-starter.zip -d /tmp/az-starter && bash /tmp/az-starter/starter-main/install.sh
```

## Optional developer install (with Git)

```bash
git clone https://github.com/azaiworkshop/starter.git
```

## Note on AI subscriptions

To let AI actually perform tasks on a student's computer (instead of only chatting on a phone), they need an active paid plan with Claude, ChatGPT/Codex, or Gemini (typically around $20/month billed directly by that company under their own login).
