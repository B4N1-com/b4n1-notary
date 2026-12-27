<p align="center">
  <img src="https://raw.githubusercontent.com/B4N1-com/b4n1-notary/master/b4n1notary_presentation.png" alt="B4N1 Notary — Prove what you delivered, and when." width="100%">
</p>

<div align="center">

# b4n1-notary

[English](../README.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

**Demuestra lo que entregaste y cuándo.**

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

**SDK idiomas:** Python · JavaScript · Java · C# · Ruby · PHP · Go · [b4n1idioma](https://b4n1.com/en/products/lang/) — envoltorios finos sobre un núcleo nativo, además b4n1lang, nuestro propio lenguaje compilado para llamar B4N1 capacidades directamente.

[Manual](../docs/src/SUMMARY.md) · [Español](README.es.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Português](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

</div>

---

b4n1-notary sella un proyecto en **una raíz de Merkle** y escribe un archivo portátil
expediente de prueba. Verifíquelo más tarde, o entrégueselo a un cliente, y la respuesta será una
una sola línea: `✅ VERIFIED`, o el primer archivo que ya no coincide.

## Por qué es importante

El control de versiones registra lo que cambió. No registra **qué es exactamente lo que
entregado en un día determinado**: una etiqueta se puede mover y un archivo se puede volver a comprimir.
Una raíz de Merkle sobre cada archivo, con una marca de tiempo, es evidencia de que no
depende de confiar en la persona que lo produjo.

## Instalar

| Idioma | Dominio |
|---|---|
| Python | `pip install b4n1-notary` |
| JavaScript | `npm install b4n1-notary` |
| Java | `com.b4n1:b4n1-notary` — aún no publicado el Maven Central |
| .NET | `dotnet add package B4n1.Notary` |
| Ruby | `gem install b4n1-notary` |
| PHP | `composer require b4n1/b4n1-notary` |
| Go | `go get github.com/B4N1-com/b4n1-notary/sdks/go` |

Los paquetes son envoltorios delgados: en el primer uso descargan el precompilado
motor para su plataforma (Linux, macOS, Windows) de la GitHub liberación y
verificarlo contra su `SHA256SUMS`. No se necesita ningún compilador y no hay nada
más para instalar.

## que puedes hacer

- **Sella** un árbol: `stamp` imprime el recuento de archivos, la raíz de Merkle y el
  camino de prueba.
- **Verificar** más tarde: `verify` Vuelve a calcular la raíz y nombra cualquier discrepancia.
- **Ancla** en Bitcoin: `verify-ots --check-calendar` inspecciona el
  OpenTimestamps recibo, con códigos de salida escritos.
- **Historial de auditoría**: `history` enumera todas las pruebas ya selladas.

## Inicio rápido

```text
$ b4n1-notary stamp --path ./release --identity "team"
🦀 Sealed 214 file(s) · Merkle root: 9f2c…c41a
✅ Authorship sealed in: ./release/.b4n1/proofs/1730….b4n1-proof

$ b4n1-notary verify --path ./release --proof ./release/.b4n1/proofs/1730….b4n1-proof
✅ VERIFIED: Content matches authorship seal.
```

## Documentación

El manual completo se encuentra en [`docs/`](../docs/src/SUMMARY.md): inicio rápido, el
formato de prueba, OpenTimestamps anclaje, la referencia de mando y los siete
SDK. Funciona sin conexión, al lado de los paquetes.

## Postura postcuántica

Cada sello está firmado con una clave **híbrida**: Ed25519 **y** ML-DSA (FIPS 204)
— y la verificación requiere **ambas** firmas: romper un esquema por sí solo lo hace
No abrir una prueba. El tráfico de testigos circula sobre un transporte sellado que añade
**ML-KEM** (FIPS 203) a la sesión, y una raíz puede ser certificada por independientes
testigos (`N of M`), con el ancla de Bitcoin como cinturón.

## Licencias

El SDK los envoltorios son Business Source License 1.1; consulte [`LICENSE`](../LICENSE).
Cada binario se distribuye con su propio [`EULA.txt`](../EULA.txt). Tercero
avisos: [`THIRD-PARTY-NOTICES.txt`](../THIRD-PARTY-NOTICES.txt).

