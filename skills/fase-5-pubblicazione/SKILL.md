---
name: fase-5-pubblicazione
description: Fase 5 del percorso «da zero a Google Play». Prepara scheda dello store, informativa sulla privacy e dichiarazioni obbligatorie (Sicurezza dei dati, permessi sensibili), fa i test richiesti, invia in revisione con l'ok della persona, gestisce un eventuale rifiuto di Google e spiega come fare gli aggiornamenti. Usala quando l'app è pronta per Google Play, quando Google ha rifiutato una versione, quando va pubblicato un aggiornamento o quando il coordinatore indica la fase 5.
---

# Fase 5: pubblicazione e mantenimento

Alla fine di questa fase l'app è visibile su Google Play e la persona sa come aggiornarla e che cosa tenere d'occhio.

Prima leggi [le regole fisse](../zero-to-play/riferimenti/regole-fisse.md). Qui conta soprattutto la 3: **niente parte verso Google senza un sì esplicito della persona, ogni volta.**

Questa fase richiede che la fase 2 sia chiusa (account attivo) e la fase 4 chiusa (pacchetto firmato).

## Passo 1: leggi le regole di oggi

Apri e leggi per intero, in [fonti ufficiali](../zero-to-play/riferimenti/fonti-ufficiali.md):

- «Elenco di ciò che va compilato prima della revisione»;
- «Requisiti di test prima della produzione» (per il tipo di account della persona);
- «Scadenze delle norme in arrivo».

Di' alla persona, con la data di oggi, quali tappe la aspettano e quanto durano secondo le pagine. Se è previsto un periodo di prova con dei tester, dillo subito: è la parte più lunga e conviene cominciare a cercare le persone adesso.

## Passo 2: crea l'app in Play Console

1. La persona apre Play Console e crea l'app: nome, lingua, app o gioco, gratuita o a pagamento.
2. Prima che scelga tra gratuita e a pagamento, leggi sulla pagina ufficiale che cosa si può cambiare dopo e che cosa no, e diglielo.
3. Le dichiarazioni iniziali che Google chiede di accettare le accetta lei.

## Passo 3: la tabella della coerenza

Il motivo più comune di rifiuto non è un errore nell'app: è che **quattro posti dicono cose diverse**. L'app fa una cosa, la descrizione non la nomina, una dichiarazione è rimasta quella di mesi prima.

Riprendi `DICHIARAZIONI.md` e completalo partendo dall'app vera, non dalla memoria:

1. Leggi il file dei permessi dell'app così com'è nel pacchetto costruito (il manifesto unito, che contiene anche i permessi aggiunti dalle librerie).
2. Per ogni permesso, servizio o libreria che tratta dati, riempi una riga con cinque colonne:
   - che cosa fa davvero l'app;
   - che cosa dice la **descrizione** nella scheda dello store;
   - che cosa dice la **dichiarazione** in «Contenuti dell'app»;
   - che cosa dice la sezione **Sicurezza dei dati**;
   - che cosa dice l'**informativa sulla privacy**.
3. Ogni riga deve raccontare la stessa cosa in tutte e cinque le colonne. Se una funzione delicata c'è nell'app, deve essere nominata anche nella descrizione.

Questa tabella si rifà a ogni aggiornamento. Una riga tolta dalla descrizione «per accorciare» può far rifiutare la versione dopo.

## Passo 4: informativa sulla privacy

1. Serve una pagina pubblica su internet. Chiedi alla persona dove può pubblicarla (un suo sito, o una pagina gratuita). Decide lei.
2. Scrivi il testo partendo dalla tabella: che dati tratta l'app, perché, per quanto tempo, a chi vanno, come chiedere la cancellazione. Solo cose vere e verificate nel codice. Se l'app non raccoglie niente, il testo lo dice in poche righe.
3. Di' con chiarezza che non sei un avvocato: se l'app tratta dati delicati, il testo va fatto vedere a qualcuno del mestiere.
4. La persona pubblica la pagina. Tu controlli aprendo l'indirizzo: deve rispondere e mostrare il testo.

## Passo 5: le dichiarazioni in «Contenuti dell'app»

Sono moduli che compila la persona sul sito, perché è lei che dichiara. Tu prepari le risposte.

1. Per ogni modulo (privacy, annunci, accesso all'app, pubblico di destinazione, classificazione dei contenuti, Sicurezza dei dati, eventuali permessi sensibili) leggi la pagina ufficiale e prepara le risposte in un elenco, con accanto il motivo preso dalla tabella.
2. La persona le inserisce e salva. Alcuni moduli non si salvano se manca un pezzo obbligatorio (per esempio un video): dopo il salvataggio falle **ricaricare la pagina** e controlla che le risposte siano ancora lì.
3. Leggi tu la pagina, o fatti dare una schermata, per ogni modulo. Segna in `DICHIARAZIONI.md` la data in cui ogni modulo è stato salvato.

Rispondi sempre il vero. Una risposta comoda oggi è un rifiuto o una rimozione domani.

## Passo 6: la scheda dello store

1. Titolo, descrizione breve e descrizione completa: scrivili con la persona. Frasi concrete su che cosa fa l'app, nessuna promessa che l'app non mantiene, nessun confronto con altre app, nessuna parola come «la migliore» o «numero uno».
2. Schermate: prendile dal telefono vero con l'app vera (`adb exec-out screencap -p`). Niente immagini inventate.
3. Icona e immagine di copertina nelle misure che chiede oggi Play Console: leggi le misure sulla pagina di caricamento.
4. Rileggi tutto ad alta voce con la persona prima di salvare.

## Passo 7: test

1. Carica il pacchetto `.aab` nel **test interno**. La prima volta di solito va fatto dal sito, dalla persona.
2. Falla iscrivere come tester e installare l'app **da Google Play** sul suo telefono. È un'altra app rispetto a quella installata con il cavo: va provata di nuovo, con le stesse prove della fase 4.
3. Se l'accesso automatico della fase 3 era rimasto «non verificato», ora che l'app esiste fai la prova di sola lettura e scrivi l'esito.
4. Se per il tipo di account è richiesto un test chiuso con più persone, organizzalo seguendo la pagina ufficiale. Scrivi in `STATO.md` la data di inizio, quando finisce e quando ricontrollare. Durante l'attesa guarda ogni pochi giorni che i tester siano ancora attivi.

## Passo 8: invio in revisione

1. Rilancia i controlli delle fasi 3 e 4.
2. Rileggi la tabella della coerenza.
3. Mostra alla persona l'elenco esatto di che cosa sta per partire: versione, testi, dichiarazioni. Chiedi: «Invio in revisione?» e aspetta un sì.
4. L'invio lo fa lei dal sito, oppure tu se ti ha detto di sì e hai lo strumento per farlo.
5. Scrivi in `STATO.md`: «in revisione dal …», tra le cose in attesa. I tempi li dice la pagina ufficiale, non tu.

## Se Google rifiuta

Succede spesso, anche a chi lo fa di mestiere. Non è una condanna.

1. **Leggi l'email originale di Google per intero**, compresi allegati e collegamenti. Non fidarti dell'oggetto o di un riassunto. Guarda anche la pagina «Stato delle norme» dell'app.
2. Leggi sulla pagina ufficiale che cosa succede in caso di rifiuto (per esempio se la versione precedente resta visibile) e dillo alla persona, per toglierle l'ansia con un fatto e non con una frase.
3. Cerca la causa in **tutti e cinque** i posti della tabella, non solo nel primo che sembra colpevole. Spesso la causa vera è una dichiarazione vecchia che nessuno ha più guardato.
4. Apri la norma citata nell'email e leggila.
5. Prepara **una sola** correzione completa: app, descrizione, dichiarazioni, informativa. Mandare pezzi separati allunga i tempi.
6. Con l'ok della persona, reinvia.
7. Se dopo aver letto la norma siete convinti che Google abbia sbagliato, c'è la procedura di ricorso: è descritta nelle fonti ufficiali.
8. Scrivi in `STATO.md` che cosa era successo e come è stato risolto. Aggiungi a `DICHIARAZIONI.md` una riga di promemoria perché non ricapiti.

## Controllo finale

```
powershell -ExecutionPolicy Bypass -File "${CLAUDE_SKILL_DIR}/controllo.ps1" -IdApp "<identificativo dell'app>"
```

Lo script apre la pagina pubblica di Google Play. `ESITO: PASSATO` vuol dire che l'app è fuori. Poi:

1. apri la pagina e controlla che versione e testi siano quelli inviati;
2. fai installare l'app da Google Play alla persona, su un telefono, e falle fare un giro completo.

Finché l'app è in revisione o in test chiuso, la fase è **ferma (in attesa di Google)**, non chiusa. Scrivilo così.

Aggiorna `STATO.md`: stato, data, indirizzo della pagina pubblica.

## Mantenimento

Da scrivere in `STATO.md` come promemoria, e da ripetere alla persona.

**Per ogni aggiornamento**
1. Aumenta il numero di versione (ogni caricamento deve avere un numero più alto del precedente).
2. Prova sul telefono vero.
3. Rilancia i controlli delle fasi 3 e 4.
4. Rifai la tabella della coerenza: è cambiato un permesso, una libreria, un testo?
5. Carica prima nel test interno, installa da Google Play, prova.
6. Chiedi l'ok e manda in produzione. Poi controlla sulla pagina pubblica che la versione sia quella nuova.

**Una volta al mese**
- Leggi la pagina delle scadenze delle norme: se una riguarda l'app, scrivi la data in `STATO.md`.
- Leggi le email arrivate da Google all'indirizzo dedicato, per intero.
- Guarda in Play Console arresti anomali e recensioni.
- Controlla che la copia della chiave di firma si legga ancora.

**Se scopri che una frase pubblicata non è vera** (nella scheda o nell'informativa): si corregge subito, senza aspettare il prossimo aggiornamento.

**Se si perde la chiave di caricamento**: segui la procedura ufficiale di ripristino indicata nella pagina sulla firma dell'app.
