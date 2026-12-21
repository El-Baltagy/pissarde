# 🐦 Shorebird OTA Auto-Deploy & Patch Guide

Automated **Shorebird** CLI installation, project initialization, and over-the-air (OTA) patching via `lib/core/tools/CI-CD/shorebird_deploy.dart`.

---

## ✨ What `shorebird_deploy.dart` Does

1. **Checks & Installs Shorebird CLI**
   - Verifies whether `shorebird` is installed (including `~/.shorebird/bin`).
   - If missing, installs Shorebird automatically:
     - **Windows**: Runs the official PowerShell installer (`install.ps1`).
     - **macOS / Linux**: Runs the official shell installer (`install.sh`).
2. **Checks & Configures Project (`shorebird.yaml`)**
   - Checks if `shorebird.yaml` exists in the project root.
   - If missing, checks login status (`shorebird whoami`), runs `shorebird login` if needed, and runs `shorebird init`.
3. **Optional GitHub Actions Workflow**
   - Offers to generate `.github/workflows/shorebird-patch.yml` for automated OTA patches on push to `production` or manual `workflow_dispatch`.
4. **Creates Patch or Release**
   - Runs `shorebird patch <platform>` (default) or `shorebird release <platform>` with optional `--flavor` and `--release-version`.

---

## 🚀 Usage

### Interactive Mode (Local)
```bash
dart run lib/core/tools/CI-CD/shorebird_deploy.dart
```

### Non-Interactive / CLI Options
```bash
# Patch Android (default)
dart run lib/core/tools/CI-CD/shorebird_deploy.dart --patch --platform=android

# Patch a specific release version
dart run lib/core/tools/CI-CD/shorebird_deploy.dart --patch --platform=android --release-version=2.0.4+14

# Patch both Android and iOS in CI mode
dart run lib/core/tools/CI-CD/shorebird_deploy.dart --patch --platform=all --ci

# Create a new Shorebird release (required before patching a new binary version)
dart run lib/core/tools/CI-CD/shorebird_deploy.dart --release --platform=android

# Generate .github/workflows/shorebird-patch.yml only
dart run lib/core/tools/CI-CD/shorebird_deploy.dart --setup-ci
```

---

## 🤖 GitHub Actions Setup

1. Run locally to generate a CI token:
   ```bash
   shorebird login:ci
   ```
2. Add `SHOREBIRD_TOKEN` in **GitHub Repository → Settings → Secrets and variables → Actions**.
3. Commit `shorebird.yaml` and `.github/workflows/shorebird-patch.yml`.
4. Push to `production` (or trigger **Shorebird OTA Patch** manually from the Actions tab).

---

## 📌 Important Notes

- **Release before Patch**: You must publish at least one `shorebird release` for a given `version+build` before `shorebird patch` can target that binary.
- **Native / Asset Changes**: Shorebird patches Dart code changes; changes to native Android/iOS code, permissions, or `pubspec.yaml` native plugins require a new `shorebird release` and store/distribution update.
