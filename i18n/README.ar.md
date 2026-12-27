<p align="center">
  <img src="https://raw.githubusercontent.com/B4N1-com/b4n1-notary/master/b4n1notary_presentation.png" alt="B4N1 Notary — Prove what you delivered, and when." width="100%">
</p>

<div align="center">

# b4n1-notary

[English](../README.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

**أثبت ما قمت بتسليمه ومتى.**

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

> **📖 الدليل كاملاً — [b4n1-com.github.io/b4n1-notary](https://b4n1-com.github.io/b4n1-notary/)**

**SDK اللغات:** Python · JavaScript · Java · C# · Ruby · PHP · Go · [b4n1لانج](https://b4n1.com/en/products/lang/) — أغلفة رقيقة فوق قلب أصلي واحد، بالإضافة إلى ذلك b4n1lang، لغتنا المجمعة للاتصال B4N1 القدرات مباشرة.

[Manual](../docs/src/SUMMARY.md) · [Español](README.es.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Português](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

</div>

---

b4n1-notary يختم المشروع في ** جذر Merkle واحد ** ويكتب ملفًا محمولًا
ملف الإثبات. تحقق منه لاحقًا - أو سلمه إلى العميل - والإجابة هي أ
سطر واحد: `✅ VERIFIED`، أو الملف الأول الذي لم يعد مطابقًا.

## لماذا يهم

يسجل التحكم في الإصدار ما تغير. لا يسجل ** ما أنت بالضبط
يتم تسليمها في يوم معين**: يمكن نقل العلامة وإعادة ضغط الأرشيف.
إن وجود جذر Merkle فوق كل ملف، مع طابع زمني، هو دليل على عدم وجود ذلك
تعتمد على الثقة بالشخص الذي أنتجها.

## ثَبَّتَ

| لغة | يأمر |
|---|---|
| Python | `pip install b4n1-notary` |
| JavaScript | `npm install b4n1-notary` |
| Java | `com.b4n1:b4n1-notary` - لم ينشر بعد Maven المركزية |
| .NET | `dotnet add package B4n1.Notary` |
| Ruby | `gem install b4n1-notary` |
| PHP | `composer require b4n1/b4n1-notary` |
| Go | `go get github.com/B4N1-com/b4n1-notary/sdks/go` |

الحزم عبارة عن أغلفة رفيعة: عند الاستخدام لأول مرة تقوم بتنزيل الملف المترجم مسبقًا
محرك لمنصتك (Linux, macOS, Windows) من GitHub الافراج و
التحقق من ذلك ضدها `SHA256SUMS`. ليس هناك حاجة إلى مترجم، وليس هناك شيء
آخر لتثبيت.

## ما يمكنك القيام به

- **ختم** شجرة: `stamp` يطبع عدد الملفات وجذر Merkle وملف
  مسار الإثبات.
- **التحقق** لاحقًا: `verify` يعيد حساب الجذر ويسمي أي عدم تطابق.
- **المرساة** في البيتكوين: `verify-ots --check-calendar` يتفقد
  OpenTimestamps إيصال، مع رموز الخروج المكتوبة.
- **سجل التدقيق**: `history` يسرد كل دليل مختوم بالفعل.

## بداية سريعة

```text
$ b4n1-notary stamp --path ./release --identity "team"
🦀 Sealed 214 file(s) · Merkle root: 9f2c…c41a
✅ Authorship sealed in: ./release/.b4n1/proofs/1730….b4n1-proof

$ b4n1-notary verify --path ./release --proof ./release/.b4n1/proofs/1730….b4n1-proof
✅ VERIFIED: Content matches authorship seal.
```

## التوثيق

الدليل الكامل موجود في [`docs/`](../docs/src/SUMMARY.md): بداية سريعة، و
صيغة إثبات، OpenTimestamps الترسيخ ومرجع الأمر والسبعة
أدوات تطوير البرامج (SDKs). إنه يعمل دون اتصال بالإنترنت بجانب الحزم.

## وضعية ما بعد الكم

يتم توقيع كل ختم باستخدام مفتاح **مختلط** — Ed25519 **و** ML-DSA (FIPS 204)
- والتحقق يتطلب التوقيعين **كلاهما**: كسر مخطط واحد وحده يكفي
لا تفتح برهاناً تضيف حركة المرور الشاهدة عبر وسيلة نقل مختومة
**ML-KEM** (FIPS 203) للجلسة، ويمكن التصديق على الجذر من قبل مستقلين
شهود (`N of M`)، مع مرساة البيتكوين كحزام.

## الترخيص

ال SDK الأغلفة هي ترخيص Business Source 1.1 — راجع [`LICENSE`](../LICENSE).
يتم توزيع كل ثنائي مع [`EULA.txt`](../EULA.txt). طرف ثالث
إشعارات: [`THIRD-PARTY-NOTICES.txt`](../THIRD-PARTY-NOTICES.txt).

