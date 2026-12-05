$ErrorActionPreference = 'Stop'
$base = 'Software\Microsoft\Windows\CurrentVersion\Explorer\FolderTypes'
$bagsPath = 'Software\Classes\Local Settings\Software\Microsoft\Windows\Shell\Bags'
$backup = Join-Path $env:LOCALAPPDATA ('Codex\ExplorerView-' + (Get-Date -Format 'yyyyMMdd-HHmmss'))
New-Item -ItemType Directory -Path $backup -Force | Out-Null
reg.exe export "HKCU\$bagsPath" "$backup\Bags.reg" /y | Out-Null
if ($LASTEXITCODE) { throw 'Bags backup failed' }
if (Test-Path "HKCU:\$base") {
    reg.exe export "HKCU\$base" "$backup\FolderTypes.reg" /y | Out-Null
    if ($LASTEXITCODE) { throw 'FolderTypes backup failed' }
}

$names = 'Generic','Documents','Downloads','Music','Pictures','Videos','StorageProviderGeneric','StorageProviderDocuments','StorageProviderMusic','StorageProviderPictures','StorageProviderVideos','CompressedFolder'
$templates = Get-ChildItem "HKLM:\$base" | Where-Object { $_.GetValue('CanonicalName') -in $names }
foreach ($item in $templates) {
    $id = $item.PSChildName
    if (!(Test-Path "HKCU:\$base\$id")) {
        reg.exe copy "HKLM\$base\$id" "HKCU\$base\$id" /s /f | Out-Null
        if ($LASTEXITCODE) { throw "Cannot copy template $id" }
    }
    $views = "HKCU:\$base\$id\TopViews"
    if (Test-Path $views) {
        Get-ChildItem $views | ForEach-Object {
            Set-ItemProperty -LiteralPath $_.PSPath -Name GroupBy -Value '' -Type String
            Set-ItemProperty -LiteralPath $_.PSPath -Name SortByList -Value 'prop:+System.ItemNameDisplay' -Type String
            if ($_.GetValue('GroupBy') -ne '' -or $_.GetValue('SortByList') -ne 'prop:+System.ItemNameDisplay') { throw 'Template verification failed' }
        }
    }
}

# Serialized single-column ascending System.ItemNameDisplay sort from Explorer.
$sort = [byte[]]((('00-' * 16) + '01-00-00-00-30-F1-25-B7-EF-47-1A-10-A5-F1-02-60-8C-9E-EB-AC-0A-00-00-00-01-00-00-00').Split('-') | ForEach-Object { [Convert]::ToByte($_,16) })
$ids = $templates.PSChildName
$saved = @(Get-ChildItem "HKCU:\$bagsPath" -Recurse | Where-Object {
    $_.PSChildName -in $ids -and $_.Name -match '\\Shell\\' -and $_.GetValueNames() -contains 'GroupView'
})
foreach ($view in $saved) {
    Set-ItemProperty -LiteralPath $view.PSPath -Name GroupView -Value 0 -Type DWord
    Set-ItemProperty -LiteralPath $view.PSPath -Name Sort -Value $sort -Type Binary
}

$shell = New-Object -ComObject Shell.Application
foreach ($window in $shell.Windows()) {
    if ($window.FullName -like '*explorer.exe' -and $window.Document.Folder.Self.Path -match '^[A-Za-z]:\\') {
        $window.Document.GroupBy = 'System.Null'
        $window.Document.SortColumns = 'prop:System.ItemNameDisplay;'
    }
}
"Templates updated: $($templates.Count). Saved folder views updated: $($saved.Count). Backup: $backup"
