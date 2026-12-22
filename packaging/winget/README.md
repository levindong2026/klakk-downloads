# Klakk for Windows via WinGet

[日本語](#日本語)

The files under `manifests/` document **1.4.1**. Their installer, checksum and price are historical. For a new installation, use the [WinGet community source](https://github.com/microsoft/winget-pkgs/tree/master/manifests/k/Klakk/Klakk/1.4.4) or [download from Klakk](https://tryklakk.com/en/windows/).

## Check before installing

To inspect the Windows 1.4.4 package without installing Klakk, run this in PowerShell.

```powershell
winget show --id Klakk.Klakk --exact --source winget --version 1.4.4
```

Windows 10 and 11 on x64 and ARM64 use the same unsigned installer. Compare the URL and SHA-256 with the values below. You can also check the filename and hash on the [official verification page](https://tryklakk.com/en/verify-installer/).

- File  `https://downloads.tryklakk.com/Klakk-1.4.4-Windows-Setup.exe`
- SHA-256  `65413b1048ff189186cfc683ed00feb6bc7e39f711930bb24e5a0a1eff54e406`

If the details differ, stop and check with [Klakk support](https://tryklakk.com/en/support/). If the package is unavailable, use the website download above.

## Install 1.4.4

```powershell
winget install --id Klakk.Klakk --exact --source winget --version 1.4.4
```

Open Klakk from Start when you want the three-day trial to begin. [Try your first sound](https://tryklakk.com/en/download/#first-sound). Continued use costs US$6.99 once plus applicable tax for up to three Windows devices. Mac licenses are separate.

## 日本語

`manifests/` にあるのは旧版 1.4.1 の記録です。インストーラー、ハッシュ値、価格も当時のものです。

上の `winget show` コマンドで、インストール前に 1.4.4 の情報を確認できます。Windows 10／11 の x64 版と ARM64 版は同じ未署名のインストーラーを使用します。URL と SHA-256 が上記の値と一致するか確認してください。ファイル名とハッシュ値は[公式の照合ページ](https://tryklakk.com/ja/verify-installer/)にも掲載しています。一致しない場合はインストールを中止し、[サポート](https://tryklakk.com/ja/support/)にご相談ください。

確認できたら、上の `winget install` コマンドでインストールします。WinGet で見つからない場合は[公式サイト](https://tryklakk.com/ja/windows/)からダウンロードできます。スタートメニューから Klakk を初めて開くと、3 日間の試用が始まります。[打鍵音を鳴らす手順](https://tryklakk.com/ja/download/#first-sound)をご覧ください。試用後は Windows 版を US$6.99（適用される税は別途）で購入すると、Windows 端末 3 台まで使えます。Mac 版は別売りです。
