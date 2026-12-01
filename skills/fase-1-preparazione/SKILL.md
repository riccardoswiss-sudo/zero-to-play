---
name: fase-1-preparazione
description: Fase 1 del percorso «da zero a Google Play». Prepara il computer di chi non ha mai programmato - strumenti installati, browser di Claude collegato, cartella di lavoro, regole fisse scritte - e alla fine controlla che ci sia tutto. Usala quando bisogna installare gli strumenti, preparare la cartella dell'app o quando il coordinatore indica la fase 1.
---

# Fase 1: preparazione

Alla fine di questa fase la persona ha un computer pronto e una cartella di lavoro con le sue regole. Non si scrive ancora una riga dell'app.

Prima leggi [le regole fisse](../zero-to-play/riferimenti/regole-fisse.md), se non l'hai già fatto in questa conversazione.

## Passo 1: guarda cosa c'è già

Non installare niente alla cieca. Lancia il controllo e leggi cosa manca:

```
powershell -ExecutionPolicy Bypass -File "${CLAUDE_SKILL_DIR}/controllo.ps1" -SoloComputer
```

Con `-SoloComputer` guarda solo i programmi e le misure del computer: la cartella di lavoro non esiste ancora e si controlla alla fine. Se il coordinatore l'ha appena lanciato in questa conversazione, usa quel risultato senza rilanciarlo.

Su Mac e Linux lo script non c'è ancora: fai gli stessi controlli a mano (`git --version`, `claude --version`, presenza di Android Studio e della cartella dell'SDK, `adb version`).

Controlla anche che il computer regga:

1. Leggi la pagina di installazione di Android Studio indicata in [fonti ufficiali](../zero-to-play/riferimenti/fonti-ufficiali.md) (quella che finisce in `/studio/install`). Basta scaricarne il testo, non serve il browser. La pagina è lunga: cerca la tabella «Requisiti di sistema» (in inglese «System requirements»).
2. Confronta memoria, spazio, processore e sistema richiesti con le righe `NOTA` del controllo. Lo spazio libero indicato è quello del disco da cui è partito il controllo: se la cartella di lavoro andrà su un altro disco, leggi lo spazio di quello. Non chiedere questi dati alla persona. Quello che la pagina chiede e il controllo non legge (per esempio la virtualizzazione o la misura dello schermo) leggilo tu con un comando se riesci; altrimenti segnalo come «non verificato» e vai avanti: non blocca.
3. Se il computer è sotto il minimo in qualcosa, dillo adesso in parole semplici: che cosa manca e che cosa comporta (di solito lentezza, soprattutto con il telefono finto sullo schermo, che in questo percorso non si usa). Poi decide la persona se andare avanti. Tieni da parte la sua decisione e scrivila in `STATO.md` appena il file esiste (passo 6). Se manca lo spazio su disco, invece, ci si ferma: va liberato prima.

Se il controllo dice che i programmi ci sono tutti, salta i passi 2 e 3 e vai al passo 4.

## Passo 2: installa quello che manca

Servono tre cose: **Git** (tiene lo storico delle modifiche), **Claude Code** (già presente, se stai leggendo questo) e **Android Studio** (contiene tutto il necessario per costruire app Android).

Su Windows si installano con un solo comando. Durante l'installazione compaiono le condizioni d'uso dei programmi: le legge e le accetta la persona, quindi il comando lo lancia lei.

1. Di' che cosa manca e chiedi l'ok a installarlo. Poi di' alla persona di aprire **PowerShell** (tasto Windows, scrivere «PowerShell», Invio) e incollare il comando qui sotto. Togli dal comando i programmi che ci sono già:

   ```powershell
   winget install --id Git.Git -e; winget install --id Google.AndroidStudio -e
   ```

   È un comando solo anche se installa due programmi: uno dopo l'altro, senza altri passaggi.

2. Mentre gira, resta con lei: se compare una domanda, spiegale che cosa chiede.
3. Quando ha finito, chiedile di chiudere e riaprire PowerShell e Claude Code: i programmi nuovi si vedono solo in una finestra nuova.

Su Mac: Android Studio e Git si installano con Homebrew (`brew install --cask android-studio` e `brew install git`), oppure dalla pagina ufficiale. Su Linux: segui la pagina ufficiale di Android Studio.

Se un nome di pacchetto non viene trovato, non inventarne un altro: cercalo con `winget search` e leggi il risultato.

## Passo 3: primo avvio di Android Studio

La prima volta Android Studio scarica i pezzi che servono per costruire le app (l'SDK). Sono clic che fa la persona, perché c'è una licenza da accettare.

1. Chiedile di aprire Android Studio dal menu Start.
2. Dille di scegliere l'installazione **Standard** e andare avanti fino a «Finish». Lo scaricamento dura diversi minuti.
3. Quando ha finito, può chiudere Android Studio.
4. Rilancia il controllo del passo 1: ora devono comparire `Android SDK`, `adb`, una piattaforma e i `build-tools`.

## Passo 4: il browser di Claude

Nelle fasi 2 e 5 dovrai aprire pagine insieme alla persona e leggere che cosa c'è scritto.

1. Guarda se hai già strumenti per il browser (nell'app Claude per computer c'è un browser interno; da terminale c'è l'estensione Claude in Chrome). Se li hai, vai direttamente alla prova del punto 3.
2. Se non li hai: leggi la pagina «Usare il browser» in [fonti ufficiali](../zero-to-play/riferimenti/fonti-ufficiali.md) e guida la persona a installare l'estensione e a collegarla con il comando `/chrome`. L'estensione la installa lei.
3. Prova: apri `https://play.google.com/console/about/` e leggi il titolo della pagina. Se lo leggi, il browser funziona.
4. Se non si riesce a collegarlo, non bloccare tutto: scrivilo in `STATO.md` tra le cose rimandate, come «browser: NON VERIFICATO». Si potrà lavorare lo stesso, con la persona che apre le pagine e ti dice o ti mostra cosa vede.

## Passo 5: dove far girare il lavoro

Segui [questa pagina](../zero-to-play/riferimenti/dove-far-girare.md): tre domande, una alla volta. Scrivi la scelta in `STATO.md`. Nella quasi totalità dei casi si resta sul computer di casa.

## Passo 6: la cartella di lavoro

1. Se l'app non ha ancora un nome provvisorio, chiedilo adesso: basta una o due parole, si potrà cambiare.
2. Proponi una cartella con un percorso corto, senza spazi e senza accenti, **fuori** dalle cartelle sincronizzate (OneDrive, Dropbox, iCloud): per esempio `C:\app\nome-app`. Le cartelle sincronizzate rovinano i file mentre l'app viene costruita. Attenzione: su molti computer anche Documenti e Desktop sono dentro OneDrive; controlla il percorso vero prima di proporlo.
3. Con l'ok della persona, creala tu. Se esiste già e non è vuota, non usarla: guarda che cosa contiene e proponi un altro nome. Se il computer non ti lascia creare la cartella in quel punto, proponine una dentro la cartella utente (per esempio `C:\Users\<nome>\app\nome-app`), sempre fuori dalle cartelle sincronizzate.
4. Copia dentro, dai modelli in `../zero-to-play/modelli/`:
   - `CLAUDE.md` → `CLAUDE.md` (le regole fisse del progetto);
   - `STATO.md` → `STATO.md` (la mappa);
   - `gitignore.txt` → `.gitignore` (tiene le chiavi fuori dallo storico);
   - `settings.json` → `.claude/settings.json` (ti vieta di leggere la cartella dei segreti).
5. Riempi in `CLAUDE.md` e in `STATO.md` il nome provvisorio dell'app, cosa fa e per chi, con le parole della persona. In `STATO.md` scrivi anche: dove gira il lavoro (passo 5), la cartella del progetto, e la cartella dei segreti prevista (`.segreti-app\<nome-app>` nella cartella utente, con la nota «si crea nella fase 3»), più le decisioni e le cose rimandate raccolte fin qui.
6. Leggi `CLAUDE.md` insieme a lei, riga per riga. Chiedile se vuole aggiungere una regola sua. Sono le sue regole: deve riconoscerle.
7. Avvia lo storico delle modifiche: `git init` nella cartella e un primo salvataggio dei quattro file. Resta tutto sul computer: niente viene caricato su internet. Su un Git appena installato il salvataggio si rifiuta finché non sa chi sei: chiedi alla persona con che nome vuole firmare le modifiche e impostalo **solo per questa cartella** (`git config user.name` e `git config user.email`, senza `--global`). Come indirizzo va bene quello che la persona indica; se non vuole metterne uno vero, usa `nome@example.invalid`.
8. Scrivi il percorso della cartella nel segnaposto dei progetti, come indicato dal coordinatore («Dove sta il progetto»): così ogni conversazione futura la ritrova, da qualunque cartella parta.
9. Di' alla persona che da ora in poi conviene aprire Claude Code **in questa cartella**, e spiegale come nel modo che sta usando: nell'app, scegliendo questa cartella quando crea una conversazione nuova; dal terminale, scrivendo prima `cd` seguito dal percorso della cartella e poi `claude`.

## Controllo finale

```
powershell -ExecutionPolicy Bypass -File "${CLAUDE_SKILL_DIR}/controllo.ps1" -Cartella "<cartella del progetto>"
```

La fase è chiusa solo se l'ultima riga dice `ESITO: PASSATO`. Mostra il risultato alla persona.

Se dice `NON PASSATO`, sistema le voci segnate `MANCA` e rilancialo. Non passare alla fase 2 con una voce mancante.

Il browser non è tra le voci dello script. Se la prova del passo 4 non è riuscita o non è stata fatta, la fase si chiude lo stesso, ma in `STATO.md` deve restare scritto «browser: NON VERIFICATO» tra le cose rimandate: la fase 2 lo ritroverà lì.

Poi aggiorna `STATO.md`: fase 1 «chiuso», data, prossimo passo «Fase 2: account e iscrizioni». Nel registro dei controlli scrivi data e ora, l'ultima riga dell'esito e le eventuali righe `NOTA` che contano; nella colonna «Prova» della tabella basta il rimando a quella riga del registro. Per ultimo salva `STATO.md` nello storico (`git commit`) e rilancia il controllo un'ultima volta: deve dire ancora `ESITO: PASSATO` e non deve comparire la nota sulle modifiche non salvate.
