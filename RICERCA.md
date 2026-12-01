# Ricerca fatta prima di scrivere

Data: 1 dicembre 2026.

## Che cosa esiste già

Cercato su GitHub e sul web. Tutti i risultati qui sotto sono stati aperti.

| Che cos'è | Indirizzo | Che cosa copre | Lingua |
|---|---|---|---|
| Skill ufficiali di Google per Android | https://github.com/android/skills | Argomenti tecnici (interfacce, pagamenti, norme). Non copre le basi né la pubblicazione passo passo | inglese |
| Skill per la riga di comando `gplay` | https://github.com/tamtom/gplay-cli-skills | Caricamento, rilascio, testi, tester. Per chi conosce già firma e Play Console | inglese |
| claude-devtools | https://github.com/hitoshura25/claude-devtools | Sei skill Android con automazione su GitHub. Crea chiavi e password in automatico | inglese |
| android-agent-skills | https://github.com/krutikJain/android-agent-skills | Trentaquattro skill per sviluppatori, una sul rilascio | inglese |
| claude-code-templates | https://github.com/davila7/claude-code-templates | Grande catalogo; contiene una skill sul rilascio Android automatico (contenuto non letto) | inglese |
| AppCoach | https://github.com/Shimmy0530/AppCoach | L'unica pensata per non programmatori: dall'idea al codice. Si ferma prima di Google Play | inglese |
| Articolo «From Zero to Google Play» | https://dev.to/myougatheaxo/from-zero-to-google-play-in-11-minutes-a-complete-guide-for-non-programmers-4ncj | Articolo, non una skill | inglese |
| Articolo PrimeTestLab | https://primetestlab.com/it/blog/publish-vibe-coded-app-google-play | Articolo in italiano, legato a un servizio a pagamento | italiano |

Ricerche senza risultati su GitHub: «claude skill android play store», «claude code skill italiano», «claude code italiano», skill per principianti non sviluppatori. La raccolta ufficiale `anthropics/skills` non ha niente su Android o Google Play. Le raccolte «awesome» non sono state aperte.

## Che cosa manca, e che questo pacchetto prova a dare

- Il percorso intero: gli altri coprono l'ultimo pezzo (il rilascio) e danno per fatto tutto il resto.
- Il punto di partenza da zero: tutti presuppongono terminale, firma e account già pronti.
- L'italiano.
- Il controllo dopo ogni passo.
- Regole sui segreti: nessuno dice «le password le scrive solo la persona»; qualcuno le genera in automatico.

## Fonti lette

**Claude Code** (code.claude.com/docs, lette il 1 dicembre 2026): formato delle skill, plugin e marketplace, installazione, browser, file CLAUDE.md. Da lì vengono la struttura delle cartelle, i campi di intestazione delle skill e i comandi di installazione.

**Google Play e Android** (support.google.com/googleplay/android-developer, developer.android.com, developers.google.com, lette il 1 dicembre 2026): le pagine sono elencate in `skills/zero-to-play/riferimenti/fonti-ufficiali.md`. Quasi nessuna pagina dell'assistenza di Play mostra una data di aggiornamento. Per scelta le regole lette (costi, numeri, scadenze) **non sono state copiate nelle skill**: la skill manda a rileggerle ogni volta.

**Nomi dei programmi da installare** (verificati con `winget show` il 1 dicembre 2026): `Git.Git`, `Google.AndroidStudio`, `Anthropic.ClaudeCode`.

## Da dove vengono le regole

Le regole fisse e i passaggi «da non dimenticare» vengono dall'esperienza reale di una persona non programmatrice che ha costruito e pubblicato un'app con Claude Code, riscritta in forma generale. In particolare:

- un rifiuto di Google dovuto a una funzione delicata non nominata nella descrizione e a una dichiarazione rimasta vecchia: da qui la tabella della coerenza della fase 5;
- un modulo che sembrava salvato e non lo era: da qui «ricarica la pagina e ricontrolla»;
- un riassunto di un'email di Google preso per buono senza aprirla: da qui «leggi l'originale per intero»;
- una prova rimasta ferma per minuti su un telefono non autorizzato: da qui «guarda mentre gira» e il messaggio sul telefono non autorizzato nel controllo della fase 4;
- funzioni date per fatte e mai controllate: da qui «fatto solo dopo la prova».
