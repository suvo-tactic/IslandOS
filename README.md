# SwiftUI + GitHub Actions iOS starter

This starter is designed for editing on Ubuntu and building on a GitHub-hosted macOS runner.

## Requirements
- GitHub account
- Git installed on Ubuntu
- A GitHub repository for this project
- No Apple ID or signing certificates for the initial unsigned build

## Project setup
1. Extract this folder.
2. Create a new empty GitHub repository.
3. From this folder, run:

   ```bash
   git init
   git add .
   git commit -m "Initial SwiftUI project"
   git branch -M main
   git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPOSITORY.git
   git push -u origin main
   ```

4. In GitHub, open **Actions** and enable workflows if prompted.
5. The workflow runs on pushes to `main` and can also be started manually from **Actions → Build unsigned iOS IPA → Run workflow**.
6. Download `unsigned-ipa` from the completed workflow run's Artifacts section.

## Important
The workflow builds an **unsigned** `.ipa`. It is a packaging/build artifact, not directly installable on an iPhone. Installing on a device requires appropriate signing and provisioning.

## Project identity
Change `PRODUCT_BUNDLE_IDENTIFIER` in `project.yml` to a unique reverse-DNS identifier before building (for example, `com.example.myapp`).

The current screen is a generic animated starter, not a clone of any particular app. Replace it after choosing the reference app and deciding which screens/features to recreate.
