<p align="center">
  <img src="https://raw.githubusercontent.com/B4N1-com/b4n1-notary/master/b4n1notary_presentation.png" alt="B4N1 Notary — Prove what you delivered, and when." width="100%">
</p>

<div align="center">

# b4n1-notary

[English](../README.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

**제공한 내용과 시기를 입증하세요.**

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

> **📖 전체 매뉴얼 — [b4n1-com.github.io/b4n1-notary](https://b4n1-com.github.io/b4n1-notary/)**

**SDK 언어:** Python · JavaScript · Java · C# · Ruby · PHP · Go · [b4n1랭](https://b4n1.com/en/products/lang/) — 하나의 기본 코어에 대한 얇은 래퍼 b4n1lang, 호출을 위해 우리가 직접 컴파일한 언어 B4N1 직접적으로 능력을 발휘합니다.

[Manual](../docs/src/SUMMARY.md) · [Español](README.es.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Português](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

</div>

---

b4n1-notary 프로젝트를 **하나의 Merkle 루트**에 봉인하고 이식 가능한 루트를 작성합니다.
증거 파일. 나중에 확인하거나 고객에게 건네주면 대답은 다음과 같습니다.
한 줄: `✅ VERIFIED`또는 더 이상 일치하지 않는 첫 번째 파일입니다.

## 왜 중요한가요?

버전 관리는 변경된 내용을 기록합니다. **정확히 당신이 무엇인지 기록하지 않습니다
지정된 날짜에 배송**: 태그를 이동할 수 있고 아카이브를 다시 압축할 수 있습니다.
타임스탬프가 있는 모든 파일에 대한 머클 루트는 그렇지 않다는 증거입니다.
만든 사람의 신뢰에 달려있습니다.

## 설치하다

| 언어 | 명령 |
|---|---|
| Python | `pip install b4n1-notary` |
| JavaScript | `npm install b4n1-notary` |
| Java | `com.b4n1:b4n1-notary` — 아직 게시되지 않았습니다. Maven 본부 |
| .NET | `dotnet add package B4n1.Notary` |
| Ruby | `gem install b4n1-notary` |
| PHP | `composer require b4n1/b4n1-notary` |
| Go | `go get github.com/B4N1-com/b4n1-notary/sdks/go` |

패키지는 얇은 래퍼입니다. 처음 사용할 때 미리 컴파일된 패키지를 다운로드합니다.
귀하의 플랫폼에 맞는 엔진(Linux, macOS, Windows) 에서 GitHub 릴리스 및
그것과 대조하여 검증하라 `SHA256SUMS`. 컴파일러가 필요하지 않으며 아무것도 없습니다.
그 밖에 설치합니다.

## 당신이 할 수 있는 일

- **나무 봉인**: `stamp` 파일 수, Merkle 루트 및
  증명 경로.
- 나중에 **확인**: `verify` 루트를 다시 계산하고 불일치 이름을 지정합니다.
- 비트코인의 **앵커**: `verify-ots --check-calendar` 검사한다
  OpenTimestamps 종료 코드가 입력된 영수증.
- **감사 내역**: `history` 이미 봉인된 모든 증거를 나열합니다.

## 빠른 시작

```text
$ b4n1-notary stamp --path ./release --identity "team"
🦀 Sealed 214 file(s) · Merkle root: 9f2c…c41a
✅ Authorship sealed in: ./release/.b4n1/proofs/1730….b4n1-proof

$ b4n1-notary verify --path ./release --proof ./release/.b4n1/proofs/1730….b4n1-proof
✅ VERIFIED: Content matches authorship seal.
```

## 선적 서류 비치

전체 매뉴얼은 [`docs/`](../docs/src/SUMMARY.md): 빠른 시작,
증명 형식, OpenTimestamps 앵커링, 명령 참조 및 7개
SDK. 패키지 옆에서 오프라인으로 작동합니다.

## 포스트 양자 자세

모든 씰은 **하이브리드** 키 — Ed25519 **및** ML-DSA(FIPS 204)로 서명됩니다.
— 그리고 확인에는 **두 가지** 서명이 모두 필요합니다. 하나의 체계만 위반하면 됩니다.
증거를 열지 마세요. 증인 트래픽은 다음과 같은 봉인된 운송 수단을 통해 이동합니다.
**ML-KEM**(FIPS 203)을 세션에 추가하고 루트는 독립적으로 증명될 ​​수 있습니다.
증인 (`N of M`), 비트코인 ​​앵커를 벨트로 사용합니다.

## 라이선스

그만큼 SDK 래퍼는 Business Source License 1.1입니다. [`LICENSE`](../LICENSE).
모든 바이너리는 자체 [`EULA.txt`](../EULA.txt). 제3자
주의사항: [`THIRD-PARTY-NOTICES.txt`](../THIRD-PARTY-NOTICES.txt).

