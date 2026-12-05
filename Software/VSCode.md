### VS Code

**My settings** (`Preferences: Open User Settings (JSON)`):

```jsonc
{
  "chat.disableAIFeatures": true,
  "extensions.allowed": {
    "*": true,
    "anthropic.claude-code": false,
    "openai.chatgpt": false,
    "openai.codex-audio": false
  },
  "editor.fontSize": 12,
  "editor.fontFamily": "JetBrains Mono Regular",
  "editor.fontLigatures": true,
  "javascript.preferences.importModuleSpecifier": "relative",
  "typescript.preferences.importModuleSpecifier": "relative",
  "files.exclude": {
    "**/.git": true,
    "**/.svn": true,
    "**/.hg": true,
    "**/CVS": true,
    "**/.DS_Store": true,
    "**/node_modules": true,
    "**/__pycache__": true,
    "**/env": true
  },
  "files.trimTrailingWhitespace": true,
  "editor.tabSize": 2,
  "editor.multiCursorModifier": "ctrlCmd",
  "editor.snippetSuggestions": "top",
  "git.enableSmartCommit": true,
  "git.autofetch": true,
  "javascript.updateImportsOnFileMove.enabled": "always",
  "explorer.confirmDelete": false,
  "git.confirmSync": false,
  "workbench.iconTheme": "material-icon-theme",
  "editor.formatOnSave": true,
  "emmet.includeLanguages": {
    "typescript": "html"
  },
  "typescript.updateImportsOnFileMove.enabled": "always",
  "[typescript]": {
    "editor.defaultFormatter": "esbenp.prettier-vscode",
  },
  "prettier.printWidth": 120,
  "security.workspace.trust.untrustedFiles": "open",
  "explorer.confirmDragAndDrop": false,
  "typescript.preferences.quoteStyle": "double",
  "editor.wordWrap": "on",
  "prettier.jsxSingleQuote": true,
  "[typescriptreact]": {
    "editor.defaultFormatter": "esbenp.prettier-vscode"
  },
  "[javascript]": {
    "editor.defaultFormatter": "esbenp.prettier-vscode"
  },
  "[javascriptreact]": {
    "editor.defaultFormatter": "vscode.typescript-language-features"
  },
  "git.ignoreRebaseWarning": true
}
```

I run agents in the terminal. `chat.disableAIFeatures` disables the built-in Copilot features. `extensions.allowed` disables the listed extensions even when installed and allows other extensions. [Copilot settings](https://code.visualstudio.com/docs/setup/copilot#_remove-ai-features-from-vs-code) · [Extension settings](https://code.visualstudio.com/docs/enterprise/extensions#_configure-allowed-extensions)

**My keyboard shortcuts**:

```javascript
[
  {
    "key": "ctrl+tab",
    "command": "workbench.action.nextEditor"
  },
  {
    "key": "ctrl+shift+tab",
    "command": "workbench.action.previousEditor"
  },
  {
    "key": "ctrl+shift+k",
    "command": "editor.action.deleteLines"
  },
  {
    "key": "alt+up",
    "command": "editor.action.moveLinesUpAction",
    "when": "editorTextFocus && !editorReadonly"
  },
  {
    "key": "alt+down",
    "command": "editor.action.moveLinesDownAction",
    "when": "editorTextFocus && !editorReadonly"
  },
  {
    "key": "shift+alt+down",
    "command": "editor.action.copyLinesDownAction",
    "when": "editorTextFocus && !editorReadonly"
  },
  {
    "key": "ctrl+n",
    "command": "workbench.action.files.newUntitledFile",
    "when": "editorTextFocus"
  }
]
```

**My keyboard shortcuts (Windows-only)**:

```javascript
[
  {
    "key": "ctrl+alt+w",
    "command": "workbench.action.closeOtherEditors"
  },
  {
    "key": "ctrl+o",
    "command": "workbench.action.files.openFolder"
  },
  {
    "key": "ctrl+k ctrl+o",
    "command": "workbench.action.files.openFile"
  }
]
```

**My favorite packages**:

- [Code Spell Checker](https://marketplace.visualstudio.com/items?itemName=streetsidesoftware.code-spell-checker).
- [Material Icon Theme](https://marketplace.visualstudio.com/items?itemName=PKief.material-icon-theme).
