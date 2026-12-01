# Prova della versione 1

Data: 1 dicembre 2026. Un computer solo, Windows 11.

## Come è stata fatta

Su questo computer manca il comando `claude` da terminale, quindi la skill **non è stata avviata scrivendo `/zero-to-play`**. Al suo posto: un Claude nuovo, senza nessuna conoscenza del lavoro fatto, ha ricevuto i file della skill e le risposte di una persona finta, con l'ordine di seguire le istruzioni alla lettera e di segnalare ogni punto poco chiaro. La prova è stata fatta due volte, in due cartelle vuote, e dopo ognuna il risultato è stato ricontrollato a mano.

Limiti imposti alla prova: nessun programma installato o tolto, nessun browser, niente scritto nella cartella utente vera, nessun caricamento su internet.

## Esito

| Che cosa | Esito |
|---|---|
| Prima prova: primo avvio del coordinatore, poi fase 1 fino al controllo finale | Controllo finale `ESITO: PASSATO`, ricontrollato a mano. Trovati 14 difetti nelle istruzioni |
| Seconda prova, dopo le correzioni e con le aggiunte (installazione unica, affidamento delle fasi) | Controllo finale `ESITO: PASSATO`, due salvataggi nello storico, nessuna modifica rimasta fuori, frase di consegna per la fase 2 scritta correttamente. Trovati altri 13 difetti, più piccoli |
| Controllo della fase 1 rilanciato sulla cartella della seconda prova dopo le ultime correzioni | `ESITO: PASSATO` |
| `installazione.ps1` senza `-Copia` sul computer vero | 6 skill mancanti, come atteso: non sono state installate nella cartella utente vera |
| `installazione.ps1 -Copia` in una cartella utente finta | 6 skill copiate, `ESITO: PASSATO`; cartella utente vera non toccata |
| Controllo fase 3 su un progetto con una chiave finta e una password finta scritta in un file | `NON PASSATO`, 3 problemi, indica i file senza stamparne il contenuto |
| Controllo fase 3 su un progetto pulito | `PASSATO` |
| Controllo fase 4 su una cartella senza progetto | `NON PASSATO`, 6 problemi, come atteso |
| Controllo fase 5 su un'app pubblica nota | `PASSATO` |
| Controllo fase 5 su un identificativo inesistente | `NON PASSATO` |
| Sintassi dei sei script, file di configurazione, rimandi tra i file | Nessun errore |
| Ricerca di nomi, indirizzi e dati da non pubblicare | Trovata solo la firma voluta |

## Difetti trovati e corretti

I più importanti:

- il primo controllo spaventava con cinque voci mancanti quando la cartella non esisteva ancora: ora c'è il modo «solo computer»;
- lo script conteneva una soglia fissa di spazio su disco, cioè una regola copiata: tolta, ora legge le misure e il minimo si legge sulla pagina ufficiale;
- nessuno chiedeva il nome provvisorio dell'app: aggiunta la domanda;
- la mappa nasceva in una sottocartella e alla ripresa non veniva ritrovata: aggiunto il segnaposto dei progetti;
- la mappa restava modificata e non salvata a fine fase: aggiunto il salvataggio finale e un controllo che lo segnala;
- su un Git appena installato il primo salvataggio si rifiuta finché non ha un nome: aggiunto il passo;
- mancava un posto nella mappa per le cose rimandate o non verificate: aggiunto;
- non era chiaro quando restare nella stessa conversazione e quando aprirne una nuova: chiarito.

## Che cosa NON è stato provato

- L'avvio vero con `/zero-to-play` dentro Claude Code e il caricamento automatico delle skill dalla loro descrizione.
- Le fasi 2, 3, 4 e 5 svolte da capo a fondo. Di queste sono stati provati solo gli script di controllo, su casi finti.
- Il controllo della fase 4 su un progetto Android vero con telefono collegato (apertura dell'app, lettura della firma).
- `installa.ps1` per intero: installerebbe programmi e scriverebbe nella cartella utente vera.
- L'installazione come plugin.
- Il passo del browser (fase 1, passo 4).
- Mac e Linux.
- Una persona vera che non ha mai programmato. È la prova che conta di più e va fatta prima di dire che il pacchetto funziona.

## Difetti noti rimasti

- `installazione.ps1` considera a posto una skill se trova il suo file principale: non si accorge se la copia è vecchia. Per aggiornare va ricopiata a mano.
- Il controllo della fase 1 non legge tutto quello che la pagina dei requisiti chiede (per esempio la virtualizzazione): la skill dice di segnarlo come non verificato.
- Le fasi 2 e 5 non hanno uno script per ogni passaggio: la prova è la pagina di Play Console letta o mostrata dalla persona.
