# Controllo finale della fase 4 (sviluppo).
# Uso:  powershell -ExecutionPolicy Bypass -File controllo.ps1 -Cartella "C:\percorso\della\app" [-Segreti "..."] [-Copia "E:\copia-chiave"]
# Verifica: l'app si costruisce, parte su un telefono vero collegato, esiste il pacchetto
# firmato per Google Play, la chiave di firma sta fuori dal progetto e ha una copia.
# Non stampa mai password. Esce con 0 se tutto e' a posto, con 1 altrimenti.

param(
    [string]$Cartella = (Get-Location).Path,
    [string]$Segreti = "",
    [string]$Copia = ""
)

$script:problemi = 0
function Riga([bool]$ok, [string]$nome, [string]$dettaglio) {
    if ($ok) { Write-Output ("OK        " + $nome + "  " + $dettaglio) }
    else { Write-Output ("PROBLEMA  " + $nome + "  " + $dettaglio); $script:problemi++ }
}

if (-not $Segreti) { $Segreti = Join-Path (Join-Path $HOME ".segreti-app") (Split-Path $Cartella -Leaf) }

Write-Output ("Controllo fase 4 - " + (Get-Date -Format "yyyy-MM-dd HH:mm"))
Write-Output ("Progetto: " + $Cartella)
Write-Output ""

# 1. Progetto Android presente
$gradlew = Test-Path (Join-Path $Cartella "gradlew.bat")
Riga $gradlew "Progetto Android (gradlew)" ""

# 2. Identificativo dell'app
$idApp = $null
foreach ($f in @("app\build.gradle.kts", "app\build.gradle")) {
    $p = Join-Path $Cartella $f
    if (-not $idApp -and (Test-Path $p)) {
        $m = Select-String -Path $p -Pattern 'applicationId\s*=?\s*["'']([A-Za-z0-9_.]+)["'']' | Select-Object -First 1
        if ($m) { $idApp = $m.Matches[0].Groups[1].Value }
    }
}
Riga ($null -ne $idApp) "Identificativo dell'app" $idApp
if ($idApp -and $idApp -match "^com\.example\.") {
    Riga $false "Identificativo definitivo" "com.example.* non e' accettato da Google Play: va cambiato prima del primo caricamento"
}

# 3. App di prova costruita
$apk = @(Get-ChildItem (Join-Path $Cartella "app\build\outputs\apk") -Recurse -Filter *.apk -ErrorAction SilentlyContinue)
Riga ($apk.Count -gt 0) "App di prova costruita (APK)" (($apk | Select-Object -First 1 | ForEach-Object { $_.Name + " " + $_.LastWriteTime.ToString("yyyy-MM-dd HH:mm") }) -join "")

# 4. Telefono vero collegato, app installata e che resta aperta
$adb = Get-Command adb -ErrorAction SilentlyContinue
if (-not $adb) {
    foreach ($p in @($env:ANDROID_HOME, (Join-Path $env:LOCALAPPDATA "Android\Sdk"))) {
        if ($p -and (Test-Path (Join-Path $p "platform-tools\adb.exe"))) { $adb = Join-Path $p "platform-tools\adb.exe" }
    }
} else { $adb = $adb.Source }

if (-not $adb) { Riga $false "adb" "non trovato" }
else {
    $righe = @(& $adb devices 2>$null | Select-Object -Skip 1 | Where-Object { $_ -match "\S" })
    $veri = @($righe | Where-Object { $_ -match "\sdevice$" -and $_ -notmatch "^emulator-" })
    $nonAut = @($righe | Where-Object { $_ -match "unauthorized" })
    $dett = ""
    if ($nonAut.Count -gt 0) { $dett = "telefono collegato ma non autorizzato: guarda lo schermo del telefono e tocca Consenti" }
    Riga ($veri.Count -gt 0) "Telefono vero collegato" $dett
    if ($veri.Count -gt 0 -and $idApp) {
        $seriale = ($veri[0] -split "\s+")[0]
        $inst = (& $adb -s $seriale shell pm list packages $idApp 2>$null | Out-String)
        $installata = $inst -match [regex]::Escape("package:" + $idApp)
        Riga $installata "App installata sul telefono" ""
        if ($installata) {
            & $adb -s $seriale logcat -c 2>$null | Out-Null
            & $adb -s $seriale shell monkey -p $idApp -c android.intent.category.LAUNCHER 1 2>$null | Out-Null
            Start-Sleep -Seconds 8
            $processo = (& $adb -s $seriale shell pidof $idApp 2>$null | Out-String).Trim()
            $crash = (& $adb -s $seriale logcat -d -s AndroidRuntime:E 2>$null | Out-String) -match "FATAL EXCEPTION"
            Riga ($processo -ne "" -and -not $crash) "App aperta e ancora viva dopo 8 secondi" ""
        }
    }
}

# 5. Chiave di firma: fuori dal progetto, con una copia
$chiavi = @()
if (Test-Path $Segreti) { $chiavi = @(Get-ChildItem $Segreti -File -Include *.jks, *.keystore -Recurse -ErrorAction SilentlyContinue) }
Riga ($chiavi.Count -gt 0) "Chiave di firma nella cartella dei segreti" $Segreti
if ($Copia) {
    $uguale = $false
    if ($chiavi.Count -gt 0 -and (Test-Path $Copia)) {
        $h1 = (Get-FileHash $chiavi[0].FullName -Algorithm SHA256).Hash
        foreach ($c in @(Get-ChildItem $Copia -File -Recurse -ErrorAction SilentlyContinue)) {
            if ((Get-FileHash $c.FullName -Algorithm SHA256).Hash -eq $h1) { $uguale = $true }
        }
    }
    Riga $uguale "Copia di sicurezza identica all'originale" $Copia
} else {
    Riga $false "Copia di sicurezza della chiave" "indica dove sta con -Copia (chiavetta, altro disco); deve essere un posto diverso da questo computer"
}

# 6. Pacchetto per Google Play, firmato con la chiave giusta (non quella di prova)
$aab = @(Get-ChildItem (Join-Path $Cartella "app\build\outputs\bundle") -Recurse -Filter *.aab -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending)
Riga ($aab.Count -gt 0) "Pacchetto per Google Play (AAB)" (($aab | Select-Object -First 1 | ForEach-Object { $_.Name }) -join "")
if ($aab.Count -gt 0) {
    $keytool = Get-Command keytool -ErrorAction SilentlyContinue
    if ($keytool) { $keytool = $keytool.Source }
    else {
        $p = Join-Path $env:ProgramFiles "Android\Android Studio\jbr\bin\keytool.exe"
        if (Test-Path $p) { $keytool = $p }
    }
    if ($keytool) {
        $cert = (& $keytool -printcert -jarfile $aab[0].FullName 2>&1 | Out-String)
        $firmato = $cert -match "SHA-?256"
        $diProva = $cert -match "CN=Android Debug"
        Riga ($firmato -and -not $diProva) "AAB firmato con la tua chiave" $(if ($diProva) { "e' firmato con la chiave di prova" } else { "" })
    } else { Riga $false "keytool" "non trovato: non posso leggere la firma" }
}

Write-Output ""
if ($script:problemi -eq 0) { Write-Output "ESITO: PASSATO"; exit 0 }
else { Write-Output ("ESITO: NON PASSATO - problemi: " + $script:problemi); exit 1 }
