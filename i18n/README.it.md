<p align="center">
  <img src="https://raw.githubusercontent.com/B4N1-com/b4n1-notary/master/b4n1notary_presentation.png" alt="B4N1 Notary — Prove what you delivered, and when." width="100%">
</p>

<div align="center">

# b4n1-notary

[English](../README.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

**Dimostra cosa hai consegnato e quando.**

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

> **📖 Manuale completo — [b4n1-com.github.io/b4n1-notary](https://b4n1-com.github.io/b4n1-notary/)**

**SDK lingue:** Python · JavaScript · Java · C# · Ruby · PHP · Go · [b4n1lang](https://b4n1.com/en/products/lang/) - involucri sottili su un nucleo nativo, inoltre b4n1lang, il nostro linguaggio compilato per le chiamate B4N1 capacità direttamente.

[Manual](../docs/src/SUMMARY.md) · [Español](README.es.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Português](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

</div>

---

b4n1-notary sigilla un progetto in **una radice Merkle** e scrive un file portabile
file di prova. Verificalo in un secondo momento o consegnalo a un cliente e la risposta è a
riga singola: `✅ VERIFIED`o il primo file che non corrisponde più.

## Perché è importante

Il controllo della versione registra ciò che è cambiato. Non registra **cosa esattamente tu
consegnato in un determinato giorno**: un tag può essere spostato e un archivio può essere rezippato.
Una radice Merkle su ogni file, con un timestamp, è la prova che non è così
dipendono dalla fiducia nella persona che lo ha prodotto.

## Installare

| Lingua | Comando |
|---|---|
| Python | `pip install b4n1-notary` |
| JavaScript | `npm install b4n1-notary` |
| Java | `com.b4n1:b4n1-notary` - non ancora pubblicato il Maven Centrale |
| .NET | `dotnet add package B4n1.Notary` |
| Ruby | `gem install b4n1-notary` |
| PHP | `composer require b4n1/b4n1-notary` |
| Go | `go get github.com/B4N1-com/b4n1-notary/sdks/go` |

I pacchetti sono degli involucri sottili: al primo utilizzo scaricano il file precompilato
motore per la tua piattaforma (Linux, macOS, Windows) da GitHub rilasciare e
verificarlo rispetto al suo `SHA256SUMS`. Non è necessario alcun compilatore e non c'è nulla
altro da installare.

## Cosa puoi fare

- **Sigillare** un albero: `stamp` stampa il conteggio dei file, la radice Merkle e il file
  percorso di prova.
- **Verifica** più tardi: `verify` ricalcola la radice e nomina eventuali discrepanze.
- **Ancora** in Bitcoin: `verify-ots --check-calendar` ispeziona il
  OpenTimestamps ricevuta, con codici di uscita digitati.
- **Cronologia degli audit**: `history` elenca tutte le prove già sigillate.

## Avvio rapido

```text
$ b4n1-notary stamp --path ./release --identity "team"
🦀 Sealed 214 file(s) · Merkle root: 9f2c…c41a
✅ Authorship sealed in: ./release/.b4n1/proofs/1730….b4n1-proof

$ b4n1-notary verify --path ./release --proof ./release/.b4n1/proofs/1730….b4n1-proof
✅ VERIFIED: Content matches authorship seal.
```

## Documentazione

Il manuale completo si trova in [`docs/`](../docs/src/SUMMARY.md): avvio veloce, il
formato prova, OpenTimestamps ancoraggio, il riferimento al comando e il sette
SDK. Funziona offline, accanto ai pacchetti.

## Postura post-quantistica

Ogni sigillo è firmato con una chiave **ibrida** — Ed25519 **e** ML-DSA (FIPS 204)
- e la verifica richiede **entrambe** le firme: basta infrangere uno schema
non aprire una prova. Il traffico testimone viaggia su un trasporto sigillato che aggiunge
**ML-KEM** (FIPS 203) alla sessione e la radice può essere attestata da autorità indipendenti
testimoni (`N of M`), con l'ancora Bitcoin come cintura.

## Licenza

IL SDK i wrapper sono la licenza Business Source 1.1: vedere [`LICENSE`](../LICENSE).
Ogni binario è distribuito con il proprio [`EULA.txt`](../EULA.txt). Terzo
avvisi: [`THIRD-PARTY-NOTICES.txt`](../THIRD-PARTY-NOTICES.txt).

