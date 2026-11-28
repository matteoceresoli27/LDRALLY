# R4 Live · RAN Sport Rally Team

App di bordo per la Peugeot 208 Rally4: cruscotto dal vivo, registrazione delle prove e diretta verso l'assistenza.

## Pubblicazione su GitHub Pages (una volta sola)
1. Su github.com crea un nuovo repository pubblico, per esempio `r4-live`.
2. "Add file" → "Upload files": trascina tutti i file di questa cartella (index.html, manifest.webmanifest, sw.js, logo.png, icon-192.png, icon-512.png) e conferma con "Commit changes".
3. Settings → Pages → Source: "Deploy from a branch", branch `main`, cartella `/ (root)` → Save.
4. Dopo un minuto l'app è su `https://<tuo-utente>.github.io/r4-live/`.
5. Sul telefono Android aprila con Chrome → menu ⋮ → "Aggiungi a schermata Home".

## In vettura
- Supporto rigido per il telefono: il telefono non deve muoversi rispetto alla scocca.
- "Avvia sensori" (consenti la posizione), poi a vettura ferma "Calibra". Gli assi si allineano da soli nelle prime frenate e curve.
- Cronometro "PS": REC alla partenza, STOP all'arrivo (o stop automatico se hai salvato il traguardo).
- Cronometro "Giri": passa sulla linea, "Imposta traguardo qui", poi REC: ogni passaggio conta un giro.
- A fine prova "Scarica CSV" e caricalo nell'Engineer Book, modulo Dati PS.

## Prove con coordinate (partenza, giro e arrivo automatici)
- "Prove speciali · coordinate" → "+ Aggiungi prova": nome, Inizio prova, Linea del giro (facoltativa), Fine prova, Giri previsti.
- Coordinate in gradi decimali (44.123456, 10.987654), in gradi-minuti-secondi o link lungo di Google Maps; in ricognizione puoi premere "Qui" sul punto.
- Con "Partenza e arrivo automatici" attivo: la vettura ferma entro 50 m dall'inizio prova si arma ("Al via"); la registrazione parte nell'istante dello scatto, ogni passaggio sulla linea del giro è un giro, al fine prova si ferma da sola.
- Con i giri previsti, il fine prova vale solo dopo quel numero di passaggi sulla linea del giro; se giro e fine sono lo stesso punto si ferma all'ultimo giro.
- Usa gli stessi nomi delle PS dell'Engineer Book: il CSV si collega da solo alla PS giusta.

## Diretta verso l'assistenza
- In vettura: "Diretta verso l'assistenza" → codice squadra → "Attiva diretta".
- In assistenza: stessa app, modalità "Assistenza", stesso codice → "Collega".
- I dati passano dal server MQTT pubblico broker.hivemq.com: chi conosce il codice può vederli. Usa un codice lungo.
