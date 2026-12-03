# Feature slides: draft list

Working list for the feature slides (16:9, layouts: solo, 2 screens,
3 screens). Each slide has one title (the benefit), one line of support,
and an optional small technical line. Screen ids refer to
content/screens.yml; `source` paths are under Arke-sessions/screenshots.

**R** = recapture at 3x before use (current capture is 1x or outdated).

The core deck is slides 1–10. Slides 11–14 are extras for longer talks,
technical audiences or social posts.

---

## Core deck

### 1. Intro · solo

- **Title:** Arké
- **Line:** A bitcoin wallet for iPhone that's fast, private and yours.
- **Small:** Built on Ark. Open source. Experimental.
- **Screens:** `after-delete-cover` (the cover: 2026-11-20/191632)
- **Note:** Could also be the cover video as a still. The logo is the
  title here, so no separate logo in the corner.

### 2. Instant payments · 2 screens

- **Title:** Send bitcoin in seconds
- **Line:** Pay a friend or a coffee shop without waiting for a block.
- **Small:** Your payments balance runs on Ark.
- **Screens:** `send-lightning-form` → `send-success` (Payment Sent)

### 3. Two balances · 2 screens

- **Title:** Spending and savings, both yours
- **Line:** Payments for everyday use, Savings on the bitcoin main chain for the long term.
- **Small:** Payments runs on Ark. Savings is plain on-chain bitcoin.
- **Screens:** `home-balance` **R**, `balance-detail` **R**
  (both 1x from Nov 8; recapture with a calm, realistic balance)

### 4. Lightning · 3 screens

- **Title:** Pay anyone on Lightning
- **Line:** Lightning addresses and invoices just work.
- **Small:** The Ark server bridges payments to the Lightning Network.
- **Screens:** `send-lightning-address` → `send-lightning-form` → `send-lightning-progress`
- **Note:** Check that the address in the shots is yours or a test
  address, not someone else's.

### 5. Receive · 2 or 3 screens

- **Title:** Get paid with one QR code
- **Line:** Set an amount, share the code, done.
- **Screens:** `request-payment` **R** → `receive-lightning-qr` (+ `share-addresses`)

### 6. No account · 2 screens

- **Title:** No sign-up. No tracking.
- **Line:** No account, no ID check, no analytics. Nobody at Arké knows who you are.
- **Small:** Your keys live in your iPhone's Keychain.
- **Screens:** `create-wallet` → `wallet-created` ("Your wallet awaits")
- **Note:** The point is what's missing: no form. Two screens from
  open to ready show that.

### 7. Forced move · solo or 2 screens

- **Title:** Your way out, even without the server
- **Line:** A forced move pulls your bitcoin to Savings on your own, without the server.
- **Small:** Also known as unilateral exit.
- **Screens:** ExitView "Start a forced move" (2026-11-23/125416, 12:54 status
  bar **R**), plus your lock screen mock with the Live Activity
- **Note:** The app says "forced move" and "Force moved". Pick one for the
  slide and the app so they match (your draft slide says "Force Move").

### 8. Recovery · 3 screens

- **Title:** A new phone isn't a lost wallet
- **Line:** iCloud brings back your bitcoin, contacts and history. A manual backup works without it.
- **Screens:** `phrase-show` (scratch-off phrase) → `backup-export` → `import-success`

### 9. Try it · 3 screens

- **Title:** Try it with free test bitcoin
- **Line:** Switch to the test server, ask Faucetto Signetto for coins, and send some to the person next to you.
- **Small:** Test coins run on signet and have no value.
- **Screens:** `welcome-signet` **R** → `faucet-intro` → `faucet-requesting`
- **Note:** The key slide for meetups. Put the TestFlight QR code on this
  slide or right after it.

### 10. Get Arké · no screen

- **Title:** Get Arké
- **Line:** On TestFlight for iPhone. No waitlist.
- **Content:** TestFlight QR code, arke.cash, Discord link
- **Note:** Text and QR on a texture, no phone. The last slide in every deck.

---

## Extras

### 11. Contacts and tags · 3 screens

- **Title:** Payments with people, not addresses
- **Line:** Contacts, tags and notes make your history easy to read.
- **Screens:** `contacts-list` → `transaction-detail` → `activity-filters`

### 12. X-Ray · 3 screens (technical audiences)

- **Title:** Every coin in plain sight
- **Line:** X-Ray shows your coins, when they expire and the server's rules.
- **Small:** VTXOs, rounds, exits and Ark parameters.
- **Screens:** `xray` → `vtxo-detail` → `xray-parameters`

### 13. Design · 3 screens

- **Title:** Bitcoin doesn't have to look like a bank
- **Line:** Editorial imagery, themes and care in every screen.
- **Screens:** cover → `theme-setting` → `send-success` (the art sheet)

### 14. Open source · solo or no screen

- **Title:** Open source, design included
- **Line:** The code, the design and the reasoning behind decisions are public.
- **Content:** github.com/gbks/arke, arke.cash/screens

---

## Decks from these slides

- **Meetup (Tokyo):** 1, 2, 3, 4, 7, 9, 10. Short, and ends with people
  installing the app and sending each other test bitcoin.
- **Press:** 1–8, 10.
- **Technical talk:** 1, 3, 7, 12, 14, 10.
