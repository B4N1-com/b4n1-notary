<p align="center">
  <img src="https://raw.githubusercontent.com/B4N1-com/b4n1-notary/master/b4n1notary_presentation.png" alt="B4N1 Notary — Prove what you delivered, and when." width="100%">
</p>

<div align="center">

# b4n1-notary

[English](../README.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

**Подтвердите, что вы выполнили и когда.**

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

> **📖 Полное руководство — [b4n1-com.github.io/b4n1-notary](https://b4n1-com.github.io/b4n1-notary/)**

**SDK языки:** Python · JavaScript · Java · C# · Ruby · PHP · Go · [b4n1язык](https://b4n1.com/en/products/lang/) — тонкие обертки над одним родным ядром, плюс b4n1lang, наш собственный компилируемый язык для вызова B4N1 возможности напрямую.

[Manual](../docs/src/SUMMARY.md) · [Español](README.es.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Português](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

</div>

---

b4n1-notary запечатывает проект в **один корень Меркла** и записывает переносимый
файл доказательства. Проверьте это позже — или передайте клиенту — и ответ будет
одна строка: `✅ VERIFIED`, или первый файл, который больше не соответствует.

## Почему это важно

Контроль версий записывает, что изменилось. Он не записывает**что именно вы
доставка в определенный день**: тег можно переместить, а архив можно повторно заархивировать.
Корень Меркла для каждого файла с отметкой времени является доказательством, которое не
зависит от доверия к человеку, который его произвел.

## Установить

| Язык | Команда |
|---|---|
| Python | `pip install b4n1-notary` |
| JavaScript | `npm install b4n1-notary` |
| Java | `com.b4n1:b4n1-notary` — еще не опубликовано Maven Центральный |
| .NET | `dotnet add package B4n1.Notary` |
| Ruby | `gem install b4n1-notary` |
| PHP | `composer require b4n1/b4n1-notary` |
| Go | `go get github.com/B4N1-com/b4n1-notary/sdks/go` |

Пакеты представляют собой тонкие обертки: при первом использовании они загружают предварительно скомпилированный
движок для вашей платформы(Linux, macOS, Windows) от  GitHub выпуск и
проверить его на соответствие `SHA256SUMS`. Никакой компилятор не нужен, и нет ничего
еще установить.

## Что вы можете сделать

- **Запечатать** дерево: `stamp` печатает количество файлов, корень Меркла и
  путь доказательства.
- **Подтвердите** позже: `verify` пересчитывает корень и называет любое несоответствие.
- **Якорь** в биткойнах: `verify-ots --check-calendar` проверяет
  OpenTimestamps квитанция с напечатанными кодами выхода.
- **История аудита**: `history` перечисляет все уже запечатанные доказательства.

## Быстрый старт

```text
$ b4n1-notary stamp --path ./release --identity "team"
🦀 Sealed 214 file(s) · Merkle root: 9f2c…c41a
✅ Authorship sealed in: ./release/.b4n1/proofs/1730….b4n1-proof

$ b4n1-notary verify --path ./release --proof ./release/.b4n1/proofs/1730….b4n1-proof
✅ VERIFIED: Content matches authorship seal.
```

## Документация

Полное руководство находится в [`docs/`](../docs/src/SUMMARY.md): быстрый старт,
формат доказательства, OpenTimestamps привязка, ссылка на команду и семь
SDK. Работает оффлайн, рядом с пакетами.

## Постквантовая поза

Каждая печать подписана **гибридным** ключом — Ed25519 **и** ML-DSA (FIPS 204).
— а проверка требует **обеих** подписей: взлом одной схемы достаточно
не открывайте доказательство. Свидетели перемещаются в опечатанном транспорте, что добавляет
**ML-KEM** (FIPS 203) для сеанса, а корень может быть подтвержден независимым
свидетели (`N of M`), с биткойн-якорем в качестве пояса.

## Лицензирование

 SDK оболочки — это лицензия Business Source License 1.1 — см. [`LICENSE`](../LICENSE).
Каждый двоичный файл распространяется со своим [`EULA.txt`](../EULA.txt). Третья сторона
уведомления: [`THIRD-PARTY-NOTICES.txt`](../THIRD-PARTY-NOTICES.txt).

