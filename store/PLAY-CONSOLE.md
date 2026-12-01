# Google Play Console: gjithçka që duhet plotësuar

Tekstet në anglisht janë gati për copy-paste. Përgjigjet e pyetësorëve janë për këtë aplikacion, ashtu siç është (pa reklama, pa internet, pa llogari).

---

## 1. Store listing (Main store listing)

**App name** (max 30 shkronja, 29 këtu):
```
Der Die Das – German Articles
```

**Short description** (max 80 shkronja):
```
Master der, die, das by playing. A fast, fun German article game.
```

**Full description** (max 4000 shkronja):
```
Always mixing up der, die and das? Der Die Das by DeutscheMania turns German articles into a fast, addictive game.

Swipe the card left for der, up for die and right for das, or just tap the buttons. The more you get right, the faster the next word comes!

• 3 game modes: Classic, 3 Lives and 60 Seconds
• 1000 everyday nouns for levels A1–B1
• English meaning for every word (can be turned off)
• Practice the words you get wrong until you know them
• Combos (x2, x3), best scores and daily streaks
• Detailed statistics and accuracy
• Three speeds: Easy, Normal, Hard
• Light and dark theme
• No ads, no account, works completely offline

Perfect for beginners, Goethe/telc exam preparation, or anyone who wants to finally get German articles right.

Made by DeutscheMania. Find more German lessons on YouTube (@Deutsche-mania), Instagram and TikTok (@deutschemania).
```

**Grafikat** (në dosjen `store/`):

| Fusha | Skedari |
|---|---|
| App icon 512×512 | `store/icon-512.png` |
| Feature graphic 1024×500 | `store/feature-graphic-1024x500.png` |
| Phone screenshots (2–8) | `store/screenshots/1-home.png` … `6-settings-dark.png` (1080×1920) |

**Category:** Education · **Tags:** Language learning, Education
**Contact email:** deutschemania@gmail.com · **Website:** (opsionale) kanali YouTube

---

## 2. App content (Policy → App content)

| Pyetja | Përgjigja |
|---|---|
| **Privacy policy URL** | Linku publik i `docs/privacy-policy.html` (shiko README, hapi "Politika e privatësisë online") |
| **Ads** | No, my app does not contain ads |
| **App access** | All functionality is available without special access |
| **Content rating** | Plotëso pyetësorin IARC: Category = *Reference, News, or Educational* → çdo pyetje = **No** (pa dhunë, seks, gjuhë fyese, drogë, lojë fati, pa ndërveprim mes përdoruesve, pa ndarje vendndodhjeje, pa blerje digjitale). Rezultati pritet: PEGI 3 / Everyone |
| **Target audience** | 13–15, 16–17, 18+ (mos zgjidh nën 13, përndryshe të duhet të ndjekësh "Families policy") |
| **Data safety** | Shiko seksionin 3 |
| **Government apps** | No |
| **Financial features** | My app doesn't provide any financial features |
| **Health** | No health features |
| **News app** | No |

---

## 3. Data safety (formulari)

1. *Does your app collect or share any of the required user data types?* → **No**
2. *Is all of the user data collected by your app encrypted in transit?* → (nuk shfaqet kur përgjigjja 1 është No)
3. *Do you provide a way for users to request that their data is deleted?* → (nuk shfaqet)

Arsyeja: aplikacioni nuk ka leje interneti, nuk ka SDK analitike/reklamash dhe çdo e dhënë ruhet vetëm në telefon. Sipas Google, të dhënat që nuk largohen nga pajisja **nuk llogariten "collected"**.

---

## 4. Release (Testing → Production)

1. **App signing:** lëre "Play App Signing" të aktivizuar (rekomandohet). Ti ngarkon AAB-në e nënshkruar me *upload key*, Google e nënshkruan versionin final.
2. Ngarko `app-release.aab` (nga GitHub Actions → artifact `DerDieDas-playstore-aab`, ose nga `build/app/outputs/bundle/release/`).
3. **Deobfuscation file:** ngarko `mapping.txt` (në të njëjtin artifact). Hiq paralajmërimin në Console dhe të jep raporte të lexueshme gabimesh.
4. **Release name:** `1.0.0 (1)` · **Release notes (en-US):**
```
<en-US>
First release of Der Die Das by DeutscheMania – learn German articles by playing!
</en-US>
```

> ⚠️ **Llogaritë personale të reja** (krijuar pas nëntorit 2023) duhet të bëjnë **testim të mbyllur (Closed testing) me të paktën 12 testues për 14 ditë rresht** para se të kërkojnë qasje në Production. Fillo me *Testing → Closed testing*, shto email-et e testuesve dhe ndaje linkun me ta. Llogaritë e organizatave (me D-U-N-S) nuk e kanë këtë kusht.

---

## 5. Para çdo përditësimi

1. Rrit versionin te `pubspec.yaml`: `version: 1.0.1+2` (numri pas `+` duhet të rritet **çdo herë**).
2. Bëj push në GitHub, shkarko AAB-në e re nga Actions dhe ngarkoje te një release i ri.
