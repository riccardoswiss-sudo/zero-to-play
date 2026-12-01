# Controllo finale della fase 1 (preparazione).
# Uso:  powershell -ExecutionPolicy Bypass -File controllo.ps1 -Cartella "C:\percorso\della\app"
#       powershell -ExecutionPolicy Bypass -File controllo.ps1 -SoloComputer     (quando la cartella non esiste ancora)
# Non installa e non modifica niente: guarda e riferisce.
# Esce con 0 se tutto e' a posto, con 1 se manca qualcosa.

param(
    [string]$Cartella = (Get-Location).Path,
    [switch]$SoloComputer
)

$script:mancano = 0

function Riga([bool]$ok, [string]$nome, [string]$dettaglio) {
    if ($ok) { Write-Output ("OK     " + $nome + "  " + $dettaglio) }
    else { Write-Output ("MANCA  " + $nome + "  " + $dettaglio); $script:mancano++ }
}

function Avviso([string]$nome, [string]$dettaglio) {
    Write-Output ("NOTA   " + $nome + "  " + $dettaglio)
}

function Versione([string]$comando, [string]$argomento) {
    $c = Get-Command $comando -ErrorAction SilentlyContinue
    if (-not $c) { return $null }
    try { return ((& $comando $argomento 2>&1 | Select-Object -First 1) | Out-String).Trim() } catch { return $null }
}

Write-Output ("Controllo fase 1 - " + (Get-Date -Format "yyyy-MM-dd HH:mm"))
if (-not $SoloComputer) { Write-Output ("Cartella del progetto: " + $Cartella) }
Write-Output ""

# --- Strumenti sul computer ---
$v = Versione "git" "--version"
Riga ($null -ne $v) "Git" $v

$v = Versione "claude" "--version"
if ($null -ne $v) { Riga $true "Claude Code" $v }
elseif ($env:CLAUDECODE) { Riga $true "Claude Code" "in uso adesso (questo controllo gira dentro Claude Code)" }
else { Riga $false "Claude Code" "comando 'claude' non trovato" }

# Java: quello dentro Android Studio oppure uno installato a parte
$java = $null
$candidati = @(
    (Join-Path $env:ProgramFiles "Android\Android Studio\jbr\bin\java.exe")
)
if ($env:JAVA_HOME) { $candidati += (Join-Path $env:JAVA_HOME "bin\java.exe") }
foreach ($p in $candidati) { if (-not $java -and (Test-Path $p)) { $java = $p } }
if (-not $java) { $c = Get-Command java -ErrorAction SilentlyContinue; if ($c) { $java = $c.Source } }
Riga ($null -ne $java) "Java (JDK)" $java

$studio = Test-Path (Join-Path $env:ProgramFiles "Android\Android Studio\bin\studio64.exe")
Riga $studio "Android Studio" (Join-Path $env:ProgramFiles "Android\Android Studio")

# Android SDK
$sdk = $null
foreach ($p in @($env:ANDROID_HOME, $env:ANDROID_SDK_ROOT, (Join-Path $env:LOCALAPPDATA "Android\Sdk"))) {
    if (-not $sdk -and $p -and (Test-Path $p)) { $sdk = $p }
}
Riga ($null -ne $sdk) "Android SDK" $sdk
if ($sdk) {
    Riga (Test-Path (Join-Path $sdk "platform-tools\adb.exe")) "  adb (collegamento al telefono)" "platform-tools"
    $piattaforme = @(Get-ChildItem (Join-Path $sdk "platforms") -Directory -ErrorAction SilentlyContinue)
    Riga ($piattaforme.Count -gt 0) "  piattaforma Android" (($piattaforme | ForEach-Object { $_.Name }) -join ", ")
    $bt = @(Get-ChildItem (Join-Path $sdk "build-tools") -Directory -ErrorAction SilentlyContinue)
    Riga ($bt.Count -gt 0) "  build-tools" (($bt | ForEach-Object { $_.Name }) -join ", ")
}

# Misure del computer: solo lette. Il minimo richiesto va letto sulla pagina ufficiale
# di Android Studio e confrontato con questi numeri (qui non c'e' nessuna soglia fissa).
try {
    $lettera = (Split-Path -Qualifier $Cartella).TrimEnd(':')
    Avviso "Spazio libero" ([math]::Round((Get-PSDrive $lettera).Free / 1GB).ToString() + " GB sul disco " + $lettera + ": (quello da cui parte questo controllo)")
} catch { Avviso "Spazio libero" "non letto" }
try {
    $cs = Get-CimInstance Win32_ComputerSystem
    Avviso "Memoria" ([math]::Round($cs.TotalPhysicalMemory / 1GB).ToString() + " GB")
    Avviso "Processore" ((Get-CimInstance Win32_Processor | Select-Object -First 1).Name.Trim())
    Avviso "Sistema" ((Get-CimInstance Win32_OperatingSystem).Caption.Trim())
} catch { Avviso "Memoria e processore" "non letti" }

Write-Output ""

if ($SoloComputer) {
    if ($script:mancano -eq 0) { Write-Output "ESITO (solo computer): strumenti presenti. La cartella di lavoro non e' stata controllata."; exit 0 }
    else { Write-Output ("ESITO (solo computer): voci mancanti: " + $script:mancano); exit 1 }
}

# --- Cartella di lavoro ---
$esiste = Test-Path $Cartella -PathType Container
if ($Cartella -match "OneDrive|Dropbox|iCloud|Google Drive") {
    Riga $false "Cartella fuori dalle cartelle sincronizzate" "questa sta dentro una cartella sincronizzata: va spostata"
}
Riga $esiste "Cartella di lavoro" $Cartella
if ($esiste) {
    $claudeMd = Join-Path $Cartella "CLAUDE.md"
    $haRegole = (Test-Path $claudeMd) -and ((Get-Content $claudeMd -Raw -ErrorAction SilentlyContinue) -match "Regole fisse")
    Riga $haRegole "CLAUDE.md con le regole fisse" ""

    $statoFile = Join-Path $Cartella "STATO.md"
    Riga (Test-Path $statoFile) "STATO.md (la mappa)" ""
    if (Test-Path $statoFile) {
        $riempito = [bool](Select-String -Path $statoFile -Pattern "^- Nome provvisorio:\s*\S" -Encoding UTF8 -Quiet)
        Riga $riempito "STATO.md riempito (nome dell'app)" ""
    }

    $gi = Join-Path $Cartella ".gitignore"
    $testo = ""
    if (Test-Path $gi) { $testo = Get-Content $gi -Raw }
    $protegge = ($testo -match "\.jks") -and ($testo -match "\.keystore") -and ($testo -match "keystore\.properties")
    Riga $protegge ".gitignore che tiene fuori le chiavi" ""

    $haGit = Test-Path (Join-Path $Cartella ".git")
    Riga $haGit "Storico delle modifiche (git) avviato" ""
    if ($haGit -and (Get-Command git -ErrorAction SilentlyContinue)) {
        $primo = (& git -C $Cartella rev-list --count HEAD 2>$null | Out-String).Trim()
        Riga ($primo -match "^[1-9]") "Almeno un salvataggio nello storico" ""
        $nonSalvati = @(& git -C $Cartella status --porcelain 2>$null)
        if ($nonSalvati.Count -gt 0) { Avviso "Modifiche non ancora salvate nello storico" ($nonSalvati.Count.ToString() + " file") }
    }

    $imp = Join-Path $Cartella ".claude\settings.json"
    $nega = (Test-Path $imp) -and ((Get-Content $imp -Raw) -match '"deny"')
    Riga $nega "Divieto per Claude di leggere la cartella dei segreti" ".claude\settings.json"
}

Write-Output ""
if ($script:mancano -eq 0) {
    Write-Output "ESITO: PASSATO"
    exit 0
} else {
    Write-Output ("ESITO: NON PASSATO - voci mancanti: " + $script:mancano)
    exit 1
}
