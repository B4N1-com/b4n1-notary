<p align="center">
  <img src="https://raw.githubusercontent.com/B4N1-com/b4n1-notary/master/b4n1notary_presentation.png" alt="B4N1 Notary — Prove what you delivered, and when." width="100%">
</p>

<div align="center">

# b4n1-notary

[English](../README.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

**Prove o que você entregou e quando.**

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

> **📖 Manual completo — [b4n1-com.github.io/b4n1-notary](https://b4n1-com.github.io/b4n1-notary/)**

**SDK idiomas:** Python · JavaScript · Java · C# · Ruby · PHP · Go · [b4n1idioma](https://b4n1.com/en/products/lang/) — wrappers finos sobre um núcleo nativo, mais b4n1lang, nossa própria linguagem compilada para chamar B4N1 capacidades diretamente.

[Manual](../docs/src/SUMMARY.md) · [Español](README.es.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Português](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

</div>

---

b4n1-notary sela um projeto em **uma raiz Merkle** e escreve um portátil
arquivo de prova. Verifique mais tarde – ou entregue-o a um cliente – e a resposta será uma
linha única: `✅ VERIFIED`ou o primeiro arquivo que não corresponde mais.

## Por que isso importa

O controle de versão registra o que mudou. Ele não registra **o que exatamente você
entregue em um determinado dia**: uma tag pode ser movida e um arquivo pode ser compactado novamente.
Uma raiz Merkle sobre cada arquivo, com um carimbo de data e hora, é uma evidência de que não
dependem de confiar na pessoa que o produziu.

## Instalar

| Linguagem | Comando |
|---|---|
| Python | `pip install b4n1-notary` |
| JavaScript | `npm install b4n1-notary` |
| Java | `com.b4n1:b4n1-notary` - ainda não publicado em Maven Central |
| .NET | `dotnet add package B4n1.Notary` |
| Ruby | `gem install b4n1-notary` |
| PHP | `composer require b4n1/b4n1-notary` |
| Go | `go get github.com/B4N1-com/b4n1-notary/sdks/go` |

Os pacotes são thin wrappers: na primeira utilização eles baixam o pré-compilado
motor para sua plataforma (Linux, macOS, Windows) do GitHub liberar e
verificá-lo contra o seu `SHA256SUMS`. Nenhum compilador é necessário e não há nada
mais para instalar.

## O que você pode fazer

- **Selar** uma árvore: `stamp` imprime a contagem de arquivos, a raiz Merkle e o
  caminho de prova.
- **Verifique** mais tarde: `verify` recalcula a raiz e nomeia qualquer incompatibilidade.
- **Âncora** em Bitcoin: `verify-ots --check-calendar` inspeciona o
  OpenTimestamps recibo, com códigos de saída digitados.
- **Histórico de auditoria**: `history` lista todas as provas já seladas.

## Início rápido

```text
$ b4n1-notary stamp --path ./release --identity "team"
🦀 Sealed 214 file(s) · Merkle root: 9f2c…c41a
✅ Authorship sealed in: ./release/.b4n1/proofs/1730….b4n1-proof

$ b4n1-notary verify --path ./release --proof ./release/.b4n1/proofs/1730….b4n1-proof
✅ VERIFIED: Content matches authorship seal.
```

## Documentação

O manual completo está em [`docs/`](../docs/src/SUMMARY.md): início rápido, o
formato de prova, OpenTimestamps ancoragem, a referência de comando e os sete
SDKs. Funciona offline, próximo aos pacotes.

## Postura pós-quântica

Cada selo é assinado com uma chave **híbrida** — Ed25519 **e** ML-DSA (FIPS 204)
- e a verificação requer **ambas** assinaturas: quebrar um esquema sozinho faz
não abra uma prova. O tráfego de testemunhas passa por um transporte selado que acrescenta
**ML-KEM** (FIPS 203) à sessão, e uma raiz pode ser atestada por
testemunhas (`N of M`), com a âncora Bitcoin como cinto.

## Licenciamento

O SDK wrappers são Business Source License 1.1 - consulte [`LICENSE`](../LICENSE).
Cada binário é distribuído com seu próprio [`EULA.txt`](../EULA.txt). Terceiro
avisos: [`THIRD-PARTY-NOTICES.txt`](../THIRD-PARTY-NOTICES.txt).

