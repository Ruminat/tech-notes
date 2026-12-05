### Codex CLI

#### Default model

Add these settings at the top level of `~/.codex/config.toml`, before any table headers. New sessions use GPT-6.2 Sol with medium reasoning effort.

```toml
model = "gpt-6.2-sol"
model_reasoning_effort = "medium"
```

#### Edit prompts in Zed

On Windows with WSL, install [the editor launcher](./Zed/codex-editor-wsl.sh) from the repository root.

```bash
install -Dm755 Software/Zed/codex-editor-wsl.sh ~/.local/bin/codex-zed-editor
```

Add this function to `~/.bashrc`. Set `ZED_WINDOWS_LOCALAPPDATA` to your Windows profile's LocalAppData path as seen from WSL.

```bash
codex() {
  ZED_WINDOWS_LOCALAPPDATA="/mnt/c/Users/<Windows-user>/AppData/Local" \
    VISUAL="$HOME/.local/bin/codex-zed-editor" \
    EDITOR="$HOME/.local/bin/codex-zed-editor" \
    command codex "$@"
}
```

The launcher copies the draft to a temporary Windows file and opens it in an existing local Zed window. Once you save and close the tab, it copies the edited text back to Codex and removes the temporary copy.

On macOS, follow the [Zed prompt editor setup](./Zed.md#edit-cli-prompts-in-zed).

Start Codex from a new terminal or reload Bash with `source ~/.bashrc` before launching it. Press `Ctrl+G` in the prompt composer, edit and save the draft in Zed, then close the draft tab to return to Codex.


#### Status line and WSL shortcuts

Merge these tables into `~/.codex/config.toml`. The status line displays the thread name, current directory, and percentage of context used. The editor binding assigns `Ctrl+U` to clearing the whole line.

```toml
[tui]
status_line = ["thread-name", "current-dir", "context-used"]

[tui.keymap.editor]
kill_line_start = []
kill_whole_line = "ctrl-u"
```

Use the [Windows Terminal bindings](../Windows/Terminal.md#codex-shortcuts) to keep `Ctrl+U`, `Ctrl+G`, and `Alt+V` working across keyboard layouts. In Codex, `Alt+V` attaches an image from the clipboard.

#### Diagnose slow paste or approvals on WSL

Run `codex doctor --summary` to check configuration, local state, and connectivity. To isolate slow text paste, compare `Ctrl+V` in a plain Bash tab and in Codex using the same text. To attach a saved screenshot to the initial prompt without using the clipboard, run `codex -i /path/to/screenshot.png`. The WSL image paste fallback can wait synchronously for Windows PowerShell. [Codex issue #63231](https://github.com/openai/codex/issues/63231)

If automatic approval reviews time out, run `codex -c 'approvals_reviewer="user"'` to handle approval prompts manually for that invocation. The approval policy and sandbox still apply. [Codex configuration reference](https://learn.chatgpt.com/docs/config-file/config-reference)
