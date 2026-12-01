# Da zero a Google Play

Hai un'idea per un'app e non hai mai programmato? Questo pacchetto di skill per Claude Code ti accompagna dall'idea fino all'app Android pubblicata su Google Play, e poi negli aggiornamenti.

![Come funziona, in un minuto](media/come-funziona.gif)

Il video intero è in [media/come-funziona.mp4](media/come-funziona.mp4).

Non è un manuale da leggere. Claude fa i passi insieme a te e, dopo ognuno, controlla che sia riuscito davvero prima di dirti «fatto».

## Perché esiste

Claude risponde bene alle domande. Ma chi comincia non sa quali domande fare: non sa che serve una chiave di firma, che Google chiede delle dichiarazioni, che una password incollata nel posto sbagliato è un guaio. Questo pacchetto mette in fila tutto quello che nessuno ti dice, nell'ordine giusto, e tiene il filo tra una conversazione e l'altra.

## Che cosa fa

Cinque tappe. Ognuna si chiude solo quando il suo controllo è passato.

| Tappa | Alla fine hai | Come si controlla |
|---|---|---|
| 1. Preparazione | Il computer pronto, una cartella di lavoro, le tue regole scritte | Uno script guarda che ci sia tutto |
| 2. Account e iscrizioni | Un'email dedicata e l'account sviluppatore Google Play | Si legge la pagina di Play Console |
| 3. Chiavi, API e token | Un posto sicuro per i segreti | Uno script cerca segreti finiti nel posto sbagliato |
| 4. Sviluppo | L'app che parte sul tuo telefono, firmata, con la chiave in due posti | Uno script apre l'app sul telefono e verifica la firma |
| 5. Pubblicazione e mantenimento | L'app visibile su Google Play e il modo di aggiornarla | Si apre la pagina pubblica dell'app |

## Le regole che Claude segue

- Password, PIN e chiavi li scrivi solo tu. Claude non te li chiede e non li scrive da nessuna parte.
- Account, pagamenti e accettazione di condizioni li fai tu. Claude apre la pagina e ti dice che cosa c'è da fare.
- Prima di inviare o pubblicare qualcosa, Claude ti chiede l'ok. Ogni volta.
- «Fatto» vuol dire controllato. Se non ha potuto controllare, te lo dice.
- I costi e le regole di Google cambiano: Claude li legge sulla pagina ufficiale il giorno in cui servono, e ti dice la data.

## Che cosa ti serve

- Un computer con Windows 10 o 11 (su Mac e Linux le skill funzionano, ma gli script di controllo per ora sono solo per Windows).
- Un telefono Android e un cavo per collegarlo.
- Un abbonamento a Claude che comprenda Claude Code (il piano gratuito non basta).
- I soldi per l'iscrizione a Google Play, che si paga una volta sola: la cifra di oggi te la legge Claude sulla pagina ufficiale.
- Pazienza per le attese di Google: verifiche e revisioni hanno i loro tempi.

## Come si installa

1. Scarica questo pacchetto (pulsante verde **Code**, poi **Download ZIP**) ed estrailo in una cartella.
2. Apri **PowerShell**: tasto Windows, scrivi «PowerShell», Invio.
3. Incolla questo comando, mettendo al posto di `CARTELLA` il percorso in cui hai estratto il pacchetto:

   ```powershell
   powershell -ExecutionPolicy Bypass -File "CARTELLA\installa.ps1"
   ```

   Installa Git, Claude Code e Android Studio se mancano, e copia le skill nella tua cartella personale di Claude Code. Si fa una volta sola: da quel momento ogni conversazione le trova già. Quando compaiono le condizioni d'uso dei programmi, leggile e rispondi tu.

4. Chiudi PowerShell, riaprilo e scrivi `claude`. La prima volta ti chiede di entrare nel tuo account.
5. Scrivi `/zero-to-play` e premi Invio.

Chi usa già Claude Code può installarlo come plugin:

```
/plugin marketplace add riccardoswiss-sudo/zero-to-play
/plugin install zero-to-play@zero-to-play
```

## Come si usa

- Per cominciare o riprendere: `/zero-to-play`. Claude legge il file `STATO.md` della tua cartella e ti dice dove siete e qual è il prossimo passo.
- Puoi anche scrivere semplicemente «continuiamo l'app» o «a che punto siamo?».
- Quando una conversazione diventa lunga o si cambia tappa, Claude ti propone di aprirne una nuova e ti dà la frase con cui cominciarla. Non si perde niente: regole e mappa sono scritte nei file della tua cartella.
- Un esempio di come va la prima conversazione è in [esempi/prima-conversazione.md](esempi/prima-conversazione.md).

## Che cosa non fa (per ora)

- Niente iPhone.
- Niente server, niente controlli automatici che girano da soli, niente reparti fissi con più conversazioni sempre aperte: sono previsti per la versione 2. Nella tappa 1 c'è solo una scelta guidata tra computer di casa, mini PC e server in affitto.
- Non sostituisce un avvocato per l'informativa sulla privacy, né un commercialista se l'app incassa.
- Non garantisce che Google approvi l'app: aiuta a presentarla in ordine e a capire che cosa fare se viene rifiutata.

## Che cosa c'è nel pacchetto

```
skills/
  zero-to-play/          il coordinatore: mappa, regole fisse, fonti ufficiali, modelli
  fase-1-preparazione/     skill + controllo
  fase-2-account/          skill
  fase-3-chiavi/           skill + controllo
  fase-4-sviluppo/         skill + controllo
  fase-5-pubblicazione/    skill + controllo
esempi/                    come appaiono i file di una persona a metà percorso
installa.ps1               installazione su Windows
media/                     il video illustrativo
COME_FUNZIONA.md           dove si installa, come si passa da una conversazione all'altra, che cosa si può installare
RICERCA.md                 che cosa esiste già e quali fonti sono state lette
PROVA_v1.md                come è stata provata questa versione e con che esito
```

## Licenza

MIT. Puoi usarlo, copiarlo e modificarlo.

---

Offerto da Ingrossidea — https://ingrossidea.it
