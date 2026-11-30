---
name: macos-shortcut-automation
description: >-
  Guide and toolkit for building reliable macOS Spotlight-triggered Shortcuts and
  launchd background automations around any local script or CLI workflow. Use when
  the user wants to automate a task on macOS, trigger a script from Spotlight or
  Shortcuts, watch a folder, or fix Shortcuts/Spotlight permission errors.
---

# macOS Shortcut Automation

Turn any local script or CLI task into a **Spotlight-launched macOS Shortcut** (`Cmd + Space` → `<Shortcut Name>` → `Enter`) or an automatic folder watcher.

## 1. Pick the Right Architecture

| Use Case | Pattern | Why |
| :--- | :--- | :--- |
| Script only touches `~/` or non-protected paths | **Direct Shortcut** (`Run Shell Script`) | Simplest setup; zero background plist needed. |
| Script reads/writes **CloudStorage** (`Google Drive`, `iCloud`), `Downloads`, `Documents`, or `Desktop` | **Spotlight Trigger + `launchd` `WatchPaths`** *(Recommended)* | Spotlight runs Shortcuts inside `BackgroundShortcutRunner` XPC, which blocks TCC-protected paths (`Operation not permitted`) even when `Shortcuts.app` has permission. |
| Hands-off automation when new files land in a folder | **`launchd` Watcher** (`RunAtLoad` + `KeepAlive`) | Runs at login and polls or watches without needing manual triggers. |

---

## 2. Build a Shortcut-Friendly Script

Follow these rules when writing the underlying script (Python, zsh, etc.):

1. **Minimize dependencies**: Prefer `/usr/bin/python3` + stdlib or an explicit virtualenv interpreter path (Shortcuts/launchd have a minimal `PATH`).
2. **Always log tracebacks**: Spotlight notifications truncate errors. Wrap entrypoints so exceptions write `traceback.format_exc()` to `~/<job_name>.log`.
3. **Send native notifications**: For `launchd`-backed runs, notify completion with:
   ```python
   subprocess.run(
       ["osascript", "-e", 'display notification "Done" with title "<Shortcut Name>"'],
       stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
   )
   ```
4. **Test standalone first**: Run the script directly in Terminal and confirm exit code `0` and expected outputs before wiring Shortcuts or `launchd`.

---

## 3. Set Up the `launchd` Trigger (Recommended for Protected Folders)

Use the included helper [install_trigger_agent.sh](./scripts/install_trigger_agent.sh) (located in this skill's `scripts/` directory) to register an on-demand `WatchPaths` LaunchAgent that runs in the user's full session (using zero CPU when idle):

```zsh
bash ./scripts/install_trigger_agent.sh \
  "<label>" \
  "$HOME/.<job>_trigger" \
  "/usr/bin/python3" \
  "$HOME/<script>.py"
```

Verify it works before touching Shortcuts:
```zsh
touch "$HOME/.<job>_trigger"
sleep 3
cat "$HOME/<job>.log"
```

---

## 4. Create the macOS Shortcut (Spotlight-Ready)

### Option A: Using "Describe a shortcut" (macOS Tahoe+)
Click **`+`** in **Shortcuts**, then paste into **Describe a shortcut**:
```text
Run the zsh shell script `touch ~/.<job>_trigger` with no input, then show a notification saying "<Job> started".
```
*(For direct mode without `launchd`, replace `touch ~/.<job>_trigger` with your script command.)*

### Option B: Manual Setup
1. Open **Shortcuts** (`Cmd + Space` → `Shortcuts`) and click **`+`**.
2. Rename **`Title`** (top-left) to a short, memorable name (e.g. `My Automation`) — this is the Spotlight command.
3. Add **`Run Shell Script`**:
   - **Shell**: `zsh`
   - **Input**: `Nothing`
   - **Run as Administrator**: **Unchecked** *(if checked, `~` resolves to `/var/root` and prompts for a password)*.
   - **Script**:
     ```zsh
     touch ~/.<job>_trigger
     ```
4. Click **▶ (Play)** once to verify and approve any initial macOS prompts.

### Run Anytime
- **Spotlight**: `Cmd + Space` → type `<Shortcut Name>` → `Enter`.
- **Hotkey** *(optional)*: Click **`i`** (top-right) → **Add Keyboard Shortcut**.

---

## 5. Verification & Troubleshooting

| Symptom | Cause | Fix |
| :--- | :--- | :--- |
| Works in Terminal / `Shortcuts.app`, fails from Spotlight with `Operation not permitted` | `BackgroundShortcutRunner` XPC sandbox blocks `CloudStorage` / `Downloads` | Switch to the **`launchd` `WatchPaths` trigger** pattern (`touch ~/.<job>_trigger`). |
| `~` points to `/var/root` or asks for password | `Run as Administrator` is checked | Uncheck **Run as Administrator** in `Run Shell Script`. |
| `command not found` inside Shortcuts/launchd | Minimal `PATH` | Use full paths (e.g. `/usr/bin/python3`, `/opt/homebrew/bin/...`). |
| `launchd` still gets `Operation not permitted` | Interpreter lacks TCC access | Add `/usr/bin/python3` (or your binary) to **System Settings → Privacy & Security → Full Disk Access**. |
| Error message cut off in notification | macOS notification banner truncation | Check `~/<job>.log` where the script writes full tracebacks. |
