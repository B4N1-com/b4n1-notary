<p align="center">
  <img src="https://raw.githubusercontent.com/B4N1-com/b4n1-notary/master/b4n1notary_presentation.png" alt="B4N1 Notary — Prove what you delivered, and when." width="100%">
</p>

<div align="center">

# b4n1-notary

[English](../README.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

**证明您交付了什么以及何时交付。**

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

> **📖 完整手册 — [b4n1-com.github.io/b4n1-notary](https://b4n1-com.github.io/b4n1-notary/)**

**SDK 语言：** Python · JavaScript · Java · C# · Ruby · PHP · Go · [b4n1郎](https://b4n1.com/en/products/lang/) — 一个原生核心上的薄包装，加上 b4n1lang，我们自己编译的调用语言 B4N1 直接能力。

[Manual](../docs/src/SUMMARY.md) · [Español](README.es.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Português](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

</div>

---

b4n1-notary 将项目密封到 **一个 ​​Merkle 根** 并编写一个可移植的
证明文件。稍后验证——或者将其交给客户——答案是
单线： `✅ VERIFIED`，或第一个不再匹配的文件。

## 为什么这很重要

版本控制记录更改的内容。它不记录**您到底是什么
在指定日期交付**：标签可以移动并且存档可以重新压缩。
每个文件的 Merkle 根（带有时间戳）是不存在的证据
取决于对生产它的人的信任。

## 安装

| 语言 | 命令 |
|---|---|
| Python | `pip install b4n1-notary` |
| JavaScript | `npm install b4n1-notary` |
| Java | `com.b4n1:b4n1-notary` — 尚未发布于 Maven 中央 |
| .NET | `dotnet add package B4n1.Notary` |
| Ruby | `gem install b4n1-notary` |
| PHP | `composer require b4n1/b4n1-notary` |
| Go | `go get github.com/B4N1-com/b4n1-notary/sdks/go` |

这些软件包是薄包装：第一次使用时，它们会下载预编译的
适合您平台的引擎（Linux, macOS, Windows）从 GitHub 释放和
对照其验证它 `SHA256SUMS`。不需要编译器，什么都没有
否则要安装。

## 你能做什么

- **密封**一棵树： `stamp` 打印文件计数、Merkle 根和
  证明路径。
- **稍后验证**： `verify` 重新计算根并命名任何不匹配的地方。
- 比特币中的**锚点**： `verify-ots --check-calendar` 检查
  OpenTimestamps 收据，带有输入的退出代码。
- **审核历史**： `history` 列出所有已经密封的证据。

## 快速启动

```text
$ b4n1-notary stamp --path ./release --identity "team"
🦀 Sealed 214 file(s) · Merkle root: 9f2c…c41a
✅ Authorship sealed in: ./release/.b4n1/proofs/1730….b4n1-proof

$ b4n1-notary verify --path ./release --proof ./release/.b4n1/proofs/1730….b4n1-proof
✅ VERIFIED: Content matches authorship seal.
```

## 文档

完整的手册位于[`docs/`](../docs/src/SUMMARY.md): 快速启动，
证明格式， OpenTimestamps 锚定、命令参考和七个
SDK。它可以在包旁边离线工作。

## 后量子姿势

每个印章均使用**混合**密钥进行签名 - Ed25519 **和** ML-DSA (FIPS 204)
- 验证需要**两个**签名：单独破坏一个方案就可以
不开证明。见证流量通过密封传输传输，增加了
**ML-KEM** (FIPS 203) 到会话，并且根可以由独立的人证明
证人（`N of M`），以比特币锚作为腰带。

## 许可

这 SDK 包装器是商业源许可证 1.1 — 请参阅 [`LICENSE`](../LICENSE)。
每个二进制文件都有自己的[`EULA.txt`](../EULA.txt)。第三者
通知：[`THIRD-PARTY-NOTICES.txt`](../THIRD-PARTY-NOTICES.txt)。

