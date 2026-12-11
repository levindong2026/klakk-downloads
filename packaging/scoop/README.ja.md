# WindowsでKlakkをScoopからインストール

これは**Klakk開発者が管理する独自のScoopバケット**です。Scoopのmain・Extras公式カタログへの収録を意味しません。対応するWindows 10・11のネイティブx64・ARM64環境に、公式アプリ**1.4.4**を導入できます。32ビットWindowsとScoopのグローバルインストールには非対応です。

インストーラーには.NET 10が含まれています。Windows 10または11では、インストール前に[お使いのエディションとバージョンが.NET 10のサポート対象か確認](https://learn.microsoft.com/ja-jp/dotnet/core/install/windows#supported-versions)してください。[WindowsのSモード](https://support.microsoft.com/ja-jp/windows/experience/platform-variants/switching-out-of-s-mode-in-windows)では、このインストーラーでKlakkをインストールできません。

両方のアーキテクチャで同じ**116.9 MB**の[公式インストーラー](https://github.com/levindong2026/klakk-downloads/releases/tag/v1.4.4)を使います。セットアップがPCに合うネイティブ版を選びます。1.4.1のアーキテクチャ別パッケージは、元のリリースから引き続き入手できます。

このバケットは、**All buckets** を選んだ [Scoopの公開アプリ検索](https://scoop.sh/#/apps?q=Klakk&o=false)でも見つけられます。導入には、以下のコマンドで開発者のバケットを追加してください。

現在のWindowsインストーラーは**未署名**です。Scoopは公開SHA-256とファイルを照合しますが、ハッシュ確認は発行元署名の代わりにはなりません。[公式ファイルとチェックサム](../../README.md#verify-the-download)を確認し、信頼できるか判断してください。

## Scoopをすでに使っている場合

Klakkを終了します。公式サイト、WinGet、Chocolateyから導入したKlakkは、切り替える前に元の方法でアンインストールしてください。別のScoopバケットから導入した場合や入手元が不明な場合は、更新や削除の前に[Klakkサポート](https://tryklakk.com/ja/support/)へご相談ください。このマニフェストは別のKlakk登録がある状態では停止します。

```powershell
scoop bucket add klakk https://github.com/levindong2026/klakk-downloads
scoop install klakk/klakk
```

Scoopは共通の公式インストーラーのハッシュを検証し、現在のWindowsアカウントでScoopのバージョンフォルダーへインストールします。マニフェストはWindowsのネイティブアーキテクチャに合わない指定を拒否します。Windowsのアンインストール登録を持つ方式で、ポータブル版ではありません。スタートメニューの **Klakk (Scoop)** から起動します。インストールだけではアプリは自動起動しません。

## 1.4.4の購入と更新

[1.4.4](https://github.com/levindong2026/klakk-downloads/releases/tag/v1.4.4)では、購入の続行に更新が必要な場合、更新用ダウンロードのボタンから公式Windowsページへ進めます。Klakk公式のScoopバケットから導入した場合は、下記の手順で更新してください。新規購入は引き続きtryklakk.com経由でCreemの決済画面を開き、購入後はKlakkに戻って有効化します。既存のPancake・Creemライセンスも引き続き利用できます。新規購入のWindows版ライセンスはWindows端末3台まで利用できます。

## 最初の音を確認

**General**でKlakkを有効にし、**Audio**で**14種類のサウンドパック**から選び、音量と**Output Device**を確認します。**System Default**はWindowsの既定の出力を使います。ほかのアプリで入力して確認してください。[音が出ないときのチェックリスト](https://tryklakk.com/ja/blog/windows-keyboard-sounds-arm64-x64-setup/#klakk-%E3%81%AE%E9%9F%B3%E3%81%8C%E8%81%9E%E3%81%93%E3%81%88%E3%81%AA%E3%81%84%E3%81%A8%E3%81%8D)も参照できます。

公式サイトのWindows版は**初回起動から3日間試用**できます。継続利用は**Windows版をUS$6.99で買い切り**、Creemの決済画面で適用される税額が加算されます。新規購入のWindows版ライセンスはWindows端末3台まで利用できます。公式サイトのMac版とMac App Store版は別購入・別ライセンスです。Scoopから導入しても無料の新ライセンスは付かず、既存の試用期間もリセットされません。Windows版はキーイベントをローカルで処理して再生し、入力した文章や生のキーイベントは送信しません。仮名化した利用イベント、ライセンス確認と更新確認の通信は行います。設定はPC内に保存します。[Windows版のプライバシーポリシー](https://tryklakk.com/ja/windows/privacy/)をご確認ください。

[インストール前に試聴](https://tryklakk.com/ja/keyboard-sounds/?utm_source=github&utm_medium=referral&utm_campaign=scoop_bucket&utm_content=install_guide_ja) · [Windows版の詳細](https://tryklakk.com/ja/windows/?utm_source=github&utm_medium=referral&utm_campaign=scoop_bucket&utm_content=install_guide_ja)

## 更新・削除

以下の更新・削除コマンドは、上記のKlakk公式バケットから導入した場合に限ります。導入元を確認するには、まず `scoop list klakk` を実行し、Source列が `klakk` であることを確認してください。次に `scoop bucket list` を実行し、`klakk` バケットの参照先が `https://github.com/levindong2026/klakk-downloads` であることを確認します。別の入手元が表示される場合、確認できない場合、または導入後にバケットを変更した場合は、更新や削除の前に[Klakkサポート](https://tryklakk.com/ja/support/)へご相談ください。

公式バケットから導入したKlakkを更新・削除する前に、アプリを終了してください。

Klakkを更新するには、まずScoopとバケットの情報を更新し、その後でKlakkを更新します。

```powershell
scoop update
scoop update klakk
```

Klakkを削除するときは、次のコマンドを別に実行してください。

```powershell
scoop uninstall klakk
```

削除は公式アンインストーラーを実行し、Scoopのアプリファイルとショートカットを取り除きます。`%LOCALAPPDATA%\Klakk`の設定・ライセンス情報は保持します。アプリの削除は試用期間のリセットではありません。登録されたアンインストーラーが別のインストール先を指す場合は、そちらを削除せず停止します。

## 検証範囲

[Scoop検証ワークフロー](https://github.com/levindong2026/klakk-downloads/actions/workflows/scoop-package-validation.yml)では、Scoop公式スキーマ、公開済みの旧版からの更新、新規導入と削除をネイティブx64・ARM64環境で確認します。インストーラーの容量とSHA-256、導入後の実行ファイルのアーキテクチャ、14音源とスタートメニューも確認します。別のインストール先を保護する動作と、アプリデータ内のテスト用マーカーが残ることも確認します。

[2026年11月22日の検証](https://github.com/levindong2026/klakk-downloads/actions/runs/45019558379)では、ネイティブのWindows x64・ARM64環境で、Scoopによる1.4.3から1.4.4への更新、新規インストール、強制再インストール、アンインストールを確認しました。Klakkは起動せず、アプリデータ内のテスト用マーカーが残ることと、アンインストール後のクリーンアップも確認しました。

[2026年11月5日の検証](https://github.com/levindong2026/klakk-downloads/actions/runs/42089446872)では、ネイティブのx64とARM64で旧Scoop版から1.4.2への通常の更新、新規インストール、強制再インストール、アンインストールを確認し、Klakkの起動や決済は行っていません。

[2026年10月23日の検証](https://github.com/levindong2026/klakk-downloads/actions/runs/39960328980)は前の1.4.1リビジョンが対象です。Scoopのパッケージ検証には、音声の再生、実設定すべての保持、決済の確認は含まれません。

Klakk開発者の**Levin**がAIの支援を使って管理しています。アプリのソースコードは非公開のままです。[English](README.md) · [Scoop独自バケットの公式説明](https://github.com/ScoopInstaller/Scoop/wiki/Buckets)
