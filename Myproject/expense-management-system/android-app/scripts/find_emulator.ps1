Write-Host "Checking environment and common SDK locations for emulator.exe"
Write-Host "LOCALAPPDATA=$env:LOCALAPPDATA"
Write-Host "USERPROFILE=$env:USERPROFILE"

$c1 = Join-Path $env:LOCALAPPDATA "Android\Sdk\emulator\emulator.exe"
$c2 = Join-Path $env:USERPROFILE "AppData\Local\Android\Sdk\emulator\emulator.exe"
$c3 = 'C:\Android\Sdk\emulator\emulator.exe'
$c4 = 'C:\Program Files\Android\Android Studio\emulator\emulator.exe'
$c5 = 'C:\Program Files (x86)\Android\android-sdk\emulator\emulator.exe'

$candidates = @($c1, $c2, $c3, $c4, $c5)
$found = $false
foreach ($c in $candidates) {
    if ([string]::IsNullOrWhiteSpace($c)) { continue }
    Write-Host "Checking: $c"
    if (Test-Path $c) {
        Write-Host "Found emulator at: $c"
        & $c -list-avds
        $found = $true
        break
    }
}

if (-not $found) {
    Write-Host "No emulator executable found in checked locations."
}
