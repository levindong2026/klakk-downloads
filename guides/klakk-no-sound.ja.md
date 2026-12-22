# Klakk の音が出ないとき：Windows・Mac の確認手順

Klakk 開発者による公式案内です。2026年10月8日更新、Klakk 1.4.1 向け。

[English](klakk-no-sound.md) · [現在の公式サイト版をダウンロード](https://tryklakk.com/ja/download/) · [現行版で最初に音を鳴らす手順](https://tryklakk.com/ja/download/#first-sound)

インストール後に入力音が鳴らない場合は、アプリの有効化、音量、出力先、バックグラウンドモード、試用・ライセンス状態を確認します。Mac では「入力監視」の許可も必要です。再インストールの前に、次の手順で設定を見直してください。

## 音を鳴らす場所を確認する

[ブラウザの試聴](https://tryklakk.com/ja/keyboard-sounds/?utm_source=github&utm_medium=referral&utm_campaign=first_sound&utm_content=no_sound_guide_ja)は、プレビュー画面内で動作します。ほかのアプリで入力するときも音を鳴らすには、デスクトップ版をインストールして起動します。

Klakk はスピーカーやヘッドホンから音を追加します。キーボード自体の打鍵音や感触は変わりません。追加の音を周囲に聞かせたくない場合は、ヘッドホンを使ってください。

## Windows の有効化と出力先を確認する

Windows 10 / 11 の ARM64 と Intel・AMD x64 に対応しています。共通インストーラーが適切なネイティブ版を選びます。32ビット版 Windows には対応していません。

1. Klakk を開き、「一般」で「Klakkを有効にする」をオンにします。
2. 「オーディオ」で音源を選び、Klakk の音量をゼロより大きくします。
3. 「オーディオ → 出力デバイス」で、接続中のスピーカーやヘッドホンを選びます。Windows の既定の出力を使う場合は「システムデフォルト」を選びます。
4. Windows の音量ミキサーで、Klakk がミュートされていないか確認します。Windows 11 は「設定 → システム → サウンド → 音量ミキサー」、Windows 10 はタスクバーの音量アイコンを右クリックして「音量ミキサー」を開きます。
5. メモ帳などのローカルアプリで短い文章を入力します。ヘッドホンを変えた場合は、Klakk の出力先も確認してください。

Klakk で特定の機器を選んだ場合、Windows の既定の出力を変更しても、Klakk は選択済みの機器へ出力することがあります。両方の設定を確認してください。システム側の操作は、[Microsoft のアプリ音声ガイド](https://support.microsoft.com/en-us/windows/hardware/audio/fix-app-audio-not-working-while-system-sounds-work-in-windows)も参照できます。

## Mac の入力監視とアプリの出力先を確認する

Mac 版は macOS 14 以降の Apple シリコン・Intel Mac に対応しています。

1. 「アプリケーション」にインストールした Klakk を開き、アプリで再生を有効にします。
2. 「システム設定 → プライバシーとセキュリティ → 入力監視」で Klakk を許可します。権限の変更後に macOS が求めた場合は、Klakk を終了して開き直します。
3. Klakk のオーディオ設定で音源を選び、アプリの音量をゼロより大きくします。
4. Klakk の出力デバイスを確認します。接続中のスピーカー・ヘッドホンを選ぶか、システムの既定の出力を選んで Mac 側の出力先と音量を確認します。
5. 普段使うローカルの文章作成アプリで入力します。ヘッドホンを接続・切断したときは、出力先をもう一度確認してください。

入力監視は、ほかのアプリでのキー入力に合わせて音を鳴らすために使います。操作方法は [Apple の入力監視ガイド](https://support.apple.com/guide/mac-help/control-access-to-input-monitoring-on-mac-mchl4cedafb6/mac)で確認できます。許可する前に [Mac 版のプライバシーポリシー](https://tryklakk.com/ja/privacy/)もお読みください。

## 音が小さくなった場合はバックグラウンドモードを確認する

「オーディオ」で「バックグラウンドモード」を一時的にオフにして、もう一度入力します。英語表示では「Background Mode」です。

有効にすると、Zoom や Spotify など、指定の会議・メディアアプリが起動している間、入力音の音量を下げます。判定するのはアプリの起動状態です。音楽を一時停止したり通話を終了したりしても、そのアプリを開いたままだと音量が下がることがあります。この動作を使いたい場合は、確認後にモードをオンに戻してください。

音が小さい原因はほかにもあります。ほかのアプリも無音の場合は、OS の出力先、音量、機器の接続を確認してください。

## 試用期間と購入した版を確認する

新しく購入する場合は、[MacまたはWindowsの公式サイト版](https://tryklakk.com/ja/download/)をダウンロードし、アプリ内から購入手続きに進みます。Creemで各プラットフォームUS$6.99の買い切りとなり、適用税が加わります。下の表は1.4.1当時の購入と復元の案内です。

14種類の音源を、**初回起動から3日間**試せます。試用終了後の再生には、インストールした版の有効なライセンスが必要です。再インストールしても試用期間は再開しません。

| 使用している版 | 1.4.1当時の購入と復元 |
| --- | --- |
| Windows 版 | 当時はCreemでUS$4.49の買い切りで、適用税が加わりました。購入済みの場合は「Klakkを購入 → 有効化を確認」を使います。「購入を復元」には、購入メールの Windows 用ライセンスキーを入力します。 |
| 公式サイト・Klakk の Homebrew tap から入手した Mac 版 | 当時はCreemでUS$4.49の買い切りで、適用税が加わりました。購入済みの場合はMacの公式サイト版で復元します。 |
| Mac App Store 版 | Apple の購入・復元操作を使います。現在の地域別価格は Apple の購入画面で確認してください。 |

Windows 版、Mac の公式サイト版、Mac App Store 版はそれぞれ別ライセンスです。ひとつの版の購入で、ほかの版も有効になるわけではありません。詳細は [利用規約](https://tryklakk.com/ja/terms/)をご確認ください。

## 実行前にインストーラーを確認する

1.4.1 のファイルをお持ちの場合は、[初期版のチェックサム](../README.ja.md#旧版-141-のチェックサム)と[後期版 2026-10-11.1 の配布記録](https://github.com/levindong2026/klakk-downloads/releases/tag/v1.4.1-r20261011.1)のうち、入手した版に対応する値を確認してください。[照合手順](../README.ja.md#ファイルの確認とサポート)のコマンド例は現行版用です。ファイル名を実際に保存した名前に置き換え、SHA-256 の全桁を照合してください。後期版の値は配布ページの「Assets」にある `SHA256SUMS.txt` に記載されています。

一致しない場合は実行せず、公式リリースから入手し直してください。チェックサムの一致は公開ファイルとの一致を示すもので、発行者の署名の代わりにはなりません。現在の Windows インストーラーは未署名です。Mac の DMG には Developer ID 署名と Apple の公証を受けたアプリが入っています。

## 解決しないときはサポートへ

[Klakk サポート](https://tryklakk.com/ja/support/?utm_source=github&utm_medium=referral&utm_campaign=first_sound&utm_content=no_sound_guide_ja)に、OS のバージョン、Klakk のバージョン、Windows のアーキテクチャまたは Mac のチップ、出力先、試用・購入状態、試した手順を伝えてください。

公開の報告には、ライセンスキー、購入メール、私的な入力内容を載せないでください。Klakk は入力した文章やキー入力の内容を送信しません。利用状況の分析とライセンス確認の通信は別です。[Windows 版](https://tryklakk.com/ja/windows/privacy/)・[Mac 版](https://tryklakk.com/ja/privacy/)のプライバシーポリシーに詳細を記載しています。

これから使う場合は、[まず音を試聴](https://tryklakk.com/ja/keyboard-sounds/?utm_source=github&utm_medium=referral&utm_campaign=first_sound&utm_content=no_sound_guide_ja)して、[使う OS を選んで無料体験を始めてください](https://tryklakk.com/ja/download/?utm_source=github&utm_medium=referral&utm_campaign=first_sound&utm_content=no_sound_guide_ja)。
