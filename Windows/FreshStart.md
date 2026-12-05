# My fresh start guide on Windows

Start with installing [choco](https://chocolatey.org/install):
```bash
Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
```

Install the essentials:
```bash
choco install git -y
choco install firefox -y
choco install telegram -y
choco install steam -y
choco install sumatrapdf -y
choco install IrfanView -y
choco install irfanviewplugins -y
choco install musicbee -y
choco install keypirinha -y
choco install mpc-hc -y
choco install winrar -y
choco install lightshot.install -y
```

Install the ones that are not in the choco:
- [Cursor](https://cursor.com/download)
- [Sublime Text](https://www.sublimetext.com/download_thanks?target=win-x64)

### Keypirinha settings

```
[app]
hotkey_run = Alt+Space
```

## File Explorer folder view

In Details view, select **Sort → Group by → None**, then sort by **Name** in ascending order. This puts folders before files and removes the group headers from arrow-key navigation. File Explorer’s built-in grouping has interactive headers.

Run [SetExplorerFolderView.ps1](./SetExplorerFolderView.ps1) from Windows PowerShell to apply this view to standard folders for the current user. It updates the folder templates and saved views, with a registry backup in `%LOCALAPPDATA%\Codex`. Sign out and back in if Explorer is still using a cached view.

## File Explorer startup

Open File Explorer's **Options** and set **Open File Explorer to** to **This PC**. This is the page opened by `Win+E`.

To have new windows open maximized, maximize the Explorer window before closing it. Explorer can reuse the last window state, so close it while maximized to keep that state for the next launch.
