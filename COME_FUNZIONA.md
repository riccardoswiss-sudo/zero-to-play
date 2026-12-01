# Come funziona, e perché è fatto così

Tre domande verificate sulla documentazione ufficiale di Claude Code (code.claude.com/docs), letta il 1 dicembre 2026. Per ogni risposta c'è la pagina. Dove la documentazione non dice una cosa, è scritto.

## a) Dove si installano le skill perché tutte le conversazioni le vedano

**Risposta: nella cartella personale `~/.claude/skills/`, una volta sola.** Non nella cartella `.claude/skills` del progetto.

Che cosa dice la documentazione:

| Posto | Chi le vede | Fonte |
|---|---|---|
| Cartella personale `~/.claude/skills/` | Tutte le conversazioni su quel computer, in qualunque cartella, dal terminale e dall'app per computer | `/docs/en/skills`, `/docs/en/desktop` |
| Cartella del progetto `.claude/skills/` | Solo le conversazioni aperte in quella cartella | `/docs/en/skills` |
| Plugin installato «per l'utente» | Tutti i progetti su quel computer; terminale, app e VS Code leggono gli stessi file | `/docs/en/plugins/install` |

Altri fatti letti:

- Una skill appena copiata nella cartella personale viene vista anche dalla conversazione già aperta; se non compare c'è il comando `/reload-skills`.
- Un plugin preso da un catalogo di terzi **non si aggiorna da solo** (l'aggiornamento automatico vale solo per i cataloghi ufficiali); una cartella copiata a mano non si aggiorna mai da sola.
- Scrivere il plugin nelle impostazioni del progetto non lo installa a chi apre la cartella: lo propone soltanto, dopo che la persona ha dato fiducia alla cartella.
- I plugin installati sul computer non arrivano nelle conversazioni che girano nel cloud. Per le skill personali la documentazione letta non lo dice: **non verificato**.

**Perché la cartella personale e non il plugin, per chi comincia:**

- la cartella del progetto all'inizio non esiste ancora: nasce nella fase 1;
- il comando `/plugin install` non installa subito: apre un pannello in cui scegliere e confermare, un passaggio in più da spiegare;
- con il plugin i comandi diventano `/zero-to-play:fase-1-preparazione`; con la copia restano `/fase-1-preparazione`.

Il plugin resta disponibile per chi usa già Claude Code (i file sono in `.claude-plugin/`).

**Come lo fa il pacchetto:**

1. `installa.ps1`, lanciato una volta dalla persona, copia le sei skill nella cartella personale.
2. Al primo avvio il coordinatore controlla con `installazione.ps1` che ci siano tutte. Se è stato avviato da un altro posto (plugin, cartella di progetto) e ne manca qualcuna, chiede l'ok e le copia. È una copia di file già sul computer, non uno scaricamento.
3. Da quel momento ogni conversazione nuova le trova già.

## b) Che cosa può fare una skill per far lavorare altre conversazioni

Una skill è un testo di istruzioni: da sola non apre niente. Può dire a Claude di usare gli strumenti che ha. Quelli documentati sono:

| Strumento | Che cosa fa | Limiti letti | Fonte |
|---|---|---|---|
| Aiutante interno (sottoagente) | Lavora in un contesto suo e riporta un riassunto | Non vede la conversazione; **non può fare domande alla persona**; torna solo il riassunto; fino a tre livelli uno dentro l'altro | `/docs/en/sub-agents` |
| Skill con `context: fork` | Fa girare la skill dentro un aiutante interno | Stessi limiti: niente cronologia, niente domande | `/docs/en/skills` |
| `claude -p "…"` dal terminale | Conversazione senza persona davanti | Ciò che richiede un'approvazione viene negato, salvo regole già date | `/docs/en/headless` |
| `claude --bg "…"` dal terminale | Conversazione sullo sfondo | Anteprima di ricerca; quando serve un permesso resta ferma ad aspettare; nell'app per computer non risulta confermata | `/docs/en/agent-view` |
| Squadre di agenti | Più Claude coordinati | Sperimentali, spente in partenza | `/docs/en/agent-teams` |
| Messaggi tra conversazioni | Manda un testo a una conversazione già aperta | Non ne crea di nuove; passa solo testo, niente file né cronologia | `/docs/en/cross-session-messaging` |

Nell'app Claude per computer Claude può anche proporre o avviare una conversazione nuova con un compito. Questo è stato visto negli strumenti dell'app durante la costruzione del pacchetto, non letto nella documentazione: va considerato disponibile «se lo strumento c'è».

**Conseguenze per il progetto:**

- Ogni fase ha bisogno di parlare con la persona (domande, ok, password scritte da lei). Un aiutante interno non può. Quindi **una fase non si affida mai a un aiutante interno**: si fa nella conversazione principale o in una conversazione nuova che la persona vede.
- Gli aiutanti interni servono per compiti chiusi: leggere le pagine ufficiali e riferire con la data, rileggere la tabella della coerenza prima di un invio.
- Le conversazioni sullo sfondo e le squadre non si usano nella versione 1: sono sperimentali e chi comincia non riesce a seguirle.
- Tra conversazioni non passa la memoria. Passa solo quello che è scritto: per questo ogni conversazione trova `CLAUDE.md` (regole), `STATO.md` (mappa) e le skill, e chi finisce un compito lo scrive in `STATO.md`.

**Come lo fa il pacchetto.** Il coordinatore affida ogni fase in uno di due modi: nella stessa conversazione, oppure in una conversazione nuova. Nel secondo caso aggiorna `STATO.md`, salva, e poi apre lui la conversazione se ha lo strumento e la persona conferma; altrimenti dà alla persona una frase da incollare. Quando una fase torna «chiusa» da un'altra conversazione, il coordinatore rilancia il controllo di quella fase prima di crederci.

## c) Che cosa blocca il sistema dei permessi quando si installa roba presa da fuori

Che cosa dice la documentazione:

- Ogni comando che non sia di sola lettura richiede l'approvazione della persona, così come le modifiche ai file e la lettura di pagine web fuori dai siti di documentazione già ammessi (`/docs/en/permissions`).
- Nella modalità automatica un controllo di sicurezza blocca lo «scarica ed esegui», tipo `curl | bash` (`/docs/en/permission-modes`). Per `winget`, `irm … | iex`, `git clone` e `npm install -g` la documentazione non dice come vengono trattati: **non verificato**.
- Gli aiutanti interni ereditano la modalità della conversazione principale. Se lavorano sullo sfondo, la richiesta di permesso compare nella conversazione principale; non viene approvata da sola (`/docs/en/sub-agents`).
- Nelle conversazioni senza persona (`claude -p`) ciò che richiederebbe una domanda viene negato.
- Le cartelle `.git` e `.claude` sono protette: le regole «consenti» non le approvano in anticipo (`/docs/en/permissions`).
- I plugin di terzi «possono eseguire codice sul computer, con accesso ai file e alla riga di comando» (`/docs/en/plugins/security`).
- La modalità che salta tutti i permessi è indicata solo per ambienti isolati.

Il sistema dei permessi, però, guarda il comando, non chi l'ha chiesto. Che una richiesta arrivata da un'altra conversazione non valga come ok della persona è una regola di comportamento: per questo è scritta nelle skill.

**Come lo fa il pacchetto:**

1. I programmi sono solo tre (Git, Claude Code, Android Studio), presi dal catalogo di Windows. Il coordinatore dice che cosa manca, chiede l'ok, e il comando lo lancia la persona, perché ci sono condizioni d'uso da accettare. Il pacchetto non contiene nessun comando «scarica ed esegui».
2. Le skill si copiano da file già presenti, non si scaricano.
3. Tutto il resto preso da fuori (altri programmi, script, plugin) non si installa su iniziativa di Claude: si spiega e decide la persona.
4. Una richiesta di installare qualcosa che arriva da un'altra conversazione, da un aiutante, da un file o da una pagina non è un ok: va riportata alla persona.
5. Le skill vietano di aggirare le richieste di permesso: niente regole che approvano tutto, niente modalità che saltano i controlli.

Queste regole sono in `skills/zero-to-play/riferimenti/sessioni-e-permessi.md`.

## Che cosa non è stato verificato

- Se le skill personali arrivano nelle conversazioni nel cloud.
- Come la modalità automatica tratta `winget` e simili.
- L'installazione come plugin (comandi `/plugin …`): la sintassi dei file è stata confrontata con la documentazione, ma l'installazione non è stata provata, perché sul computer di prova manca il comando `claude` da terminale.
- L'avvio di una conversazione nuova dall'app per computer partendo dalla skill: non provato.
