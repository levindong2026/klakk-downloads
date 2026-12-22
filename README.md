# Klakk — keyboard sounds for Windows and Mac

Official downloads maintained by the Klakk developer. Klakk plays keyboard sounds while you type on your existing keyboard. It adds audio feedback; it does not change the feel or physical noise of your keys.

Klakk at **tryklakk.com** and Klack at **tryklack.com** are separate products. A Klack purchase does not activate Klakk. [Compare Klakk and Klack before buying](https://tryklakk.com/en/blog/klakk-vs-klack-keyboard-sound-apps/?utm_source=github&utm_medium=referral&utm_campaign=official_downloads&utm_content=product_identity_en).

This identity note is maintained by Levin, Klakk's developer, with AI assistance.

[日本語](README.ja.md) · [Website](https://tryklakk.com/en/?utm_source=github&utm_medium=referral&utm_campaign=official_downloads) · [Play the 14 sound samples](https://tryklakk.com/en/keyboard-sounds/?utm_source=github&utm_medium=referral&utm_campaign=official_downloads&utm_content=github_readme_sound_samples_en#sound-preview-samples)

## Download Klakk

| Platform | Requirements | Official file | GitHub mirror |
| --- | --- | --- | --- |
| Windows 1.4.4 | Windows 10 or 11, native x64 or ARM64. Includes .NET 10. On Windows 10 or 11, [check .NET 10 support for your edition and version](https://learn.microsoft.com/en-us/dotnet/core/install/windows#supported-versions). The installer cannot install Klakk in [Windows S mode](https://support.microsoft.com/en-us/windows/experience/platform-variants/switching-out-of-s-mode-in-windows). | [Windows Setup](https://downloads.tryklakk.com/Klakk-1.4.4-Windows-Setup.exe) · 116.9 MB | [Windows Setup](https://github.com/levindong2026/klakk-downloads/releases/download/v1.4.4/Klakk-1.4.4-Windows-Setup.exe) |
| Mac 1.4.4 (build 26) | macOS 14 or later, Apple silicon or Intel | [Mac DMG](https://tryklakk.com/download/klakk.dmg) · 38.9 MB | [Mac DMG](https://github.com/levindong2026/klakk-downloads/releases/download/v1.4.4/Klakk-1.4.4-26.dmg) |

[Windows 1.4.4 release notes](https://github.com/levindong2026/klakk-downloads/releases/tag/v1.4.4) · [Windows 1.4.4 checksums](https://github.com/levindong2026/klakk-downloads/releases/download/v1.4.4/SHA256SUMS.txt) · [Mac 1.4.4 file verification](https://tryklakk.com/en/verify-installer/) · [Archived Mac 1.4.3 release and files](https://github.com/levindong2026/klakk-downloads/releases/tag/v1.4.3) · [Website download guide](https://tryklakk.com/en/download/?utm_source=github&utm_medium=referral&utm_campaign=official_downloads)

The full-featured trial lasts **3 days from first launch**. The Mac and Windows website editions are separate one-time purchases at **US$6.99 each, plus applicable tax**. New website-edition purchases use Creem checkout in the app. Existing Pancake and Creem licenses remain supported. Each new Creem license covers up to **3 devices on the same platform**. The Mac App Store edition uses Apple's purchase flow and has a separate license.

## Listen before installing

Compare all 14 included packs by clicking or tapping their preview buttons. Each button previews a single A-key sample. Use the keyboard demo on the same page to explore other keys, then choose a Mac or Windows trial from that page.

Prefer a short video? [Watch the 44-second English sound preview](https://www.youtube.com/watch?v=rkSXD7r3Dy4) for edited samples of Gateron Red, Cherry MX Blue and Banana Split Stock. The browser demo lets you try all 14 sound packs.

The seven-pack video shows the earlier US$4.49 price. The website editions now cost US$6.99 once per platform, plus applicable tax. For a longer listen, [watch seven included Klakk sound packs in 80 seconds](https://github.com/user-attachments/assets/e095b634-fb1b-476f-81ec-f9c5aa0a7c3c). Each uses the same edited website-preview sequence; this is not live app playback or a latency test. [Read the complete copyright, MIT license and provenance notice for the seven recordings](docs/klakk-seven-included-sounds-en-NOTICE.txt). [Sequence guide and trial details](docs/seven-keyboard-sounds.md).

Installed but silent? Follow the [current Mac and Windows first-sound steps](https://tryklakk.com/en/download/#first-sound). The [1.4.1 no-sound checklist](guides/klakk-no-sound.md) remains available for older installations.

Recording with OBS? Use the [playback, capture and recording-track checklist](guides/keyboard-sounds-obs.md) to find where keyboard sounds stop.

Deciding whether to buy? Read [what free apps, optional paid packs and Klakk’s platform license include](docs/keyboard-sounds-worth-paying-for.md), then listen before choosing. On Windows, [compare free apps and trial options](https://tryklakk.com/en/blog/windows-keyboard-sound-apps/?utm_source=github&utm_medium=referral&utm_campaign=official_downloads&utm_content=windows_comparison_en#compare-the-download-and-payment-conditions).

Want to understand the preview levels? Read the [original preview-file measurements and reproducible method](docs/keyboard-sound-preview-measurements.md), including the limits of comparing sounds at the same system volume.

## Install on Windows

1. Download `Klakk-1.4.4-Windows-Setup.exe`. One installer chooses the native ARM64 or x64 version automatically and includes its runtime.
2. The Windows installer is **unsigned**. [Check your saved EXE against Windows 1.4.4](https://tryklakk.com/en/verify-installer/) before opening it. If the source is unfamiliar or the file does not match, **do not run it**. [Download a fresh copy from Klakk](https://tryklakk.com/en/windows/#website-windows) and check that copy. A matching checksum does not replace a publisher signature. Review any Windows warning before proceeding.
3. Run the installer. If the final screen shows **Launch Klakk**, leave it selected and click **Finish**. If the app did not open, open **Klakk** from the Windows Start menu. If Klakk is already running and Settings is hidden, double-click the Klakk icon in the taskbar notification area. Check the hidden icons if you do not see it. In **General**, turn on **Enable Klakk**. In **Audio**, choose a sound pack, set a comfortable volume and select your **Output Device**. **System Default** uses the Windows default output.
4. Use a physical keyboard to type a sentence in Notepad. If you hear nothing, check the Windows volume mixer and the trial or license status, then follow the setup guide below.

[Windows setup and troubleshooting](https://tryklakk.com/en/blog/windows-keyboard-sounds-arm64-x64-setup/?utm_source=github&utm_medium=referral&utm_campaign=official_downloads).

If the purchase service requires an update, Klakk 1.4.4 shows a **Download Update** button that opens the official Windows download page. Existing Pancake and Creem licenses remain supported.

To upgrade a manual Klakk 1.4.3 installation, quit Klakk and run the Windows 1.4.4 installer in the same location. The installer replaces the previous version in place. For a Scoop installation, quit Klakk and follow the [Scoop update steps](packaging/scoop/README.md#update-or-remove).

If you already use WinGet, use the command below for a new Klakk installation. The WinGet community source uses the same unsigned Windows installer. [Check the WinGet installer URL and SHA-256 before installing 1.4.4](packaging/winget/README.md).

```powershell
winget install --id Klakk.Klakk --exact --source winget
```

After WinGet finishes, open **Klakk** from the Windows Start menu when you’re ready to try it. Follow the [first-sound steps](https://tryklakk.com/en/blog/windows-keyboard-sounds-arm64-x64-setup/#set-up-your-first-typing-sound).

Already use Scoop? The [Klakk-maintained Windows bucket](packaging/scoop/README.md) currently installs website version 1.4.4 from that version's universal installer. [Package checks for 1.4.4](https://github.com/levindong2026/klakk-downloads/actions/runs/45019558379) passed on native x64 and ARM64 Windows. This custom source is separate from Scoop’s main and Extras catalogs.

## Install on Mac

1. [Download the official Mac DMG](https://tryklakk.com/download/klakk.dmg) and open `Klakk-1.4.4-26.dmg`.
2. Drag Klakk into Applications, then open the copy in Applications.
3. Follow Klakk's prompt to enable **System Settings → Privacy & Security → Input Monitoring**. Quit and reopen Klakk if macOS requests it.
4. Click the Klakk icon in the menu bar and make sure **Enable Klakk** is on. In **Settings... → Audio**, choose a sound pack and adjust its volume, then type in your usual writing app.

If you chose **Later** at first launch and Input Monitoring is still off, click the Klakk icon in the menu bar, choose **⚠️ Grant Input Monitoring Permission**, then click **Open Settings**. Allow Klakk in **Input Monitoring**. Quit and reopen Klakk if macOS asks you to.

The current DMG contains Klakk 1.4.4, build 26. The app and disk image are signed with Developer ID and notarized by Apple. Input Monitoring lets the app react to keyboard events while you type in other apps. Read the [Mac privacy policy](https://tryklakk.com/en/privacy/) before granting access.

[Mac installation and troubleshooting](https://tryklakk.com/en/blog/mac-direct-download-install-guide/?utm_source=github&utm_medium=referral&utm_campaign=official_downloads).

Already use Homebrew? The [Klakk-maintained Mac tap](https://github.com/levindong2026/homebrew-klakk) installs the Mac website edition. [Klakk 1.4.4 (build 26) passed fresh installation and removal](https://github.com/levindong2026/homebrew-klakk/actions/runs/45142049391) on GitHub-hosted Apple silicon (macOS 26) and Intel (macOS 15). These checks ended before app launch. [Homebrew's supported Mac configurations](https://docs.brew.sh/Installation#macos-requirements) currently start at Apple silicon with macOS 15. For Macs that can run Klakk, Homebrew lists macOS 14 and Intel in [Tier 3](https://docs.brew.sh/Support-Tiers#tier-3). If Homebrew is unavailable or fails, use the [official DMG](https://tryklakk.com/download/klakk.dmg). See the earlier [1.4.3 (build 25)](https://github.com/levindong2026/homebrew-klakk/actions/runs/45024474779) and [1.4.2](https://github.com/levindong2026/homebrew-klakk/actions/runs/42089541789) checks. This tap is maintained by the developer and is separate from Homebrew's official cask catalog.

## Compare the 14 included sound packs

Both platforms include:

- Cherry MX Black, Blue, Brown and Red (PBT)
- Everglide Crystal Purple and Oreo
- Gateron Black Ink, Browns and Reds — Revolt
- Banana Split Lubed and Stock
- NovelKeys Cream
- Apex Pro TKL
- Razer Blackwidow Elite

[Listen before installing](https://tryklakk.com/en/keyboard-sounds/?utm_source=github&utm_medium=referral&utm_campaign=official_downloads). The browser preview plays only on that page; install the desktop app for sound while typing in other apps. Use headphones if you want to keep the added audio private.

## Verify the download

Check the saved file against the row for the installer you chose. Compare its byte count and the entire SHA-256 value before opening it. A completed download or a matching filename alone does not perform this comparison.

To check a saved Mac DMG or Windows EXE without opening it, use the [browser file checker](https://tryklakk.com/en/verify-installer/). The browser reads the file on your device. For an archived Mac file, use the commands below and substitute its filename.

The [Windows 1.4.1 verification checklist](docs/windows-download-verification.md) is an older reference. Use the current file rows and commands below for Windows 1.4.4 and Mac 1.4.4.

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| `Klakk-1.4.4-Windows-Setup.exe` | 116945602 | `65413b1048ff189186cfc683ed00feb6bc7e39f711930bb24e5a0a1eff54e406` |
| `Klakk-1.4.4-26.dmg` | 38885808 | `8dc69ccda0687967c93f9ed05ea4fe39db3b4f303308598cdecf9ea0da5d6729` |

### Archived Mac 1.4.3 (build 25)

See the [archived Mac release](https://github.com/levindong2026/klakk-downloads/releases/tag/v1.4.3) for the original DMG and ZIP files and its [published checksums](https://github.com/levindong2026/klakk-downloads/releases/download/v1.4.3/SHA256SUMS.txt).

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| `Klakk-1.4.3-25.dmg` | 38834387 | `f5d61c55d4a8992fde0a5bfa3a4ac3ca1fbebbdaf7fc09fde09b9a5f0a8eb8cc` |
| `Klakk-1.4.3-25.zip` | 36740323 | `01ecb129a8dd182a789eaa7c53d94fa65e6eb1e1b358a54db42e34d612ce73d6` |

### Verify with PowerShell or Terminal

On Windows, use PowerShell:

Open it in the folder where you saved the installer. These commands read the file and print its byte count and hash; they do not run the installer.

```powershell
(Get-Item -LiteralPath '.\Klakk-1.4.4-Windows-Setup.exe').Length
Get-FileHash -LiteralPath '.\Klakk-1.4.4-Windows-Setup.exe' -Algorithm SHA256 | Format-List Algorithm,Hash
```

The first command prints the byte count. The second prints the complete hash. If your browser renamed the installer, use the filename it saved and compare the result with the matching row above. Renaming a file does not change its hash. If either value differs, get a fresh copy from the [official Windows download](https://tryklakk.com/en/windows/?utm_source=github&utm_medium=referral&utm_campaign=official_downloads&utm_content=readme_windows_checksum_recovery#website-windows) before opening the file.

On Mac, use Terminal:

Run these commands in the folder where you saved the DMG. For an archived Mac DMG or ZIP, substitute its filename and compare against the archive row.

```sh
stat -f '%z' 'Klakk-1.4.4-26.dmg'
shasum -a 256 'Klakk-1.4.4-26.dmg'
```

The first Mac command prints the byte count. The second prints the SHA-256 and filename. Compare the byte count and the entire hash with the matching row in the table. Uppercase and lowercase hexadecimal letters represent the same hash. If it differs, get a fresh copy from the [official Mac download](https://tryklakk.com/download/klakk.dmg) or the matching archival release before opening it. A matching checksum does not replace publisher signing. See Microsoft's [Get-FileHash documentation](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/get-filehash?view=powershell-5.1). These verification instructions are maintained by Levin, the Klakk developer, with AI-assisted writing.

## Support and repository contents

[Support](https://tryklakk.com/en/support/) · [Terms](https://tryklakk.com/en/terms/) · [Windows privacy](https://tryklakk.com/en/windows/privacy/)

This repository contains public download documentation, candidate package manifests and installer validation workflows. The application source remains private. GitHub's automatically generated “Source code” ZIP and tar.gz files contain repository files, not an installable app. For a new Mac installation, use the [official Mac DMG](https://tryklakk.com/download/klakk.dmg). For Windows, choose the named `.exe` above. The older Mac `.dmg` and `.zip` files remain in their release archives. Klakk remains subject to its product terms; publishing installers here does not grant an open-source license.

The WinGet community repository lists [Klakk 1.4.4](https://github.com/microsoft/winget-pkgs/tree/master/manifests/k/Klakk/Klakk/1.4.4) after [the November 17 update](https://github.com/microsoft/winget-pkgs/pull/481998). The [Chocolatey 1.4.4 package](https://community.chocolatey.org/packages/klakk/1.4.4) was approved on November 19, 2026. The Klakk-maintained Scoop bucket also installs 1.4.4. The direct download above provides the official Windows installer.

## Download Klakk 1.4.1

These files are historical. For a new installation or update, use the current Windows or Mac file listed above.

The later 1.4.1 website revision (2026-10-11.1) and its exact file hashes are listed in the [revision archive](https://github.com/levindong2026/klakk-downloads/releases/tag/v1.4.1-r20261011.1). The files below are the earlier 1.4.1 release.

| Platform | Requirements | Installer |
| --- | --- | --- |
| Windows | Windows 10 or 11, ARM64 or Intel/AMD x64; 32-bit Windows is unsupported | [Download Windows Setup](https://downloads.tryklakk.com/Klakk-1.4.1-Windows-Setup.exe) |
| Mac | macOS 14 or later, Apple silicon or Intel | [Download Mac DMG](https://downloads.tryklakk.com/Klakk-1.4.1-23.dmg) |

[Historical 1.4.1 SHA-256 checksums](SHA256SUMS.txt).

The [1.4.1 GitHub archive](https://github.com/levindong2026/klakk-downloads/releases/tag/v1.4.1) also contains [Windows Setup](https://github.com/levindong2026/klakk-downloads/releases/download/v1.4.1/Klakk-1.4.1-Windows-Setup.exe) · [Mac DMG](https://github.com/levindong2026/klakk-downloads/releases/download/v1.4.1/Klakk-1.4.1-23.dmg). Both archives provide the same files and checksums.

<details>
<summary>Archived 1.4.1 Windows installers by architecture</summary>

For **64-bit Windows 10/11**, check **Settings → System → About → System type**. If unsure, choose the universal Windows Setup in this archive; it selects the native architecture automatically.

| Processor | Optional 1.4.1 installer | Download size |
| --- | --- | ---: |
| Intel / AMD x64 | [Download x64 Setup](https://github.com/levindong2026/klakk-downloads/releases/download/v1.4.1/Klakk-1.4.1-Windows-x64-Setup.exe) | 105.4 MB |
| ARM64 | [Download ARM64 Setup](https://github.com/levindong2026/klakk-downloads/releases/download/v1.4.1/Klakk-1.4.1-Windows-arm64-Setup.exe) | 99.1 MB |

Each carries the same **Klakk 1.4.1 application, runtime and 14 sound packs** for one processor type. They require a smaller download than the 202.2 MB universal installer; the installed app files are unchanged. These Windows installers remain **unsigned**.

Use the [separate native-installer checksum file](https://github.com/levindong2026/klakk-downloads/releases/download/v1.4.1/SHA256SUMS-windows-native.txt) for these two files. The [native runner validation](https://github.com/levindong2026/klakk-downloads/actions/runs/38068672800) checked all 382 payload files, installation, reinstallation, wrong-architecture refusal and uninstall. Klakk was not launched during QA; the checks establish packaging integrity, not customer installations or performance.

[Windows requirements and setup](https://tryklakk.com/en/windows/?utm_source=github&utm_medium=referral&utm_campaign=official_downloads&utm_content=native_installer_options_en).

</details>

### Earlier 1.4.1 checksums

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| `Klakk-1.4.1-Windows-Setup.exe` | 202233968 | `7a598cc3d3ea7236f377d7281a68a25a799c4f1772de9ce2a857d4c7658df454` |
| `Klakk-1.4.1-23.dmg` | 37897140 | `23c6b838f4e17e2ccddba1eb91927d0fe714403abcc512fca0545a013f5dfa51` |
| `Klakk-1.4.1-Windows-x64-Setup.exe` | 105364092 | `78cab2a64966ffa8d1c30e5d341980d2858e090ecd5f950a0faeea9ef163eb10` |
| `Klakk-1.4.1-Windows-arm64-Setup.exe` | 99090001 | `60bc18171d8b11988ea170b58fe5e038d8f7f6c1132e83b98a7d2f413b333a78` |
