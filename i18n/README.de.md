<p align="center">
  <img src="https://raw.githubusercontent.com/B4N1-com/b4n1-notary/master/b4n1notary_presentation.png" alt="B4N1 Notary — Prove what you delivered, and when." width="100%">
</p>

<div align="center">

# b4n1-notary

[English](../README.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

**Beweisen Sie, was Sie wann geliefert haben.**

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

> **📖 Vollständiges Handbuch — [b4n1-com.github.io/b4n1-notary](https://b4n1-com.github.io/b4n1-notary/)**

**SDK Sprachen:** Python · JavaScript · Java · C# · Ruby · PHP · Go · [b4n1lang](https://b4n1.com/en/products/lang/) – dünne Wrapper über einem nativen Kern, plus b4n1lang, unsere eigene kompilierte Sprache zum Aufrufen B4N1 Fähigkeiten direkt.

[Manual](../docs/src/SUMMARY.md) · [Español](README.es.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Português](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

</div>

---

b4n1-notary versiegelt ein Projekt in **einem Merkle-Root** und schreibt ein Portable
Proof-Datei. Überprüfen Sie es später – oder geben Sie es einem Kunden – und die Antwort lautet: a
einzelne Zeile: `✅ VERIFIED`oder die erste Datei, die nicht mehr übereinstimmt.

## Warum es wichtig ist

Die Versionskontrolle zeichnet auf, was sich geändert hat. Es wird nicht aufgezeichnet, was genau Sie sind
Zustellung an einem bestimmten Tag**: Ein Tag kann verschoben und ein Archiv erneut komprimiert werden.
Ein Merkle-Wurzel über jede Datei mit einem Zeitstempel ist ein Beweis dafür, dass dies nicht der Fall ist
verlassen Sie sich darauf, der Person zu vertrauen, die es erstellt hat.

## Installieren

| Sprache | Befehl |
|---|---|
| Python | `pip install b4n1-notary` |
| JavaScript | `npm install b4n1-notary` |
| Java | `com.b4n1:b4n1-notary` – noch nicht veröffentlicht am Maven Zentral |
| .NET | `dotnet add package B4n1.Notary` |
| Ruby | `gem install b4n1-notary` |
| PHP | `composer require b4n1/b4n1-notary` |
| Go | `go get github.com/B4N1-com/b4n1-notary/sdks/go` |

Die Pakete sind dünne Wrapper: Bei der ersten Verwendung laden sie die vorkompilierte Version herunter
Engine für Ihre Plattform (Linux, macOS, Windows) aus dem GitHub Freigabe und
verifizieren Sie es anhand seiner `SHA256SUMS`. Es ist kein Compiler erforderlich und es gibt nichts
sonst zu installieren.

## Was Sie tun können

- **Versiegeln** einen Baum: `stamp` gibt die Dateianzahl, den Merkle-Stamm und die aus
  Beweispfad.
- **Später überprüfen**: `verify` Berechnet die Wurzel neu und benennt etwaige Abweichungen.
- **Anker** in Bitcoin: `verify-ots --check-calendar` inspiziert die
  OpenTimestamps Quittung mit eingegebenen Exit-Codes.
- **Prüfungsverlauf**: `history` listet alle bereits versiegelten Beweise auf.

## Schnellstart

```text
$ b4n1-notary stamp --path ./release --identity "team"
🦀 Sealed 214 file(s) · Merkle root: 9f2c…c41a
✅ Authorship sealed in: ./release/.b4n1/proofs/1730….b4n1-proof

$ b4n1-notary verify --path ./release --proof ./release/.b4n1/proofs/1730….b4n1-proof
✅ VERIFIED: Content matches authorship seal.
```

## Dokumentation

Das vollständige Handbuch befindet sich in [`docs/`](../docs/src/SUMMARY.md): Schnellstart, der
Proof-Format, OpenTimestamps Verankerung, die Befehlsreferenz und die Sieben
SDKs. Es funktioniert offline neben den Paketen.

## Post-Quanten-Haltung

Jedes Siegel ist mit einem **Hybrid**-Schlüssel signiert – Ed25519 **und** ML-DSA (FIPS 204)
– und die Verifizierung erfordert **beide** Signaturen: Das Brechen eines Schemas allein reicht aus
Öffnen Sie keinen Beweis. Der Zeugenverkehr läuft über einen versiegelten Transport, der hinzukommt
**ML-KEM** (FIPS 203) für die Sitzung, und ein Root kann von unabhängigen Personen attestiert werden
Zeugen (`N of M`), mit dem Bitcoin-Anker als Gürtel.

## Lizenzierung

Der SDK Wrapper unterliegen der Business Source License 1.1 – siehe [`LICENSE`](../LICENSE).
Jede Binärdatei wird mit ihrem eigenen [`EULA.txt`](../EULA.txt). Dritte Seite
Hinweise: [`THIRD-PARTY-NOTICES.txt`](../THIRD-PARTY-NOTICES.txt).

