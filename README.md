# ZEKARI MOD MENU

Unofficial MLBB companion app UI. This app does not modify MLBB, access game memory,
provide cheats, or bypass anti-cheat.

## Build an unsigned IPA with GitHub Actions

1. Create a **public** GitHub repository named `ZEKARI-MOD-MENU`.
2. Upload all files and folders from this project to the repository root.
3. Make sure the default branch is `main`.
4. Open the repository's **Actions** tab.
5. Select **Build ZEKARI IPA** and click **Run workflow** (or push a commit to `main`).
6. When the workflow finishes, open the run and download the
   `ZEKARI-MOD-MENU-IPA` artifact. Extract it to get `ZEKARI_MOD_MENU.ipa`.
7. Use Sideloadly on Windows to sign and install the IPA on your own iPhone.

The workflow creates an **unsigned** IPA. Sideloadly performs signing with your Apple ID.
A free Apple account generally requires re-signing after the short provisioning period
(typically 7 days). Never put your Apple ID password or signing credentials in GitHub files
or workflow secrets for this unsigned build.

GitHub-hosted macOS runner availability and free-use quotas can change. Public repositories
are generally eligible for free standard GitHub-hosted runner usage; verify current limits
in GitHub's documentation.
