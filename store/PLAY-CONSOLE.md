# Google Play Console: gjithçka që duhet plotësuar

Tekstet në anglisht janë gati për copy-paste. Përgjigjet e pyetësorëve janë për këtë aplikacion **me Unity Ads** (banner, interstitial, rewarded), pa llogari dhe pa blerje.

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
• Free, no account needed – plays offline too
• Optional rewarded ads: get an extra life or extra time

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
| **Privacy policy URL** | `https://fmulaki.github.io/der-die-das/privacy-policy.html` (versioni me Unity Ads del online pasi branch-i bashkohet në `main`) |
| **Ads** | **Yes, my app contains ads** (në store shfaqet "Contains ads") |
| **App access** | All functionality is available without special access |
| **Content rating** | Plotëso pyetësorin IARC: Category = *Reference, News, or Educational* → çdo pyetje = **No** (pa dhunë, seks, gjuhë fyese, drogë, lojë fati, pa ndërveprim mes përdoruesve, pa ndarje vendndodhjeje, pa blerje digjitale). Rezultati pritet: PEGI 3 / Everyone |
| **Target audience** | 13–15, 16–17, 18+. **Mos zgjidh nën 13**: Unity Ads nuk është i certifikuar për "Families" dhe aplikacioni do të refuzohej |
| **Advertising ID** | **Yes**, përdor Advertising ID → qëllimi: **Advertising or marketing** dhe **Analytics** (e përdor Unity Ads SDK) |
| **Data safety** | Shiko seksionin 3 |
| **Government apps** | No |
| **Financial features** | My app doesn't provide any financial features |
| **Health** | No health features |
| **News app** | No |

---

## 3. Data safety (formulari) – me Unity Ads

Përgjigjet bazohen në deklaratën zyrtare të Unity për Google Play Data safety:
https://docs.unity.com (kërko "Google Play Data safety" te dokumentacioni i Unity Ads). Kontrolloje para dërgimit, sepse Unity mund ta përditësojë.

**Data collection and security**
1. *Does your app collect or share any of the required user data types?* → **Yes**
2. *Is all of the user data collected by your app encrypted in transit?* → **Yes**
3. *Which account creation methods does your app support?* → **My app does not allow users to create an account**
4. *Do you provide a way for users to request that their data is deleted?* → **No** (DeutscheMania nuk ruan të dhëna; fshirja te Unity bëhet sipas politikës së Unity, dhe përdoruesi mund ta rivendosë Advertising ID në Android)

**Data types** (të gjitha: *Collected* = Yes, *Shared* = Yes, *Processed ephemerally* = No, *Required* = **Yes**, sepse reklamat janë pjesë e aplikacionit)

| Kategoria | Lloji | Qëllimi |
|---|---|---|
| Location | **Approximate location** (nga IP) | Advertising or marketing, Analytics, Fraud prevention |
| App activity | **App interactions** (klikime/shikime reklamash) | Advertising or marketing, Analytics |
| App info and performance | **Crash logs**, **Diagnostics** | Analytics, App functionality |
| Device or other IDs | **Device or other IDs** (Advertising ID) | Advertising or marketing, Analytics, Fraud prevention |

---

## 4. Release (Testing → Production)

1. **App signing:** lëre "Play App Signing" të aktivizuar (rekomandohet). Ti ngarkon AAB-në e nënshkruar me *upload key*, Google e nënshkruan versionin final.
2. Ngarko `app-release.aab` (nga GitHub Actions → artifact `DerDieDas-playstore-aab`, ose nga `build/app/outputs/bundle/release/`).
3. **Deobfuscation file:** ngarko `mapping.txt` (në të njëjtin artifact). Hiq paralajmërimin në Console dhe të jep raporte të lexueshme gabimesh.
4. **Para Production:** ndërto me reklama reale (shiko seksionin 6). Për Closed testing mund të lësh test mode.
5. **Release name:** `1.0.0 (1)` · **Release notes (en-US):**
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

---

## 6. Unity Ads: test mode → production

- **Gjatë zhvillimit dhe testimit** (si tani): `kAdsTestMode` = `true` (`lib/config.dart`). Unity shfaq vetëm reklama prove, pa të ardhura dhe pa rrezik për llogarinë. Te Settings → Version shfaqet "Ads: test mode".
- **Për Production** (zgjidh një nga këto):
  1. **GitHub (rekomanduar):** Actions → Build Android → **Run workflow** → aktivizo **"Production ads"** → Run. AAB-ja e këtij ekzekutimi ka reklama reale.
  2. **Lokalisht:** `flutter build appbundle --release --dart-define=ADS_TEST_MODE=false`
- **Kontrolli:** instalo APK-në e atij build-i. Te Settings → Version **nuk** duhet të shfaqet më "Ads: test mode".
- **Unity Dashboard** (cloud.unity.com → Monetization):
  - Projekti → *Settings*: zgjidh që loja **nuk është e drejtuar për fëmijë nën 13 vjeç** (COPPA).
  - *Test mode*: kontrollo që "Override client test mode" të jetë **joaktiv** për Android, që të mos detyrohet test mode.
  - Shto URL-në e Play Store te projekti, pasi aplikacioni të publikohet.
- **Mos kliko kurrë vetë reklamat reale** dhe mos u kërko të tjerëve t'i klikojnë: Unity e mbyll llogarinë për klikime të pavlefshme. Për prova në telefonin tënd përdor test mode ose shtoje si *Test device* në Unity Dashboard.
