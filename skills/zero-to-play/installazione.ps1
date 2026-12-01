# Controlla che le sei skill siano nel posto che TUTTE le conversazioni vedono:
# la cartella personale  <cartella utente>\.claude\skills
# Uso:  powershell -ExecutionPolicy Bypass -File installazione.ps1            (solo controllo)
#       powershell -ExecutionPolicy Bypass -File installazione.ps1 -Copia     (copia quelle che mancano)
# Copia solo i file di questo pacchetto, gia' presenti sul computer. Non scarica niente.
# Non sostituisce una skill gia' presente: lo dice e la lascia com'e'.

param([switch]$Copia)

$nomi = @("zero-to-play", "fase-1-preparazione", "fase-2-account", "fase-3-chiavi", "fase-4-sviluppo", "fase-5-pubblicazione")
$qui = Split-Path -Parent $MyInvocation.MyCommand.Path          # ...\skills\zero-to-play
$origine = Split-Path -Parent $qui                               # ...\skills
$personale = Join-Path $HOME ".claude\skills"

Write-Output ("Controllo installazione - " + (Get-Date -Format "yyyy-MM-dd HH:mm"))
Write-Output ("Cartella personale delle skill: " + $personale)

if ($origine.TrimEnd('\') -ieq $personale.TrimEnd('\')) {
    Write-Output "Questa skill gira gia' dalla cartella personale."
}

$mancano = 0
foreach ($n in $nomi) {
    $arrivo = Join-Path $personale $n
    if (Test-Path (Join-Path $arrivo "SKILL.md")) { Write-Output ("OK     " + $n); continue }
    $partenza = Join-Path $origine $n
    if (Test-Path $arrivo) {
        Write-Output ("MANCA  " + $n + "  (c'e' una cartella incompleta con questo nome: guardala prima di toccarla)")
        $mancano++
        continue
    }
    if ($Copia -and (Test-Path (Join-Path $partenza "SKILL.md"))) {
        New-Item -ItemType Directory -Force -Path $personale | Out-Null
        Copy-Item $partenza $arrivo -Recurse
        if (Test-Path (Join-Path $arrivo "SKILL.md")) { Write-Output ("OK     " + $n + "  (copiata adesso)"); continue }
    }
    Write-Output ("MANCA  " + $n)
    $mancano++
}

Write-Output ""
if ($mancano -eq 0) { Write-Output "ESITO: PASSATO - ogni nuova conversazione trova gia' le skill"; exit 0 }
else { Write-Output ("ESITO: NON PASSATO - skill mancanti nella cartella personale: " + $mancano); exit 1 }
