# R4 Live · RAN Sport Rally Team

App di bordo per la Peugeot 208 Rally4: cruscotto dal vivo, registrazione delle prove e diretta verso l'assistenza.

## Pubblicazione su GitHub Pages (una volta sola)
1. Su github.com crea un nuovo repository pubblico, per esempio `r4-live`.
2. "Add file" → "Upload files": trascina tutti i file di questa cartella (index.html, manifest.webmanifest, sw.js, logo.png, icon-192.png, icon-512.png; supabase.sql serve solo come archivio) e conferma con "Commit changes".
3. Settings → Pages → Source: "Deploy from a branch", branch `main`, cartella `/ (root)` → Save.
4. Dopo un minuto l'app è su `https://<tuo-utente>.github.io/r4-live/`.
5. Sul telefono Android aprila con Chrome → menu ⋮ → "Aggiungi a schermata Home".

## In vettura
- Supporto rigido per il telefono: il telefono non deve muoversi rispetto alla scocca.
- Scegli "Supporto telefono" (come è montato), "Avvia sensori" (consenti la posizione), poi a vettura ferma "Calibra": gli accelerometri sono subito pronti.
- Se il bollino dice "Accelerometro bloccato": in Chrome tocca il lucchetto accanto all'indirizzo → Impostazioni sito → Sensori di movimento → Consenti.
- Se il GPS segna centinaia di metri: Impostazioni Android → App → Chrome → Autorizzazioni → Posizione → attiva "Usa posizione precisa".
- Cronometro "PS": REC alla partenza, STOP all'arrivo (o stop automatico se hai salvato il traguardo).
- Cronometro "Giri": passa sulla linea, "Imposta traguardo qui", poi REC: ogni passaggio conta un giro.
- A fine prova "Scarica CSV" e caricalo nell'Engineer Book, modulo Dati PS.

## Prove con coordinate (partenza, giro e arrivo automatici)
- "Prove speciali · coordinate" → "+ Aggiungi prova": nome, Inizio prova, Linea del giro (facoltativa), Fine prova, Giri previsti.
- Coordinate in gradi decimali (44.123456, 10.987654), in gradi-minuti-secondi o link lungo di Google Maps; in ricognizione puoi premere "Qui" sul punto.
- Con "Partenza e arrivo automatici" attivo la registrazione parte da sola: da fermo (vettura ferma entro 50 m dall'inizio, parte allo scatto) oppure lanciata (passaggio in movimento entro 25 m dalla linea di partenza). Anche premendo REC vicino al via si collega alla prova.
- Ogni passaggio entro 30 m dalla linea del giro è un giro; entro 35 m dal fine prova si ferma. Il passaggio si calcola fra due posizioni GPS consecutive, quindi funziona anche ad alta velocità.
- Durante la prova il bollino mostra la distanza dalla linea del giro e dal fine prova. Nel CSV la riga "# events" racconta cosa è successo (partenza, giri, arrivo).
- Con i giri previsti, il fine prova vale solo dopo quel numero di passaggi sulla linea del giro; se giro e fine sono lo stesso punto si ferma all'ultimo giro.
- Usa gli stessi nomi delle PS dell'Engineer Book: il CSV si collega da solo alla PS giusta.

## Riferimento e delta in tempo reale
- Riquadro "Delta sul riferimento": scegli una sessione salvata come riferimento, oppure lascia attivo "Miglior passaggio della prova in automatico".
- Durante la prova vedi il delta tempo (verde = più veloce), la velocità del riferimento nello stesso punto, il grafico della velocità sovrapposto al riferimento e, curva per curva, la velocità minima contro quella del riferimento.
- Il confronto avviene per posizione GPS, quindi funziona anche se la distanza misurata non è identica.

## Diretta verso l'assistenza
- In vettura: "Diretta verso l'assistenza" → codice squadra → "Attiva diretta".
- In assistenza: stessa app, modalità "Assistenza", stesso codice → "Collega".
- I dati passano dal server MQTT pubblico broker.hivemq.com: chi conosce il codice può vederli. Usa un codice lungo.

## Cloud condiviso (telefono, PC e assistenza vedono le stesse cose)
- Le prove con coordinate e le sessioni registrate finiscono in un archivio Supabase (progetto `r4-live`), già configurato nell'app.
- Su OGNI dispositivo apri "Squadra, cloud e diretta" e scrivi lo stesso codice squadra (almeno 8 caratteri, es. `RANSPORT-208-26`). È la chiave dell'archivio: chi non lo conosce non vede niente.
- Il bollino "Cloud ✓ hh:mm" indica l'ultima sincronizzazione (ogni 15 secondi, all'apertura dell'app e con "Sincronizza ora").
- Senza copertura il telefono registra lo stesso: invia tutto appena torna la rete.
- Sessioni: "su questo telefono" = solo locale, "☁ sincronizzata" = anche nel cloud, "☁ solo nel cloud" = registrata da un altro dispositivo (la scarichi con "Scarica CSV" o la usi come riferimento).
- Il piano gratuito di Supabase si mette in pausa dopo 7 giorni senza uso: il file `.github/workflows/keepalive.yml` lo tiene sveglio da solo (vedi sotto).

## Tenere sveglio il cloud (una volta sola)
Carica nel repository anche la cartella `.github/workflows/` con `keepalive.yml`. Se il caricamento dal browser non accetta la cartella: "Add file" → "Create new file", come nome scrivi `.github/workflows/keepalive.yml` e incolla il contenuto del file. Poi in "Actions" verifica che "Supabase keepalive" sia attivo. Gira da solo ogni 3 giorni.
