# Controllo finale della fase 3 (chiavi, API e token).
# Uso:  powershell -ExecutionPolicy Bypass -File controllo.ps1 -Cartella "C:\percorso\della\app" [-Segreti "C:\Users\tu\.segreti-app\nome-app"] [-ConApi]
# Cerca segreti finiti nel posto sbagliato. Non stampa MAI il contenuto di un segreto:
# dice solo in quale file l'ha trovato.
# Esce con 0 se tutto e' a posto, con 1 se c'e' qualcosa da sistemare.

param(
    [string]$Cartella = (Get-Location).Path,
    [string]$Segreti = "",
    [switch]$ConApi
)

$script:problemi = 0
function Riga([bool]$ok, [string]$nome, [string]$dettaglio) {
    if ($ok) { Write-Output ("OK        " + $nome + "  " + $dettaglio) }
    else { Write-Output ("PROBLEMA  " + $nome + "  " + $dettaglio); $script:problemi++ }
}

if (-not $Segreti) { $Segreti = Join-Path (Join-Path $HOME ".segreti-app") (Split-Path $Cartella -Leaf) }

Write-Output ("Controllo fase 3 - " + (Get-Date -Format "yyyy-MM-dd HH:mm"))
Write-Output ("Progetto: " + $Cartella)
Write-Output ("Cartella dei segreti: " + $Segreti)
Write-Output ""

# 1. La cartella dei segreti esiste ed e' FUORI dal progetto
$esiste = Test-Path $Segreti -PathType Container
Riga $esiste "Cartella dei segreti presente" ""
if ($esiste) {
    $p = (Resolve-Path $Cartella).Path.TrimEnd('\') + '\'
    $s = (Resolve-Path $Segreti).Path.TrimEnd('\') + '\'
    Riga (-not $s.StartsWith($p, [System.StringComparison]::OrdinalIgnoreCase)) "Cartella dei segreti fuori dal progetto" ""
    # non deve stare dentro una cartella seguita da git
    $dentroGit = $false
    $d = Get-Item $Segreti
    while ($d) { if (Test-Path (Join-Path $d.FullName ".git")) { $dentroGit = $true }; $d = $d.Parent }
    Riga (-not $dentroGit) "Cartella dei segreti non seguita da git" ""
}

# 2. Nessun file-chiave dentro il progetto
$estensioni = @("*.jks", "*.keystore", "*.p12", "*.pfx", "*.pem", "keystore.properties")
$trovati = @(Get-ChildItem $Cartella -Recurse -File -Include $estensioni -ErrorAction SilentlyContinue |
    Where-Object { $_.FullName -notmatch "\\(build|\.gradle|node_modules)\\" -and $_.Name -ne "debug.keystore" })
Riga ($trovati.Count -eq 0) "Nessun file-chiave nel progetto" (($trovati | ForEach-Object { $_.FullName.Substring($Cartella.Length) }) -join "; ")

# 3. Nessun segreto scritto dentro i file del progetto
$modelli = @(
    "-----BEGIN (RSA |EC )?PRIVATE KEY-----",
    '"private_key"\s*:',
    "AIza[0-9A-Za-z_\-]{35}",
    "(storePassword|keyPassword)\s*[=:]?\s*[`"'][^`"'\$]{3,}[`"']",
    "gh[pousr]_[0-9A-Za-z]{30,}",
    "sk-[0-9A-Za-z_\-]{20,}"
)
$sospetti = @()
$file = Get-ChildItem $Cartella -Recurse -File -ErrorAction SilentlyContinue |
    Where-Object { $_.Length -lt 2MB -and $_.FullName -notmatch "\\(build|\.gradle|\.git|node_modules|\.idea)\\" -and $_.Extension -notin @(".png", ".jpg", ".webp", ".jar", ".aab", ".apk", ".ps1") }
foreach ($f in $file) {
    foreach ($m in $modelli) {
        if (Select-String -Path $f.FullName -Pattern $m -Quiet -ErrorAction SilentlyContinue) {
            $sospetti += $f.FullName.Substring($Cartella.Length); break
        }
    }
}
Riga ($sospetti.Count -eq 0) "Nessun segreto scritto nei file del progetto" ($sospetti -join "; ")

# 4. .gitignore e storico git
$gi = Join-Path $Cartella ".gitignore"
$testo = ""
if (Test-Path $gi) { $testo = Get-Content $gi -Raw }
Riga (($testo -match "\.jks") -and ($testo -match "\.keystore") -and ($testo -match "keystore\.properties")) ".gitignore che tiene fuori le chiavi" ""

if ((Test-Path (Join-Path $Cartella ".git")) -and (Get-Command git -ErrorAction SilentlyContinue)) {
    $storico = @(& git -C $Cartella log --all --diff-filter=A --name-only --pretty=format: 2>$null |
        Where-Object { $_ -match "\.(jks|keystore|p12|pfx|pem)$|keystore\.properties$" -and $_ -notmatch "debug\.keystore" })
    Riga ($storico.Count -eq 0) "Nessuna chiave mai salvata nello storico git" ($storico -join "; ")
}

# 5. Accesso API a Google Play (solo se scelto)
if ($ConApi) {
    $json = @()
    if ($esiste) { $json = @(Get-ChildItem $Segreti -Filter *.json -File -ErrorAction SilentlyContinue) }
    $valido = $false
    foreach ($j in $json) {
        if (Select-String -Path $j.FullName -Pattern '"type"\s*:\s*"service_account"' -Quiet) { $valido = $true }
    }
    Riga $valido "Chiave dell'account di servizio nella cartella dei segreti" ""
    Riga ([bool]$env:ANDROID_PUBLISHER_CREDENTIALS -or [bool][Environment]::GetEnvironmentVariable("PLAY_CHIAVE_JSON", "User")) "Variabile che indica dove sta la chiave" "(contiene il percorso, non la chiave)"
}

Write-Output ""
if ($script:problemi -eq 0) { Write-Output "ESITO: PASSATO"; exit 0 }
else { Write-Output ("ESITO: NON PASSATO - problemi: " + $script:problemi); exit 1 }
