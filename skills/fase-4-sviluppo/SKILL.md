---
name: fase-4-sviluppo
description: Fase 4 del percorso «da zero a Google Play». Porta dall'idea a una prima app Android piccola che parte su un telefono vero, poi crea la chiave di firma, la mette al sicuro con una copia e produce il pacchetto firmato per Google Play. Usala quando si comincia a costruire l'app, quando va provata sul telefono, quando serve la chiave di firma o quando il coordinatore indica la fase 4.
---

# Fase 4: sviluppo

Alla fine di questa fase c'è un'app piccola ma vera: si apre sul telefono della persona, è firmata con la sua chiave, e la chiave ha una copia in un altro posto.

Prima leggi [le regole fisse](../zero-to-play/riferimenti/regole-fisse.md).

## Passo 1: rimpicciolisci l'idea

Chi comincia vuole tutto subito. La prima versione deve fare **una cosa sola, bene**.

1. Fatti raccontare l'idea. Poi chiedi: «Se l'app potesse fare una cosa sola, quale sarebbe?»
2. Scrivi in `STATO.md` due elenchi: «Prima versione» (al massimo tre voci) e «Dopo».
3. Rileggi i due elenchi con la persona e fatti dire che vanno bene.

## Passo 2: controlla i permessi prima di scrivere codice

Alcune funzioni Google le ammette solo per certi tipi di app, o chiede moduli e video. Scoprirlo dopo aver costruito tutto costa settimane.

1. Elenca che cosa dovrà usare l'app: internet, fotocamera, posizione, contatti, notifiche, file, e così via.
2. Per ogni voce delicata apri la pagina corrispondente in [fonti ufficiali](../zero-to-play/riferimenti/fonti-ufficiali.md), sezione «Permessi e funzioni che richiedono una dichiarazione a parte», e leggi se il tipo di app della persona rientra nei casi ammessi.
3. Se una funzione non è ammessa o richiede un'approvazione lunga, dillo adesso e proponi come farne a meno nella prima versione.
4. Crea nel progetto il file `DICHIARAZIONI.md` con una tabella: funzione o permesso, perché serve, che cosa andrà dichiarato a Google. Servirà nella fase 5 e a ogni aggiornamento.

## Passo 3: l'identificativo dell'app

Ogni app ha un nome tecnico unico, tipo `it.cognome.nomeapp`. **Dopo la pubblicazione non si può più cambiare.**

1. Proponine uno: minuscolo, senza spazi, che cominci con un dominio che la persona possiede letto al contrario, oppure con `it.` seguito dal suo nome. Mai `com.example`.
2. Fatti dare l'ok e scrivilo in `STATO.md`.

## Passo 4: crea il progetto

1. Leggi oggi, nelle fonti ufficiali, la pagina sul livello API target: è la versione di Android a cui l'app deve puntare per essere accettata.
2. Guida la persona a creare il progetto da Android Studio: **New Project → Empty Activity**, nome dell'app, identificativo deciso al passo 3, cartella = la cartella di lavoro, linguaggio Kotlin. Sono pochi clic e così il progetto nasce con le versioni giuste. Se Android Studio rifiuta la cartella perché non è vuota, fallo creare in una sottocartella e poi sposta tu i file nella cartella di lavoro.
3. Controlla che in `app/build.gradle.kts` l'identificativo e il livello target siano quelli giusti. Sistemali tu se serve.
4. Controlla che il `.gitignore` della fase 1 sia ancora al suo posto (Android Studio a volte lo riscrive): le righe sulle chiavi devono esserci.

## Passo 5: prima costruzione

1. Costruisci l'app di prova dalla cartella del progetto:

   ```
   .\gradlew.bat assembleDebug
   ```

   Se manca Java, usa quello dentro Android Studio impostando `JAVA_HOME` sulla sua cartella `jbr` solo per questo comando.
2. La prima volta scarica molte cose e può durare parecchi minuti. Guarda l'uscita mentre scorre: al primo errore fermati e leggilo.
3. La prova che ha funzionato è la riga `BUILD SUCCESSFUL` **e** il file `.apk` in `app\build\outputs\apk\debug\`. Controlla tutte e due.

## Passo 6: il telefono vero

1. Leggi la pagina ufficiale «Provare l'app su un telefono vero» e guida la persona ad attivare sul suo telefono le opzioni sviluppatore e il debug USB. I nomi dei menu cambiano da marca a marca: se non li trova, cerca il percorso per il modello esatto.
2. Falle collegare il telefono con il cavo. Lancia `adb devices`.
   - `device` → collegato.
   - `unauthorized` → sul telefono è comparsa una domanda: va toccato «Consenti».
   - niente → prova un altro cavo (molti cavi caricano e basta) e un'altra porta; su Windows può servire il driver della marca, indicato nella pagina ufficiale.
3. Installa l'app: `.\gradlew.bat installDebug`.
4. Aprila e guarda tu che cosa c'è sullo schermo, con una schermata presa dal telefono (`adb exec-out screencap -p`). Poi chiedi alla persona se vede la stessa cosa.

## Passo 7: costruisci la prima versione

Ora si lavora sull'elenco «Prima versione», una voce alla volta:

1. Di' in una frase che cosa stai per aggiungere.
2. Scrivi il codice.
3. Costruisci, installa sul telefono, guarda la schermata.
4. Fai provare la persona e chiedi se è quello che voleva.
5. Quando funziona, salva nello storico (`git commit`, resta sul computer) con una frase che dica che cosa è cambiato.

Non aggiungere funzioni che la persona non ha chiesto. Non aggiungere permessi che non servono: ogni permesso in più è una dichiarazione in più. Se aggiungi un permesso o una libreria che raccoglie dati, aggiorna subito `DICHIARAZIONI.md`.

Prima di passare oltre fai queste prove sul telefono, e scrivi l'esito di ognuna in `STATO.md`:
- chiudere e riaprire l'app;
- ruotare il telefono;
- usarla senza internet;
- premere «indietro» in ogni schermata;
- negare ogni permesso che l'app chiede: non deve chiudersi.

## Passo 8: la chiave di firma

Spiega: «Questa chiave è il tuo timbro. Senza, non puoi aggiornare l'app. Va tenuta al sicuro e in due posti.» Poi leggi oggi la pagina ufficiale sulla firma dell'app e sulla chiave di caricamento.

1. La persona apre una **sua** finestra di PowerShell (non questa conversazione) e incolla il comando che le prepari, con il percorso della cartella dei segreti già scritto:

   ```powershell
   & "$env:ProgramFiles\Android\Android Studio\jbr\bin\keytool.exe" -genkeypair -v -keystore "$HOME\.segreti-app\<nome-app>\chiave-caricamento.jks" -alias upload -keyalg RSA -keysize 2048 -validity 10000
   ```

   Il comando le chiede una password e alcuni dati (nome, città, paese). La password la sceglie lei e la salva subito nel gestore di password.
2. Nella stessa cartella dei segreti la persona crea con il Blocco note il file `keystore.properties`, che scrive lei, con queste quattro righe:

   ```
   storeFile=chiave-caricamento.jks
   storePassword=<la sua password>
   keyAlias=upload
   keyPassword=<la sua password>
   ```

   Tu non apri quel file. Controlli solo che esista.
3. Nel file `app/build.gradle.kts` scrivi la configurazione di firma in modo che legga quel file dalla cartella utente (`System.getProperty("user.home")`), senza nessuna password nel progetto.
4. **Copia di sicurezza, subito.** La persona copia `chiave-caricamento.jks` nel posto deciso nella fase 3 (chiavetta, altro disco). La password è già nel gestore. Scrivi in `STATO.md` dove sta la copia e in che data è stata fatta.
5. Costruisci il pacchetto per Google Play:

   ```
   .\gradlew.bat bundleRelease
   ```

   Il file `.aab` finisce in `app\build\outputs\bundle\release\`.

Se in futuro la chiave si perde davvero, esiste una procedura ufficiale per chiederne il ripristino a Google (è nella pagina sulla firma dell'app): non è immediata, ma l'app non è persa. Non creare mai una chiave nuova «per fare prima» senza seguire quella procedura.

## Controllo finale

Con il telefono collegato:

```
powershell -ExecutionPolicy Bypass -File "${CLAUDE_SKILL_DIR}/controllo.ps1" -Cartella "<cartella del progetto>" -Copia "<dove sta la copia della chiave>"
```

Lo script verifica: progetto presente, identificativo valido, app di prova costruita, telefono vero collegato, app installata e ancora viva dopo qualche secondo, chiave nella cartella dei segreti, copia identica all'originale, pacchetto `.aab` firmato con la chiave della persona e non con quella di prova.

Rilancia anche il controllo della fase 3: dopo aver lavorato sul codice, nel progetto non deve essere finito nessun segreto.

La fase è chiusa solo con `ESITO: PASSATO` su tutti e due. Se la copia sta su una chiavetta che ora non è collegata, falla collegare: una copia che non si riesce a leggere non è una copia.

Aggiorna `STATO.md`: stato, data, righe degli esiti, prossimo passo «Fase 5: pubblicazione».
