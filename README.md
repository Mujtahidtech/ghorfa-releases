# Ghorfa releases

Public downloads and build workflows for **Ghorfa**, by Mujtahid Tech.

- Download the installer from the **Releases** page.
- The app's source code is private and is not stored here.
- Builds start only from the private code repo and wait for an owner's
  approval. Nothing here runs on pull requests or issues.

This repo name is permanent: installed apps look here for updates.

## What a release holds

Every published release has two files:

- the installer (`...-Installer.exe`);
- `update.json`, which installed apps read to find the newest version:
  `{"version":"1.0.1","installer":"<file name>","sha256":"<hash>"}`.

Apps read `releases/latest/download/update.json`, so the newest published
release is the one apps offer. Draft and test (`-test`) releases are never
offered.

## Withdraw a bad release

Open the release, choose **Edit**, and set it back to a draft (or delete it).
Apps then see the previous release again. Apps that already updated stay on
the bad version, so publish a fixed release with a higher version number.
