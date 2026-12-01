# Installazione su Windows: un comando solo.
# Installa Git, Claude Code e Android Studio (se mancano) e copia le skill
# nella cartella personale di Claude Code.
#
# Va lanciato da PowerShell, dalla cartella di questo pacchetto:
#     powershell -ExecutionPolicy Bypass -File installa.ps1
#
# Le condizioni d'uso dei programmi compaiono a schermo: leggile e rispondi tu.
# Lo script non chiede e non salva nessuna password.

$ErrorActionPreference = "Stop"
$qui = Split-Path -Parent $MyInvocation.MyCommand.Path
$origine = Join-Path $qui "skills"
$destinazione = Join-Path $HOME ".claude\skills"

if (-not (Test-Path $origine)) {
    Write-Output "Non trovo la cartella 'skills' accanto a questo file. Lancia lo script dalla cartella del pacchetto."
    exit 1
}

function Presente([string]$comando) { return [bool](Get-Command $comando -ErrorAction SilentlyContinue) }

Write-Output "1 di 3 - Programmi"
if (-not (Presente "winget")) {
    Write-Output "  Manca 'winget' (il programma di Windows che installa i programmi)."
    Write-Output "  Installalo dal Microsoft Store cercando 'Programma di installazione app', poi rilancia."
    exit 1
}

$daInstallare = @()
if (-not (Presente "git")) { $daInstallare += "Git.Git" }
if (-not (Presente "claude")) { $daInstallare += "Anthropic.ClaudeCode" }
if (-not (Test-Path (Join-Path $env:ProgramFiles "Android\Android Studio\bin\studio64.exe"))) { $daInstallare += "Google.AndroidStudio" }

if ($daInstallare.Count -eq 0) { Write-Output "  Git, Claude Code e Android Studio ci sono gia'." }
foreach ($id in $daInstallare) {
    Write-Output ("  Installo " + $id + " ...")
    winget install --id $id -e
    if ($LASTEXITCODE -ne 0) { Write-Output ("  ATTENZIONE: l'installazione di " + $id + " non e' andata a buon fine (codice " + $LASTEXITCODE + ").") }
}

Write-Output ""
Write-Output "2 di 3 - Skill"
New-Item -ItemType Directory -Force -Path $destinazione | Out-Null
$copiate = 0
foreach ($s in Get-ChildItem $origine -Directory) {
    $arrivo = Join-Path $destinazione $s.Name
    if (Test-Path $arrivo) {
        $risposta = Read-Host ("  La skill '" + $s.Name + "' esiste gia'. La sostituisco? (s/n)")
        if ($risposta -ne "s") { Write-Output "  Lasciata com'era."; continue }
        Remove-Item $arrivo -Recurse -Force
    }
    Copy-Item $s.FullName $arrivo -Recurse
    $copiate++
}
Write-Output ("  Skill copiate: " + $copiate + " in " + $destinazione)

Write-Output ""
Write-Output "3 di 3 - Controllo"
$ok = $true
foreach ($s in Get-ChildItem $origine -Directory) {
    $c = Test-Path (Join-Path (Join-Path $destinazione $s.Name) "SKILL.md")
    if ($c) { Write-Output ("  OK     " + $s.Name) } else { Write-Output ("  MANCA  " + $s.Name); $ok = $false }
}

Write-Output ""
if ($ok) {
    Write-Output "Fatto. Adesso:"
    Write-Output "  1. chiudi questa finestra e aprine una nuova;"
    Write-Output "  2. scrivi  claude  e premi Invio (la prima volta ti chiede di accedere al tuo account);"
    Write-Output "  3. scrivi  /zero-to-play  e premi Invio."
    exit 0
} else {
    Write-Output "Qualcosa non e' stato copiato: rileggi i messaggi qui sopra."
    exit 1
}
