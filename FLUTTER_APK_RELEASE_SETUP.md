# Flutter APK Release Setup Guide

To build and deploy a production-ready APK that works on actual phones, you need to set up release signing with a keystore.

## Step 1: Generate a Keystore (One-time)

Run this command **locally** on your computer to generate a signing key:

```bash
keytool -genkey -v -keystore release_keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias cotton_key
```

You'll be prompted for:
- **Keystore password** - Remember this! (e.g., `my_secure_password`)
- **Key password** - Can be same as keystore password
- **Name/Organization details** - Fill in as needed (this won't affect the app)

**⚠️ IMPORTANT: Save this file safely and NEVER commit it to GitHub!**

## Step 2: Encode Keystore for GitHub

Convert the keystore to Base64:

**On Linux/Mac:**
```bash
base64 -i release_keystore.jks
```

**On Windows (PowerShell):**
```powershell
[Convert]::ToBase64String([IO.File]::ReadAllBytes("release_keystore.jks"))
```

Copy the entire Base64 output.

## Step 3: Add Secrets to GitHub

1. Go to your GitHub repository
2. Navigate to **Settings** → **Secrets and variables** → **Actions**
3. Click **New repository secret** and add these 4 secrets:

| Secret Name | Value |
|---|---|
| `KEYSTORE_BASE64` | Paste the Base64 encoded keystore from Step 2 |
| `KEYSTORE_PASSWORD` | The password you created in Step 1 |
| `KEY_ALIAS` | `cotton_key` (or whatever alias you used) |
| `KEY_PASSWORD` | The key password from Step 1 |

## Step 4: Verify Setup

1. Push a commit to the `main` branch
2. Go to **Actions** tab in GitHub
3. The workflow will automatically run
4. ✅ If successful, you'll see **APK available for download** in the workflow artifacts

## How to Test the APK

### Download from GitHub Actions
1. Go to **Actions** → Latest workflow run
2. Under **Artifacts**, download `app-release-apk`
3. Extract and get `app-release.apk`

### Install on Phone
- **USB transfer**: Connect phone via USB and transfer the APK, then tap to install
- **Email**: Send the APK file to yourself and install from email
- **Cloud**: Upload to Google Drive or similar, download on phone and install
- **ADB command**: `adb install app-release.apk`

### Prerequisites for Installation
- Enable **"Install from unknown sources"** in phone settings
- Android 5.0+ device (API 21+)

## Troubleshooting

### "Keystore not found" error
- Verify all 4 GitHub secrets are set correctly
- Check that `KEYSTORE_BASE64` is the complete Base64 string (no line breaks)

### "Invalid password" error
- Verify `KEYSTORE_PASSWORD` and `KEY_PASSWORD` match what you set during key generation

### APK won't install
- Clear phone's cache: Settings → Apps → Cotton Care → Storage → Clear Cache
- Uninstall any existing version first
- Try installing via ADB: `adb install -r app-release.apk`

### Multiple versions conflict
- The `versionCode` in `build.gradle.kts` determines update eligibility
- Each new release must increment `versionCode`

## Configuration Files Modified

- **[flutter_app/android/app/build.gradle.kts](flutter_app/android/app/build.gradle.kts)** - Added release signing config
- **[.github/workflows/flutter_build_apk.yml](.github/workflows/flutter_build_apk.yml)** - Added signing step to CI/CD

## Next Steps

1. ✅ Generate keystore locally
2. ✅ Encode as Base64
3. ✅ Add secrets to GitHub
4. ✅ Push to main branch
5. ✅ Workflow builds and signs APK automatically
6. ✅ Download and test on phone
