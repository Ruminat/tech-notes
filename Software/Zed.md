### Zed

#### Setup on macOS

- Merge [settings.json](./Zed/settings.json) into `~/.config/zed/settings.json`, then restart Zed to install the theme. The editor uses Fira Code at size 14 and the [Monokai Original theme](https://zed.dev/extensions/monokai-og). The `disable_ai` setting turns off Zed’s AI features, including the Agent panel, inline assistant, and edit predictions.
- The interface uses the macOS system font and a UI scale of 16 for text and icons.
- Copy [keymap.json](./Zed/keymap.json) to `~/.config/zed/keymap.json` or merge it with existing bindings. The base keymap is VS Code. `Ctrl+Tab` and `Ctrl+Shift+Tab` switch tabs in the current pane. `Cmd+Shift+D` duplicates the current line in the editor. `Ctrl+Shift+↓` adds a cursor on the line below.

The font and size come from the local Sublime Text preferences. Monokai comes from the saved [Sublime Text settings](./SublimeText.md). The custom shortcuts come from the local VS Code keymap.

#### Edit CLI prompts in Zed

On macOS, source [prompt-editor.sh](./Zed/prompt-editor.sh) from your Bash startup file. It sets the external editor for `claude` and `codex` when you launch them from that shell. In either CLI, press `Ctrl+G` to open the draft in Zed. Save and close the tab to return the draft to the CLI.

#### Markdown notes and prompts

Markdown wraps visually at 80 columns or the edge of a narrower pane. Format on save is disabled for Markdown.

Open the command palette with `Cmd+Shift+P`.

- `outline panel: toggle focus` opens the panel for navigating headings.
- `markdown: open preview to the side` opens the rendered document beside the editor.

#### Prompt snippets

Copy [snippets.json](./Zed/snippets.json) to `~/.config/zed/snippets/snippets.json` or merge it with existing snippets. Type a prefix and select the snippet from completions in any file type.

| Model | Extra high | High | Medium |
| --- | --- | --- | --- |
| Astra | `astraxh` | `astrah` | `astram` |
| Sol | `solxh` | `solh` | `solm` |
| Terra | `terraxh` | `terrah` | `terram` |
| Luna | `lunaxh` | `lunah` | `lunam` |
| Fable | `fablexh` | `fableh` | `fablem` |
| Opus | `opusxh` | `opush` | `opusm` |
| Sonnet | `sonnetxh` | `sonneth` | `sonnetm` |
| Haiku | `haikuxh` | `haikuh` | `haikum` |

#### Optional editing settings

```json
{
  "tab_size": 2,
  "soft_wrap": "editor_width",
  "format_on_save": "on",
  "remove_trailing_whitespace_on_save": true
}
```

**My favorite extensions / built-in features**:

- **Spell checking** – built into Zed. Enable with `"spellcheck": "on"` in settings.
- [Material Icon Theme](https://github.com/Priler/zed-material-icon-theme) – available as a Zed extension.
