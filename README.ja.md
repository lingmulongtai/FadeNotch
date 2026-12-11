<p align="center">
  <img src="DynamicNotch/Resources/Assets.xcassets/AppIcon.appiconset/logo256.png" alt="FadeNotchのアイコン" width="112" />
</p>

<h1 align="center">FadeNotch</h1>

<p align="center">
  ノッチの黒から透明なガラスへ溶けていく、macOS用のライブノッチ。<br />
  <a href="README.md">English</a> · <a href="https://github.com/lingmulongtai/FadeNotch/releases/latest">ダウンロード</a>
</p>

FadeNotchは、jackson-storm氏の[DynamicNotch](https://github.com/jackson-storm/DynamicNotch)のフォークです。機能はDynamicNotchのまま、開いたノッチの見た目を変えています。本物のノッチにつながる上端は真っ黒で、下へいくほど屈折するLiquid Glassになります。

## このフォークで変えたところ

- **ガラスのノッチ。** 閉じているときは真っ黒のままです。開くと黒が薄れ、背景が屈折して見えるガラスになります。
- **ガラスの設定。** 設定 →「ノッチ」で、プレビューを見ながら調整できます。オン/オフ、クリア/すりガラス、濃さ（0〜100%、初期値0%）、グラデーションの長さ（50〜150%）、文字の影（0〜100%）。
- **言語はMacの設定に従います。** 訳がない文字はロシア語ではなく英語で表示します。日本語はノッチの中まで対応しました。
- **終了時に、スクリーンショットの保存先を元に戻します。**
- **別アプリとして動きます。** 識別子、設定、更新確認が独立しているので、DynamicNotchと一緒に入れておけます。起動するのはどちらか一方にしてください。

ロック画面と、macOSの「透明度を下げる」がオンのときは、黒一色で表示します。

## DynamicNotchから引き継いだ機能

- 再生中の曲（アートワーク、歌詞、操作）
- ダウンロード、AirDrop、ファイルトレイ、タイマー、カレンダー、画面収録
- 音量、明るさ、キーボードのHUD
- バッテリー、Bluetooth、Wi-Fi、VPN、集中モード、インターネット共有の通知
- ロック画面の再生表示とライブアクティビティ
- スワイプとドラッグの操作
- ノッチのない画面では浮いたカプセル表示

## 必要な環境

macOS 26以降。

## インストール

1. [Releases](https://github.com/lingmulongtai/FadeNotch/releases/latest)からDMGをダウンロードし、FadeNotchを「アプリケーション」へドラッグします。
2. 一度開きます。Apple Developer IDの署名と公証がないため、macOSにブロックされます。
3. システム設定 →「プライバシーとセキュリティ」で**「このまま開く」**を押します。
4. DynamicNotchが起動していれば終了します。

同じ理由で、アップデート後にアクセシビリティなどの許可をもう一度求められることがあります。

## ソースからビルド

```bash
git clone https://github.com/lingmulongtai/FadeNotch.git
cd FadeNotch
open DynamicNotch.xcodeproj
```

Xcode 26以降で`DynamicNotch`スキームを実行します。本家の変更を取り込みやすいように、プロジェクト名やフォルダ名は元のままです。`./build_dmg.sh`でDMGを作れます。

## クレジット

- [DynamicNotch](https://github.com/jackson-storm/DynamicNotch)（jackson-storm氏）：このアプリの土台です。作者への支援は[本家のSupport](https://github.com/jackson-storm/DynamicNotch#-support)からお願いします。
- [DynamicBar](https://github.com/KAG1O/DynamicBar)（KAG1O氏）：黒からガラスへ変わる見た目の着想元です。DynamicBarのコードや素材は使っておらず、提携もしていません。
- DynamicNotchが使っている[Lottie for iOS](https://github.com/airbnb/lottie-ios)、[LRCLIB](https://lrclib.net)、[Lyrics.ovh](https://lyrics.ovh)、[mediaremote-adapter](https://github.com/ungive/mediaremote-adapter)。

## ライセンス

DynamicNotchと同じ[GNU General Public License v3.0](LICENSE)です。2026年12月からDynamicNotchを改変しています。変更内容はコミット履歴で確認できます。
