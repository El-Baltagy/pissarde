# 🚀 CI/CD Auto-Deploy Tools

Automated setup and deployment scripts for **Fastlane**, **Firebase App Distribution**, **GitHub Actions / Bitbucket Pipelines**, and **Shorebird OTA** in the Pissarde project.

---

## 📁 Folder Structure

```text
lib/core/tools/CI-CD/
├── main_auto_deploy.dart          # Interactive orchestrator for full CI/CD + Shorebird setup
├── fastlane.dart                  # Installs Ruby/Bundler/Fastlane & generates Android/iOS Fastfiles
├── firebase_app_distribution.dart # Creates testers.txt, checks Firebase CLI, updates .gitignore
├── configure_app_ids.dart         # Generates .env and android/fastlane/.env templates
├── github_actions.dart            # Generates .github/workflows/deploy.yml
├── bitbucket_actions.dart         # Generates bitbucket-pipelines.yml
├── shorebird_deploy.dart          # Installs Shorebird CLI, runs shorebird init, & deploys patches
├── README.md                      # This CI/CD guide
└── SHOREBIRD_README.md            # Dedicated Shorebird OTA & patching guide
```

---

## ⚡ Quick Start

Run the interactive orchestrator from the project root:

```bash
dart run lib/core/tools/CI-CD/main_auto_deploy.dart
```

Or run individual scripts as needed:

```bash
# 1. Configure Fastlane (Android & iOS)
dart run lib/core/tools/CI-CD/fastlane.dart

# 2. Configure Firebase App Distribution & testers.txt
dart run lib/core/tools/CI-CD/firebase_app_distribution.dart
dart run lib/core/tools/CI-CD/configure_app_ids.dart

# 3. Generate CI/CD pipeline
dart run lib/core/tools/CI-CD/github_actions.dart
# or
dart run lib/core/tools/CI-CD/bitbucket_actions.dart

# 4. Run Shorebird OTA setup / patch
dart run lib/core/tools/CI-CD/shorebird_deploy.dart
```

---

## 🔑 Required Secrets & Files

### Local Files (keep out of git)
- `service-account.json` — Firebase Service Account private key (Project Settings → Service Accounts → Generate New Private Key). `firebase_app_distribution.dart` ensures it is listed in `.gitignore`.
- `testers.txt` — One tester email per line for Firebase App Distribution.
- `.env` / `android/fastlane/.env` — Holds `FIREBASE_ANDROID_APP_ID`, `FIREBASE_ANDROID_APP_ID_DEV`, `FIREBASE_ANDROID_APP_ID_PROD`, etc.

### GitHub / Bitbucket Repository Secrets
| Secret / Variable | Description |
| :--- | :--- |
| `SERVICE_ACCOUNT_JSON` | Full JSON contents of `service-account.json` |
| `FIREBASE_ANDROID_APP_ID` | Firebase Android App ID (`1:...:android:...`) |
| `SHOREBIRD_TOKEN` | Token from `shorebird login:ci` (for Shorebird OTA workflow) |

---

## 🌿 Branch Triggers

- Pushing to `staging` or `production` triggers `.github/workflows/deploy.yml` (or `bitbucket-pipelines.yml`).
- For Shorebird OTA patches, see [SHOREBIRD_README.md](./SHOREBIRD_README.md).

---

## 🛠 Troubleshooting

- **Windows Ruby/MSYS2 (`gcc` not found)**: Open a new PowerShell window, run `Set-ExecutionPolicy RemoteSigned -Scope CurrentUser -Force`, then `ridk install 2 3`.
- **Fastlane plugins missing**: Run `bundle install` inside `android/` (or `ios/` on macOS).
- **Missing `ANDROID_PACKAGE_NAME`**: Defaults to `com.app.pissarde` in `android/fastlane/Appfile`.
