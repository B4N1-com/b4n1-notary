<p align="center">
  <img src="https://raw.githubusercontent.com/B4N1-com/b4n1-notary/master/b4n1notary_presentation.png" alt="B4N1 Notary — Prove what you delivered, and when." width="100%">
</p>

<div align="center">

# b4n1-notary

[English](../README.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

**Prouvez ce que vous avez livré et quand.**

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

> **📖 Manuel complet — [b4n1-com.github.io/b4n1-notary](https://b4n1-com.github.io/b4n1-notary/)**

**SDK langues :** Python · JavaScript · Java · C# · Ruby · PHP · Go · [b4n1langue](https://b4n1.com/en/products/lang/) — de fines enveloppes sur un noyau natif, plus b4n1lang, notre propre langage compilé pour appeler B4N1 capacités directement.

[Manual](../docs/src/SUMMARY.md) · [Español](README.es.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Português](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

</div>

---

b4n1-notary scelle un projet dans **une racine Merkle** et écrit un fichier portable
dossier de preuve. Vérifiez-le plus tard – ou remettez-le à un client – ​​et la réponse est une
une seule ligne : `✅ VERIFIED`, ou le premier fichier qui ne correspond plus.

## Pourquoi c'est important

Le contrôle de version enregistre ce qui a changé. Il n'enregistre pas **ce que vous exactement
livré un jour donné** : un tag peut bouger et une archive peut être re-zippée.
Une racine Merkle sur chaque fichier, avec un horodatage, est une preuve qui ne le fait pas.
dépend de la confiance dans la personne qui l'a produit.

## Installer

| Langue | Commande |
|---|---|
| Python | `pip install b4n1-notary` |
| JavaScript | `npm install b4n1-notary` |
| Java | `com.b4n1:b4n1-notary` — pas encore publié le Maven Central |
| .NET | `dotnet add package B4n1.Notary` |
| Ruby | `gem install b4n1-notary` |
| PHP | `composer require b4n1/b4n1-notary` |
| Go | `go get github.com/B4N1-com/b4n1-notary/sdks/go` |

Les paquets sont de fins wrappers : lors de la première utilisation, ils téléchargent le fichier précompilé.
moteur pour votre plateforme (Linux, macOS, Windows) de la GitHub libération et
vérifiez-le par rapport à son `SHA256SUMS`. Aucun compilateur n'est nécessaire et il n'y a rien
autre chose à installer.

## Ce que tu peux faire

- **Sceller** un arbre : `stamp` imprime le nombre de fichiers, la racine Merkle et le
  chemin de preuve.
- **Vérifiez** plus tard : `verify` recalcule la racine et nomme toute incompatibilité.
- **Ancre** dans Bitcoin : `verify-ots --check-calendar` inspecte le
  OpenTimestamps reçu, avec les codes de sortie tapés.
- **Historique d'audit** : `history` répertorie toutes les preuves déjà scellées.

## Démarrage rapide

```text
$ b4n1-notary stamp --path ./release --identity "team"
🦀 Sealed 214 file(s) · Merkle root: 9f2c…c41a
✅ Authorship sealed in: ./release/.b4n1/proofs/1730….b4n1-proof

$ b4n1-notary verify --path ./release --proof ./release/.b4n1/proofs/1730….b4n1-proof
✅ VERIFIED: Content matches authorship seal.
```

## Documentation

Le manuel complet se trouve dans [`docs/`](../docs/src/SUMMARY.md): démarrage rapide, le
format de preuve, OpenTimestamps l'ancrage, la référence de commande et les sept
SDK. Cela fonctionne hors ligne, à côté des packages.

## Posture post-quantique

Chaque sceau est signé avec une clé **hybride** — Ed25519 **et** ML-DSA (FIPS 204)
- et la vérification nécessite les **deux** signatures : briser un seul schéma suffit
pas ouvrir une preuve. Le trafic des témoins circule sur un transport scellé qui ajoute
**ML-KEM** (FIPS 203) à la session, et une racine peut être attestée par un
témoins (`N of M`), avec l’ancre Bitcoin comme ceinture.

## Licence

Le SDK les wrappers sont Business Source License 1.1 - voir [`LICENSE`](../LICENSE).
Chaque binaire est distribué avec son propre [`EULA.txt`](../EULA.txt). Tierce personne
remarques : [`THIRD-PARTY-NOTICES.txt`](../THIRD-PARTY-NOTICES.txt).

