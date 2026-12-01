---
name: fase-3-chiavi
description: Fase 3 del percorso «da zero a Google Play». Prepara il posto sicuro per chiavi, token e file segreti (mai in chat, mai nel progetto, mai su GitHub) e, se serve, dà a Claude l'accesso a Google Play via API con i permessi minimi; alla fine cerca segreti finiti nel posto sbagliato. Usala quando si parla di chiavi, API, token, account di servizio, password dell'app o quando il coordinatore indica la fase 3.
---

# Fase 3: chiavi, API e token

Alla fine di questa fase i segreti hanno un posto solo, fuori dal progetto, e un controllo dimostra che nel progetto non ce n'è nessuno.

Prima leggi [le regole fisse](../zero-to-play/riferimenti/regole-fisse.md).

## Spiega prima che cosa sono

Con parole semplici, in poche righe:

- Una **chiave** o un **token** è una password fatta per i programmi invece che per le persone. Chi la possiede può fare quello che quella chiave permette.
- La **chiave di firma** dell'app è il timbro che dimostra che gli aggiornamenti vengono da te. Si crea nella fase 4.
- Un'**API** è la porta di servizio con cui un programma parla con un servizio senza passare dal sito. Serve a far fare a Claude, in modo controllabile, cose come caricare una nuova versione.

## Le tre regole dei segreti

1. **Mai in chat.** Non li chiedi e la persona non li incolla. Se succede, quel segreto va considerato bruciato: si cancella e se ne crea uno nuovo.
2. **Mai nel progetto.** Né come file né scritti dentro un file. Il progetto prima o poi viene copiato, condiviso o caricato da qualche parte.
3. **Mai su GitHub**, nemmeno in un progetto privato.

## Passo 1: la cartella dei segreti

1. Crea la cartella `.segreti-app\<nome-app>` dentro la cartella utente (su Windows `C:\Users\<nome>\.segreti-app\<nome-app>`). È fuori dal progetto e non è seguita da git.
2. Verifica che in `.claude/settings.json` del progetto ci sia il divieto di lettura messo nella fase 1. Tu in quella cartella non leggi: puoi solo controllare che un file esista. Quel divieto è una barriera, non una cassaforte: ferma i tuoi strumenti di lettura, non un programma lanciato da te. Quindi la regola vale anche dove la barriera non arriva: non scrivere e non lanciare mai un comando che stampi il contenuto di quei file.
3. Scrivi il percorso in `STATO.md`.
4. Spiega alla persona che in questa cartella finiranno: la chiave di firma (fase 4), il file con le sue password di firma, e l'eventuale chiave per l'API.

## Passo 2: la copia di sicurezza

Un disco che si rompe non deve portarsi via tutto.

1. Chiedi alla persona dove vuole tenere la seconda copia: una chiavetta che resta in un cassetto, un altro disco, o il suo gestore di password se accetta file allegati. Deve essere un posto diverso da questo computer.
2. Scrivi in `STATO.md` dove sarà (il posto, non il contenuto). La copia vera si fa nella fase 4, appena esiste la chiave di firma.

## Passo 3: accesso automatico a Google Play (facoltativo)

Chiedi: «Vuoi che in futuro sia io a caricare le nuove versioni, o preferisci farlo tu dal sito?» Per la prima app si può benissimo fare tutto dal sito: in quel caso salta al controllo finale e scrivi in `STATO.md` che l'accesso automatico è rimandato.

Tieni presente due limiti, e dilli alla persona:
- di solito la prima versione di un'app va caricata dal sito; l'accesso automatico serve dagli aggiornamenti in poi;
- alcune parti di Play Console (in genere le dichiarazioni in «Contenuti dell'app» e il pulsante di invio in revisione in certi casi) si possono fare solo dal sito. Quando una cosa non si può fare via API, dillo chiaramente invece di aggirarla.

Se la persona vuole l'accesso automatico:

1. Leggi oggi, in [fonti ufficiali](../zero-to-play/riferimenti/fonti-ufficiali.md), la pagina su come attivare l'API di pubblicazione e quella con l'elenco dei permessi.
2. Guida la persona, schermata per schermata, a creare un **account di servizio** in Google Cloud: è un utente finto, fatto per i programmi. I passaggi esatti sono nella pagina appena letta.
3. Quando Google le fa scaricare il file della chiave (finisce in `.json`), dille di spostarlo subito dalla cartella Download alla cartella dei segreti. Non aprirlo e non farti dire che cosa contiene.
4. Guida la persona a invitare l'account di servizio in Play Console con i **permessi minimi**:
   - solo sull'app in questione, non su tutto l'account;
   - solo quello che serve per caricare versioni sui canali di test e leggere lo stato;
   - niente amministrazione, niente dati finanziari, niente gestione degli utenti.
   Il permesso di rilasciare in produzione si aggiunge più avanti, se e quando la persona lo decide.
5. Fai salvare alla persona, come variabile d'ambiente utente, **il percorso** del file (non il contenuto). Su Windows, in PowerShell suo:

   ```powershell
   [Environment]::SetEnvironmentVariable("ANDROID_PUBLISHER_CREDENTIALS", "$HOME\.segreti-app\<nome-app>\<nome-file>.json", "User")
   ```

6. Prova di sola lettura: quando l'app esisterà in Play Console (fase 5), fai una chiamata che legge soltanto e mostra il risultato. Fino ad allora scrivi in `STATO.md`: «accesso API creato, **NON VERIFICATO**: manca l'app in Play Console».

## Altri servizi con una chiave

Se l'app userà altri servizi (mappe, notifiche, pagamenti), per ognuno vale lo stesso schema: la chiave la crea la persona sul sito del servizio, con i permessi più stretti possibili; il file o il valore va nella cartella dei segreti; nel progetto entra solo il modo di leggerla da lì. Le chiavi che per forza finiscono dentro l'app vanno limitate, sul sito del servizio, al solo identificativo e alla sola firma dell'app.

## Controllo finale

```
powershell -ExecutionPolicy Bypass -File "${CLAUDE_SKILL_DIR}/controllo.ps1" -Cartella "<cartella del progetto>"
```

Aggiungi `-ConApi` se è stato creato l'accesso automatico.

Lo script cerca file-chiave e segreti scritti nel progetto e nello storico git, e verifica che la cartella dei segreti sia fuori. Dice solo **in quale file** ha trovato qualcosa, mai che cosa.

- `ESITO: PASSATO` → fase chiusa.
- `PROBLEMA` su un file del progetto → sposta il file nella cartella dei segreti. Se era già finito nello storico git o è stato caricato da qualche parte, quel segreto va rifatto da capo: toglierlo dopo non basta.

Questo controllo va rilanciato **ogni volta prima di caricare il progetto fuori dal computer** e prima di ogni pubblicazione.

Aggiorna `STATO.md`: stato, data, riga dell'esito, e che cosa è stato rimandato.
