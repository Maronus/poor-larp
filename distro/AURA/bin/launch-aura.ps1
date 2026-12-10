# AURA launcher: starts the game with bin\aura.exe as an Xbox Series S and waits for it to end.
# Started by aura.cmd. -Intro keeps the game's intro video.
#
# The game's folder is read from game-dir.txt (configure.cmd writes it), the frame-rate cap and the
# stream budget from options.ini, both in the package's folder, at each launch. The shader cache, the
# game's saves and settings, and the log stay there too: cache\, data\, logs\play.log (written anew at
# each launch).
param([switch]$Intro, [switch]$SeriesS)
$modeName = 'aura'
$ErrorActionPreference = 'Stop'
$bin = $PSScriptRoot
$here = Split-Path -Parent $bin

$exe = Join-Path $bin 'aura.exe'

# --- 1st run: the folder with game_scarlett_master.exe (asked once, kept in game-dir.txt) ---
$gameFile = Join-Path $here 'game-dir.txt'
$gameDir = if (Test-Path $gameFile) { (Get-Content $gameFile -TotalCount 1).Trim() } else { '' }
while (-not ($gameDir -and (Test-Path (Join-Path $gameDir 'game_scarlett_master.exe')))) {
    Add-Type -AssemblyName System.Windows.Forms
    $dlg = New-Object System.Windows.Forms.FolderBrowserDialog
    $dlg.Description = 'Pick the folder with game_scarlett_master.exe / Escolha a pasta onde esta o game_scarlett_master.exe'
    if ($dlg.ShowDialog() -ne 'OK') { throw 'no folder picked / nenhuma pasta escolhida' }
    $gameDir = $dlg.SelectedPath
    if (-not (Test-Path (Join-Path $gameDir 'game_scarlett_master.exe'))) {
        Write-Warning "no game_scarlett_master.exe in $gameDir / nao tem game_scarlett_master.exe nessa pasta"
        $gameDir = ''
    }
}
$gameDir | Set-Content -Encoding utf8 $gameFile
$title = Join-Path $gameDir 'game_scarlett_master.exe'

# --- 1st run: NVIDIA shader heap at 1024 MiB (avoids 0x887A0005); asks for admin once ---
try {
    $heap = (& $exe nv-profile 2>&1 | Out-String)
    if ($heap -match 'aura\.exe:.*(in no profile|not set|512 MiB)') {
        Write-Host 'NVIDIA: shader heap 1024 MiB (admin prompt, once / pede administrador uma vez)...'
        Start-Process -FilePath $exe -ArgumentList 'nv-profile', '--mb', '1024' -Verb RunAs -Wait -WindowStyle Hidden
    }
} catch { Write-Warning "NVIDIA profile not set: $_" }

# --- 1st run: frame generation files into bin\xess (downloaded and SHA-256 checked) ---
$xess = Join-Path $bin 'xess'
if (-not (Test-Path (Join-Path $xess 'libxess_fg.dll'))) {
    try { & (Join-Path $bin 'get-xess.ps1') } catch { Write-Warning "frame generation files not downloaded, MVFG (F10) is used: $_" }
}

# options.ini: `key = value` lines, `;` starts a comment. A key left out keeps the value below.
$ini = Join-Path $here 'options.ini'
$opt = @{ frame_rate = '60'; stream_budget = 'default' }
if (Test-Path $ini) {
    foreach ($line in Get-Content $ini) {
        $t = ($line -replace '[;#].*$', '').Trim()
        if (-not $t) { continue }
        $k, $v = $t -split '=', 2 | ForEach-Object { $_.Trim().ToLowerInvariant() }
        # A key this version does not know (left from an older package, as wave_lanes) is skipped, not fatal.
        if ($null -eq $v -or -not $opt.ContainsKey($k)) { Write-Warning "${ini}: skipped, not an option of this version: $line"; continue }
        $opt[$k] = $v
    }
}
if ($opt['frame_rate'] -notin '30', '40', '60') {
    throw "${ini}: frame_rate is 30, 40 or 60, not $($opt['frame_rate'])"
}
if ($opt['stream_budget'] -notmatch '^(default|[1-9][0-9]{0,6})$') {
    throw "${ini}: stream_budget is default or a number of MB (as 2000), not $($opt['stream_budget'])"
}

# Only these switches: none taken over from the shell this is started in.
Get-ChildItem env:LARP_* | ForEach-Object { Remove-Item "env:$($_.Name)" }
$env:LARP_CACHE_DIR = Join-Path $here 'cache'
$env:LARP_DATA_DIR = Join-Path $here 'data'
$env:LARP_FRAME_RATE = $opt['frame_rate']
$env:LARP_DLSS_PATH = Join-Path $bin 'dlss'
$env:LARP_FSR_PATH = Join-Path $bin 'fsr'
$env:LARP_DS_TRIGGERS = '1'
$env:LARP_PROMPTS = 'auto'
$env:LARP_TRAINER = '1'
# --- GTX 1660 (DXR tier 1.0): ray tracing em software, raios sempre 'erram' ---
$env:LARP_SOFT_RT = '1'
$env:LARP_SOFT_RT_MISS = '1'
# --- Luz de interiores sem RT ---
$env:LARP_RDNA1_AMBIENT = '0.85'
$env:LARP_RDNA1_AMBIENT_SHADE = '0.85,0.35'
$env:LARP_RDNA1_AMBIENT_REFLECT = '1.0'
# --- CPU: instrucoes AMD do console viram codigo normal na 1a vez ---
$env:LARP_SSE4A_PATCH = '1'
$env:LARP_CLZERO_PATCH = '1'
$env:LARP_CLZERO_PTR_LOOP = '1'
$env:LARP_MWAITX_PATCH = '1'
# --- Threads: menos picos de frame ---
$env:LARP_WAIT_SPIN_US = '50'
$env:LARP_FRAME_THREAD_PRIORITY = '1'
$env:LARP_AUDIO_DECODE_THREAD = '1'
# --- Shader novo: no maximo 12 ms de espera por frame em vez de travar ---
$env:LARP_PIPELINE_WAIT_MS = '12'
# --- Geracao de frames 2x (bin\xess); sem os arquivos, o MVFG do menu F10 ---
$xess = Join-Path $bin 'xess'
if (Test-Path (Join-Path $xess 'libxess_fg.dll')) {
    $env:LARP_XESS_FG = '2'
    $env:LARP_XESS_PATH = $xess
}
# --- FPS estavel: distancia de detalhe automatica (meta 15-19 fps reais; min 0.25, max 0.75) ---
$env:LARP_DYN_LOD = '15,19,0.25,0.75'
$env:LARP_ALLOW_NO_RT = '1'
$env:LARP_SHADER_REPLACE = Join-Path $bin 'shader-replace-softrt'
# Optional: uncomment to enable MFGUnlocker (DLSS FG on RTX 30-series) or HDR10 output:
# $env:LARP_MFG_UNLOCKER = '1'
# $env:LARP_HDR = '1'

$logs = Join-Path $here 'logs'
New-Item -ItemType Directory -Force $env:LARP_CACHE_DIR, $env:LARP_DATA_DIR, $logs | Out-Null
$log = Join-Path $logs 'play.log'
Set-Location $here
$args_ = @('run', "`"$title`"", '--execute')
if ($SeriesS) { $args_ += @('--console', 'series-s') }
if ($opt['stream_budget'] -ne 'default') { $args_ += @('--stream-budget', $opt['stream_budget']) }
$args_ += '--'
if (-not $Intro) { $args_ += '-skipToIIS' }
$buildFile = Join-Path $here 'BUILD.txt'
if (Test-Path -LiteralPath $buildFile) { Write-Host (Get-Content -LiteralPath $buildFile -TotalCount 1) }
Write-Host "game: $title, as an Xbox Series $(if ($SeriesS) { 'S' } else { 'X' })"
Write-Host "options.ini: $($opt['frame_rate']) frames a second, stream budget $($opt['stream_budget'])"
Write-Host "log:  $log"
$p = Start-Process -FilePath $exe -ArgumentList $args_ -NoNewWindow -PassThru `
    -RedirectStandardOutput $log -RedirectStandardError "$log.err"
$null = $p.Handle
# prioridade acima do normal para o processo do jogo
try { $p.PriorityClass = [System.Diagnostics.ProcessPriorityClass]::AboveNormal } catch { }
$p.WaitForExit()
Get-Content "$log.err" | Add-Content $log
Remove-Item -LiteralPath "$log.err"
# guarda o log de cada execucao em logs\old / keeps each run's log in logs\old
$old = Join-Path $logs 'old'
New-Item -ItemType Directory -Force $old | Out-Null
$kept = Join-Path $old ("play-$modeName-" + (Get-Date -Format 'yyyyMMdd-HHmmss') + '.log')
Copy-Item -LiteralPath $log -Destination $kept
Write-Host "log: $kept"
Write-Host "exit $($p.ExitCode)"
exit $p.ExitCode
