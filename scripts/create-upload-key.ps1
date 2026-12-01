# Krijon çelësin e nënshkrimit (upload key) për Google Play – BËJE VETËM NJË HERË.
# Përdorimi (nga dosja e projektit):  powershell -ExecutionPolicy Bypass -File scripts\create-upload-key.ps1
# Nëse çelësi ekziston, nuk krijohet i ri: vetëm krijohen android\key.properties dhe skedari Base64.
# RUAJE fjalëkalimin dhe skedarin .jks në një vend të sigurt. Pa to nuk mund ta përditësosh aplikacionin.

$ErrorActionPreference = "Stop"
$keyDir  = Join-Path $env:USERPROFILE "keys"
$keyFile = Join-Path $keyDir "deutschemania-upload.jks"
New-Item -ItemType Directory -Force $keyDir | Out-Null
$keytool = if ($env:JAVA_HOME) { Join-Path $env:JAVA_HOME "bin\keytool.exe" } else { "keytool" }

if (Test-Path $keyFile) {
    Write-Host "Çelësi ekziston tashmë: $keyFile (nuk krijohet i ri)."
} else {
    & $keytool -genkeypair -v -keystore $keyFile -storetype PKCS12 -keyalg RSA -keysize 2048 -validity 10000 -alias upload
    if ($LASTEXITCODE -ne 0) { throw "keytool dështoi." }
}

# Kërko fjalëkalimin dhe kontrollo që është i saktë
while ($true) {
    $sec = Read-Host "Shkruaj fjalëkalimin e çelësit (për android\key.properties)" -AsSecureString
    $pw  = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($sec))
    & $keytool -list -keystore $keyFile -storepass $pw -alias upload *> $null
    if ($LASTEXITCODE -eq 0) { break }
    Write-Host "Fjalëkalimi nuk është i saktë. Provo përsëri." -ForegroundColor Yellow
}

$props = Join-Path $PSScriptRoot "..\android\key.properties"
$storePath = $keyFile.Replace('\', '/')
@"
storePassword=$pw
keyPassword=$pw
keyAlias=upload
storeFile=$storePath
"@ | Set-Content -Encoding ascii $props

# Për GitHub Actions: vlera Base64 e çelësit (sekreti UPLOAD_KEYSTORE_BASE64)
$b64 = Join-Path $keyDir "deutschemania-upload.jks.base64.txt"
[Convert]::ToBase64String([IO.File]::ReadAllBytes($keyFile)) | Set-Content -Encoding ascii $b64

Write-Host ""
Write-Host "Gati! Fjalëkalimi u verifikua." -ForegroundColor Green
Write-Host "Çelësi: $keyFile"
Write-Host "android\key.properties u krijua (mos e ngarko në GitHub)."
Write-Host "Për GitHub Actions, shto këto 'Repository secrets' (Settings > Secrets and variables > Actions):"
Write-Host "  UPLOAD_KEYSTORE_BASE64   = përmbajtja e $b64"
Write-Host "  UPLOAD_KEYSTORE_PASSWORD = fjalëkalimi"
Write-Host "  UPLOAD_KEY_ALIAS         = upload"
