<p align="center">
  <img src="https://raw.githubusercontent.com/B4N1-com/b4n1-notary/master/b4n1notary_presentation.png" alt="B4N1 Notary — Prove what you delivered, and when." width="100%">
</p>

<div align="center">

# b4n1-notary

[English](../README.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

**何をいつ納品したかを証明してください。**

[![License](https://img.shields.io/badge/license-BUSL--1.1-blue.svg)](../LICENSE)
[![PyPI](https://img.shields.io/pypi/v/b4n1-notary.svg)](https://pypi.org/project/b4n1-notary/)
[![PyPI downloads](https://img.shields.io/pypi/dm/b4n1-notary.svg)](https://pypi.org/project/b4n1-notary/)
[![Pepy downloads](https://img.shields.io/pepy/dt/b4n1-notary.svg)](https://pepy.tech/project/b4n1-notary)
[![npm](https://img.shields.io/npm/v/b4n1-notary.svg)](https://www.npmjs.com/package/b4n1-notary)
[![npm downloads](https://img.shields.io/npm/dm/b4n1-notary.svg)](https://www.npmjs.com/package/b4n1-notary)
[![NuGet](https://img.shields.io/nuget/v/B4n1.Notary.svg)](https://www.nuget.org/packages/B4n1.Notary)
[![NuGet downloads](https://img.shields.io/nuget/dt/B4n1.Notary.svg)](https://www.nuget.org/packages/B4n1.Notary)
[![RubyGems](https://img.shields.io/gem/v/b4n1-notary.svg)](https://rubygems.org/gems/b4n1-notary)
[![Packagist](https://img.shields.io/packagist/v/b4n1/b4n1-notary.svg)](https://packagist.org/packages/b4n1/b4n1-notary)
[![Go Reference](https://pkg.go.dev/badge/github.com/B4N1-com/b4n1-notary/sdks/go.svg)](https://pkg.go.dev/github.com/B4N1-com/b4n1-notary/sdks/go)

> **📖 完全なマニュアル — [b4n1-com.github.io/b4n1-notary](https://b4n1-com.github.io/b4n1-notary/)**

**SDK 言語:** Python · JavaScript · Java · C# · Ruby · PHP · Go · [b4n1ラング](https://b4n1.com/en/products/lang/) — 1 つのネイティブ コア上の薄いラッパー、さらに b4n1lang、呼び出し用の独自のコンパイル言語 B4N1 能力を直接的に。

[Manual](../docs/src/SUMMARY.md) · [Español](README.es.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Português](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

</div>

---

b4n1-notary プロジェクトを **1 つのマークル ルート**に封印し、ポータブルなファイルを書き込みます
証拠ファイル。後で確認するか、クライアントに渡すと、答えは次のようになります。
単一行: `✅ VERIFIED`、または一致しなくなった最初のファイル。

## なぜそれが重要なのか

バージョン管理は変更内容を記録します。 **正確にあなたが何をしたかは記録されません
特定の日に配信**: タグは移動でき、アーカイブは再圧縮できます。
すべてのファイルのタイムスタンプ付きのマークル ルートは、
それを作った人を信頼するかどうかにかかっています。

## インストール

| 言語 | 指示 |
|---|---|
| Python | `pip install b4n1-notary` |
| JavaScript | `npm install b4n1-notary` |
| Java | `com.b4n1:b4n1-notary` — まだ公開されていません Maven 中央 |
| .NET | `dotnet add package B4n1.Notary` |
| Ruby | `gem install b4n1-notary` |
| PHP | `composer require b4n1/b4n1-notary` |
| Go | `go get github.com/B4N1-com/b4n1-notary/sdks/go` |

パッケージは薄いラッパーです。最初の使用時に、プリコンパイルされたパッケージがダウンロードされます。
プラットフォーム用のエンジン (Linux、 macOS、 Windows）から GitHub リリースして
それを照らし合わせて検証する `SHA256SUMS`。コンパイラは必要なく、何もありません
それ以外はインストールします。

## できること

- **木に封印**: `stamp` ファイル数、マークルルート、および
  証明の道。
- **後で確認**: `verify` ルートを再計算し、不一致がある場合は名前を付けます。
- ビットコインの**アンカー**: `verify-ots --check-calendar` を検査します
  OpenTimestamps 終了コードが入力されたレシート。
- **監査履歴**: `history` すでに封印されているすべての証拠をリストします。

## クイックスタート

```text
$ b4n1-notary stamp --path ./release --identity "team"
🦀 Sealed 214 file(s) · Merkle root: 9f2c…c41a
✅ Authorship sealed in: ./release/.b4n1/proofs/1730….b4n1-proof

$ b4n1-notary verify --path ./release --proof ./release/.b4n1/proofs/1730….b4n1-proof
✅ VERIFIED: Content matches authorship seal.
```

## ドキュメント

完全なマニュアルは [`docs/`](../docs/src/SUMMARY.md): クイックスタート、
証明フォーマット、 OpenTimestamps アンカリング、コマンドリファレンス、および 7
SDK。オフラインでもパッケージの隣で動作します。

## ポスト量子姿勢

すべてのシールは **ハイブリッド** キー - Ed25519 **および** ML-DSA (FIPS 204) で署名されます。
— そして検証には**両方**の署名が必要です。一方のスキームを突破するだけでも可能です。
証拠を開かないでください。トラフィックが密閉されたトランスポート上を移動する様子を目撃すると、
**ML-KEM** (FIPS 203) をセッションに接続し、ルートは独立した機関によって証明できます。
証人（`N of M`）、ビットコインアンカーをベルトとして使用します。

## ライセンス

の SDK ラッパーは Business Source License 1.1 です — [ を参照してください。`LICENSE`](../LICENSE)。
すべてのバイナリは独自の [`EULA.txt`](../EULA.txt)。第三者
注意: [`THIRD-PARTY-NOTICES.txt`](../THIRD-PARTY-NOTICES.txt)。

