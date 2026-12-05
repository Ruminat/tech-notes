# Windows Terminal

In **Settings → Startup**, select **Ubuntu** as the default profile. This opens Ubuntu in new windows and on `Ctrl+T`. Set **Tab switcher** to **Disabled** under **Settings → Interaction** to switch tabs directly.

Open the JSON settings from Windows Terminal and merge these entries into the existing `keybindings` array.

```json
[
  { "id": "User.nextTab", "keys": "ctrl+tab" },
  { "id": "User.prevTab", "keys": "ctrl+shift+tab" },
  { "id": "User.closeTab", "keys": "ctrl+w" },
  { "id": "User.newTab", "keys": "ctrl+t" }
]
```

Add these entries to the `actions` array.

```json
[
  { "id": "User.nextTab", "command": "nextTab" },
  { "id": "User.prevTab", "command": "prevTab" },
  { "id": "User.closeTab", "command": "closeTab" },
  { "id": "User.newTab", "command": "newTab" }
]
```

Windows Terminal handles `Ctrl+W` before Bash can use it to delete a word.

## Codex shortcuts

These scan-code bindings use the physical US QWERTY positions of U, G, and V. They send the same terminal input under English and Russian layouts.

Merge into `actions`.

```json
[
  { "id": "CodexCtrlU", "command": { "action": "sendInput", "input": "\u0015" } },
  { "id": "CodexCtrlG", "command": { "action": "sendInput", "input": "\u0007" } },
  { "id": "CodexAltV", "command": { "action": "sendInput", "input": "\u001bv" } }
]
```

Merge into `keybindings`.

```json
[
  { "id": "CodexCtrlU", "keys": "ctrl+sc(22)" },
  { "id": "CodexCtrlG", "keys": "ctrl+sc(34)" },
  { "id": "CodexAltV", "keys": "alt+sc(47)" }
]
```
