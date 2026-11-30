a92af71d-2013-4eb7-82c6-9f0c3714a648
# b4n1-公証人

[![License](https://img.shields.io/badge/license-BUSL--1.1-blue.svg)](LICENSE)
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

何をいつ納品したかを証明します。

b4n1-notary は、プロジェクトを 1 つのマークル ルートに封印し、移植可能な証明ファイルを書き込みます。後で検証するか、クライアントに渡すと、答えは検証済み、または一致しなくなった最初のファイルという 1 行になります。

## なぜそれが重要なのか

バージョン管理は変更内容を記録します。特定の日に何を配信したかは正確には記録されません。タグが移動したり、アーカイブが再圧縮されたりする可能性があります。すべてのファイルに対するタイムスタンプ付きのマークル ルートは、ファイルを作成した人の信頼に依存しない証拠です。

## インストール

- Python: pip install b4n1-notary
- JavaScript: npm install b4n1-notary
- Java: com.b4n1:b4n1-notary:0.2.0
- .NET: dotnet パッケージ B4n1.Notary を追加
- Ruby: gem install b4n1-notary
- PHP: コンポーザーには b4n1/b4n1-notary が必要です
- 移動: github.com/B4N1-com/b4n1-notary/sdks/go を取得します。

すべてのパッケージには、Linux、macOS、および Windows 用のプリコンパイルされたバイナリが含まれています。コンパイラは必要なく、他にインストールするものは何もありません。

## あなたにできること

- ツリーをシールする: スタンプはファイル数、マークル ルート、証明パスを印刷します。
- 後で検証する: 検証では、ルートが再計算され、不一致があれば名前が付けられます。
- ビットコインのアンカー: verify-ots は、入力された終了コードを使用して OpenTimestamps のレシートをチェックします。
- 監査履歴: 履歴には、すでに封印されたすべての証拠がリストされます。

## ライセンス

SDK ラッパーは Business Source License 1.1 です。すべてのバイナリは独自の EULA とともに配布されます。
