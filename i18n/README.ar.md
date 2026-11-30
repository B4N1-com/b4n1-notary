b2852080-b7aa-4baf-be03-fd5351622b58
# b4n1-كاتب العدل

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

أثبت ما قمت بتسليمه، ومتى.

يقوم كاتب العدل b4n1 بإغلاق المشروع في جذر Merkle واحد ويكتب ملف إثبات محمول. قم بالتحقق منه لاحقًا، أو سلمه إلى العميل، وستكون الإجابة في سطر واحد: تم التحقق منه، أو الملف الأول الذي لم يعد مطابقًا.

## لماذا يهم

يسجل التحكم في الإصدار ما تغير. ولا يسجل ما قمت بتسليمه بالضبط في يوم معين: يمكن نقل العلامة ويمكن إعادة ضغط الأرشيف. إن جذر Merkle الموجود على كل ملف، مع الطابع الزمني، هو دليل لا يعتمد على الثقة في الشخص الذي قام بإنتاجه.

## التثبيت

- بايثون: تثبيت النقطة b4n1-notary
- جافا سكريبت: تثبيت npm b4n1-notary
- جافا: com.b4n1:b4n1-كاتب العدل:0.2.0
- .NET: حزمة إضافة الدوت نت B4n1.Notary
- روبي: جوهرة تثبيت b4n1-كاتب العدل
- PHP: يتطلب الملحن b4n1/b4n1-notary
- اذهب: اذهب واحصل على github.com/B4N1-com/b4n1-notary/sdks/go

تحتوي كل حزمة على ثنائيات مجمعة مسبقًا لأنظمة التشغيل Linux وmacOS وWindows. ليست هناك حاجة إلى مترجم وليس هناك أي شيء آخر لتثبيته.

## ما يمكنك فعله

- ختم شجرة: يقوم الختم بطباعة عدد الملفات وجذر Merkle ومسار الإثبات.
- التحقق لاحقًا: يقوم التحقق بإعادة حساب الجذر وتسمية أي عدم تطابق.
- المرساة في Bitcoin: يتحقق Vere-ots من إيصال OpenTimestamps برموز الخروج المكتوبة.
- سجل التدقيق: يسرد التاريخ كل دليل مختوم بالفعل.

## الترخيص

مغلفات SDK هي Business Source License 1.1. يتم توزيع كل ثنائي مع اتفاقية ترخيص المستخدم النهائي (EULA) الخاصة به.
