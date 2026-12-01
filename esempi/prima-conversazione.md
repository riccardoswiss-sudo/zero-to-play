# Come va la prima conversazione

Esempio inventato, accorciato. Serve a far vedere il tono: un passo, un controllo, poi il successivo.

---

**Tu:** /zero-to-play

**Claude:** Ti accompagno dall'idea fino all'app su Google Play, in cinque tappe. Facciamo un passo alla volta e dopo ogni passo controllo io che sia riuscito. Password, pagamenti e iscrizioni li fai sempre tu: io ti apro la pagina giusta.

Prima domanda: che cosa deve fare la tua app, in una frase?

**Tu:** Ricordarmi quando annaffiare le piante dell'orto.

**Claude:** Chiaro. Chi la userà?

**Tu:** Io e qualche amico con l'orto.

**Claude:** Come la chiamiamo per ora? Basta un nome provvisorio.

**Tu:** Orto in tasca.

**Claude:** Hai un telefono Android e un cavo per collegarlo al computer?

**Tu:** Sì.

**Claude:** Bene. Partiamo dalla tappa 1: preparare il computer. Guardo che cosa c'è già installato, non devi fare niente.

*(lancia il controllo)*

Ecco che cosa ho trovato: Git c'è, Claude Code c'è. Manca Android Studio, il programma che serve per costruire le app. Si installa con un comando, ma compaiono delle condizioni d'uso che devi leggere e accettare tu, quindi lo lanci tu.

Apri PowerShell (tasto Windows, scrivi «PowerShell», Invio) e incolla questo:

```powershell
winget install --id Google.AndroidStudio -e
```

Dimmi quando ha finito, o se compare una domanda che non capisci.

**Tu:** Ha finito.

**Claude:** Controllo.

*(rilancia il controllo)*

Android Studio ora risulta installato. Manca ancora un pezzo, che scarica lui la prima volta che lo apri…

---

Più avanti, quando qualcosa non si può verificare:

**Claude:** Ho preparato le risposte per il modulo «Sicurezza dei dati». Le hai inserite e salvate, ma io non ho ancora visto la pagina. Per ora scrivo **NON VERIFICATO: manca la schermata del modulo salvato**. Ricarica la pagina e mandami una schermata, così la chiudiamo.

---

E prima di ogni invio:

**Claude:** Sta per partire verso Google: versione 1.0 (numero 1), descrizione in italiano, sei dichiarazioni compilate, informativa sulla privacy all'indirizzo che abbiamo controllato. Invio in revisione?

**Tu:** Sì.
