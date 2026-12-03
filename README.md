# Der Die Das – aplikacioni Android i DeutscheMania

Lojë për të mësuar artikujt gjermanë (der, die, das). Aplikacioni është në anglisht, për përdorues nga gjithë bota. E ndërtuar me Flutter.

## Çfarë ka aplikacioni

- **3 mënyra loje:** Klasik (një gabim = fund), 3 jetë, 60 sekonda
- **Ushtro gabimet:** fjalët që gabon ruhen, dhe luan vetëm me to derisa t'i mësosh
- **1000 emra** A1–B1, me kuptimin në anglisht (në `assets/words.json`)
- Rrëshqitje me gisht ose butona, numërim 3-2-1, pauzë (edhe automatike kur del nga aplikacioni)
- Kombo: 10 rresht = pikë x2, 20 rresht = x3
- Rekorde për çdo mënyrë, seri ditore, statistika dhe saktësi
- Ekrani i rezultatit me fjalët e gabuara dhe butonin "Ndaj rezultatin"
- Cilësimet: tingujt, dridhjet, kuptimi në anglisht (mund të fiket), shpejtësia (Easy/Normal/Hard), pamja e çelët/e errët
- Linqe për YouTube, Instagram, TikTok, email dhe vlerësim në Play Store
- Ekrani "Si luhet" në hapjen e parë, politika e privatësisë brenda aplikacionit
- Ikona dhe splash screen
- **Reklama me Unity Ads:** banner poshtë (jo gjatë lojës), interstitial pas çdo 3 lojërash (vetëm kur del nga ekrani i rezultatit), rewarded opsionale (+1 jetë / vazhdo / +15 s)
- Miratimi GDPR për përdoruesit në Europë (Settings → Privacy choices)
- Pa llogari; loja punon edhe pa internet (pa reklama)

## 1. Mjetet (të instaluara tashmë në këtë PC)

- Flutter: `C:/dev/flutter` · Android SDK: `C:/dev/android-sdk` · Java 17 (Microsoft OpenJDK)
- Projekti ka tani dosjen e plotë `android/`. **Nuk duhet** më `flutter create`.

> ⚠️ **Smart App Control** i Windows bllokon kompajlerin e Flutter-it (`gen_snapshot.exe`) në këtë PC, prandaj
> `flutter build` lokalisht dështon. Ndërtimi bëhet në **GitHub Actions** (hapi 3). Nëse do ta ndërtosh në PC, duhet
> ta fikësh Smart App Control (Windows Security → App & browser control). Kujdes: pasi fiket, nuk mund të ndizet
> më pa riinstaluar Windows-in.

## 2. Çelësi i nënshkrimit (një herë, shumë e rëndësishme!)

```
powershell -ExecutionPolicy Bypass -File scripts\create-upload-key.ps1
```

Skripti krijon `%USERPROFILE%\keys\deutschemania-upload.jks`, `android\key.properties` dhe një skedar Base64 për GitHub.
**Ruaje çelësin dhe fjalëkalimin në dy vende të sigurta.** Mos i ngarko në GitHub (janë te `.gitignore`).

## 3. Ndërto AAB-në për Play Store (GitHub Actions)

1. Te repo në GitHub: **Settings → Secrets and variables → Actions → New repository secret**:
   - `UPLOAD_KEYSTORE_BASE64`: përmbajtja e `deutschemania-upload.jks.base64.txt`
   - `UPLOAD_KEYSTORE_PASSWORD`: fjalëkalimi
   - `UPLOAD_KEY_ALIAS`: `upload`
2. Bëj push. Te **Actions → Build Android** shkarko:
   - `DerDieDas-playstore-aab`: `app-release.aab` + `mapping.txt` (për Play Console)
   - `DerDieDas-apk`: APK për provë në telefon
   - `debug-symbols`: ruaji për raportet e gabimeve

Pa sekretet, workflow-i ndërton vetëm një APK prove me çelës debug, të cilën **Play Store e refuzon**.

Në një PC pa Smart App Control: `flutter build appbundle --release` → `build/app/outputs/bundle/release/app-release.aab`

## 4. Politika e privatësisë online

Play kërkon një URL publike. Faqja është gati te `docs/privacy-policy.html`.
GitHub → **Settings → Pages → Deploy from a branch → `main` / `/docs`**. URL-ja do të jetë
`https://<emri-yt>.github.io/<emri-i-repos>/privacy-policy.html`

## 5. Publikimi në Google Play

Gjithçka që duhet plotësuar në Play Console (tekste, Data safety, Content rating, grafikat, testimi i mbyllur)
është te **`store/PLAY-CONSOLE.md`**. Grafikat dhe screenshot-et janë te `store/`.

## Si të shtosh ose ndryshosh fjalë

Hap `assets/words.json`. Çdo fjalë duket kështu:

```json
{"w": "Tisch", "a": "der", "t": "table"}
```

`w` = fjala, `a` = artikulli (der/die/das), `t` = kuptimi në anglisht. Pas ndryshimit, kontrollo me `flutter test`.

## Reklamat: test mode dhe production

Gjatë zhvillimit reklamat janë në **test mode** (`kAdsTestMode` te `lib/config.dart`). Për versionin final në Play Store ndërto me reklama reale: Actions → Build Android → Run workflow → **Production ads** = on, ose `flutter build appbundle --release --dart-define=ADS_TEST_MODE=false`. Detajet janë te `store/PLAY-CONSOLE.md`, seksioni 6.

## Para çdo përditësimi

Rrit versionin te `pubspec.yaml` (p.sh. `version: 1.0.1+2`). Versioni në aplikacion përditësohet vetë.

## Struktura e kodit

```
lib/
  main.dart                 nisja e aplikacionit
  config.dart               linqet
  theme.dart                ngjyrat dhe stili
  models/word.dart          fjala
  services/app_state.dart   cilësimet, rekordet, statistikat
  services/sound.dart       tingujt dhe dridhjet
  services/ads.dart         Unity Ads (banner, interstitial, rewarded)
  services/consent.dart     miratimi GDPR
  screens/                  ekranet: ballina, loja, rezultati, statistikat, cilësimet, si luhet, privatësia
  widgets/common.dart       pjesë të përbashkëta
  widgets/ad_banner.dart    banner-i në fund të ekranit
assets/
  words.json                1000 emrat
  sounds/                   tingujt
  icon/                     ikona dhe splash
android/                    projekti Android (nënshkrimi te app/build.gradle.kts)
scripts/                    create-upload-key.ps1
store/                      grafikat + PLAY-CONSOLE.md
docs/                       politika e privatësisë (GitHub Pages)
```
