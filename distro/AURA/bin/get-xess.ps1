# Downloads libxess_fg.dll and libxell.dll from Intel's XeSS SDK 3.0.2 release on GitHub and checks
# the SHA-256 of the archive and of each DLL before putting them in bin\xess.
$ErrorActionPreference = 'Stop'
$bin = $PSScriptRoot
$url = 'https://github.com/intel/xess/releases/download/v3.0.2/XeSS_SDK_3.0.2.zip'
$zipHash = '88B8A373F30E33F3558A77A93E634F11B8132FC3047EA1A8EDEEAD32B8471990'
$want = @{
    'libxess_fg.dll' = 'EC5E0C65E075570C6EDE72618BB666D0BE0C2E10B2EA9762C0FE8CB8E375AB27'
    'libxell.dll'    = 'D2030DCD694FDA8F2EC7E044B13E6DB8F0B56D4BA9113A5EFAD334E3F3DED8C7'
}
$dest = Join-Path $bin 'xess'
$tmp = Join-Path ([IO.Path]::GetTempPath()) ('aura-xess-' + [Guid]::NewGuid())
New-Item -ItemType Directory -Force $tmp, $dest | Out-Null
try {
    $zip = Join-Path $tmp 'xess.zip'
    Write-Host "Downloading / baixando $url (77 MB)..."
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    Invoke-WebRequest -Uri $url -OutFile $zip -UseBasicParsing
    if ((Get-FileHash $zip -Algorithm SHA256).Hash -ne $zipHash) { throw 'XeSS SDK zip: SHA-256 mismatch / SHA-256 diferente' }
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $z = [IO.Compression.ZipFile]::OpenRead($zip)
    try {
        foreach ($name in $want.Keys) {
            $entry = $z.Entries | Where-Object { $_.FullName -eq "bin/$name" } | Select-Object -First 1
            if (-not $entry) { throw "bin/$name not in the SDK zip" }
            $out = Join-Path $tmp $name
            [IO.Compression.ZipFileExtensions]::ExtractToFile($entry, $out, $true)
            if ((Get-FileHash $out -Algorithm SHA256).Hash -ne $want[$name]) { throw "${name}: SHA-256 mismatch / SHA-256 diferente" }
            Copy-Item $out (Join-Path $dest $name) -Force
            Write-Host "ok: $name"
        }
    } finally { $z.Dispose() }
    Write-Host 'XeSS FG ready / pronto. Start aura.cmd.'
} finally {
    Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
}
