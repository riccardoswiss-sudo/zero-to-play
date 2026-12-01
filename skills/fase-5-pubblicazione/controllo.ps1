# Controllo finale della fase 5 (pubblicazione).
# Uso:  powershell -ExecutionPolicy Bypass -File controllo.ps1 -IdApp "it.tuonome.tuaapp" [-Lingua it]
# Guarda la pagina pubblica di Google Play: e' l'unica prova che l'app e' davvero fuori.
# Esce con 0 se la pagina esiste, con 1 altrimenti.

param(
    [Parameter(Mandatory = $true)][string]$IdApp,
    [string]$Lingua = "it"
)

$url = "https://play.google.com/store/apps/details?id=" + $IdApp + "&hl=" + $Lingua
Write-Output ("Controllo fase 5 - " + (Get-Date -Format "yyyy-MM-dd HH:mm"))
Write-Output ("Pagina: " + $url)

$codice = 0
try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $r = Invoke-WebRequest -Uri $url -UseBasicParsing -TimeoutSec 30
    $codice = [int]$r.StatusCode
} catch {
    if ($_.Exception.Response) { $codice = [int]$_.Exception.Response.StatusCode }
}

if ($codice -eq 200) {
    Write-Output "OK        La pagina pubblica dell'app risponde"
    Write-Output "ESITO: PASSATO (controlla anche a occhio che versione e testi siano quelli giusti)"
    exit 0
} elseif ($codice -eq 404) {
    Write-Output "PROBLEMA  Google Play non mostra ancora l'app (non pubblicata, ancora in revisione, oppure solo in test)"
} else {
    Write-Output ("PROBLEMA  Risposta inattesa: " + $codice + " (riprova tra qualche minuto)")
}
Write-Output "ESITO: NON PASSATO"
exit 1
