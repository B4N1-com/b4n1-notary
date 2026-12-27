<p align="center">
  <img src="https://raw.githubusercontent.com/B4N1-com/b4n1-notary/master/b4n1notary_presentation.png" alt="B4N1 Notary — Prove what you delivered, and when." width="100%">
</p>

<div align="center">

# b4n1-notary

[English](../README.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Português (BR)](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

**साबित करें कि आपने क्या वितरित किया, और कब।**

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

> **📖 पूर्ण मैनुअल — [b4n1-com.github.io/b4n1-notary](https://b4n1-com.github.io/b4n1-notary/)**

**SDK भाषाएँ:** Python · JavaScript · Java · C# · Ruby · PHP · Go · [b4n1लैंग](https://b4n1.com/en/products/lang/) - एक देशी कोर पर पतले आवरण, साथ ही b4n1लैंग, कॉलिंग के लिए हमारी अपनी संकलित भाषा B4N1 क्षमताएं सीधे।

[Manual](../docs/src/SUMMARY.md) · [Español](README.es.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Português](README.pt-BR.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [中文](README.zh-CN.md)

</div>

---

b4n1-notary एक प्रोजेक्ट को **एक मर्कल रूट** में सील करता है और एक पोर्टेबल लिखता है
सबूत फ़ाइल. इसे बाद में सत्यापित करें - या इसे किसी ग्राहक को सौंप दें - और उत्तर है
एक लाइन: `✅ VERIFIED`, या पहली फ़ाइल जो अब मेल नहीं खाती।

## यह क्यों मायने रखती है

संस्करण नियंत्रण रिकॉर्ड करता है कि क्या परिवर्तन हुआ। यह यह दर्ज नहीं करता कि आप वास्तव में क्या कर रहे हैं
किसी निश्चित दिन पर वितरित**: एक टैग को स्थानांतरित किया जा सकता है और एक संग्रह को फिर से ज़िप किया जा सकता है।
प्रत्येक फ़ाइल पर टाइमस्टैम्प के साथ एक मर्कल रूट इस बात का प्रमाण है कि ऐसा नहीं होता है
उस व्यक्ति पर भरोसा करने पर निर्भर रहें जिसने इसे बनाया है।

## स्थापित करना

| भाषा | आज्ञा |
|---|---|
| Python | `pip install b4n1-notary` |
| JavaScript | `npm install b4n1-notary` |
| Java | `com.b4n1:b4n1-notary` - अभी तक प्रकाशित नहीं हुआ है Maven मध्य |
| .NET | `dotnet add package B4n1.Notary` |
| Ruby | `gem install b4n1-notary` |
| PHP | `composer require b4n1/b4n1-notary` |
| Go | `go get github.com/B4N1-com/b4n1-notary/sdks/go` |

पैकेज पतले रैपर होते हैं: पहले उपयोग पर वे पहले से संकलित डाउनलोड करते हैं
आपके प्लेटफ़ॉर्म के लिए इंजन (Linux, macOS, Windows) से  GitHub रिहाई और
इसे इसके विरुद्ध सत्यापित करें `SHA256SUMS`. किसी कंपाइलर की आवश्यकता नहीं है, और कुछ भी नहीं है
अन्यथा स्थापित करने के लिए.

## आप क्या कर सकते हैं

- **सील** एक पेड़: `stamp` फ़ाइल गिनती, मर्कल रूट और प्रिंट करता है
  प्रमाण पथ.
- **सत्यापित करें** बाद में: `verify` रूट की पुनः गणना करता है और किसी भी बेमेल को नाम देता है।
- **एंकर** बिटकॉइन में: `verify-ots --check-calendar` का निरीक्षण करता है
  OpenTimestamps रसीद, टाइप किए गए निकास कोड के साथ।
- **ऑडिट इतिहास**: `history` पहले से ही सील किए गए प्रत्येक सबूत को सूचीबद्ध करता है।

## त्वरित शुरुआत

```text
$ b4n1-notary stamp --path ./release --identity "team"
🦀 Sealed 214 file(s) · Merkle root: 9f2c…c41a
✅ Authorship sealed in: ./release/.b4n1/proofs/1730….b4n1-proof

$ b4n1-notary verify --path ./release --proof ./release/.b4n1/proofs/1730….b4n1-proof
✅ VERIFIED: Content matches authorship seal.
```

## प्रलेखन

पूरा मैनुअल रहता है [`docs/`](../docs/src/SUMMARY.md): त्वरित शुरुआत, द
प्रमाण प्रारूप, OpenTimestamps एंकरिंग, कमांड रेफरेंस और सात
एसडीके. यह पैकेज के बगल में ऑफ़लाइन काम करता है।

## पोस्ट-क्वांटम आसन

प्रत्येक सील पर एक **हाइब्रिड** कुंजी - Ed25519 **और** ML-DSA (FIPS 204) के साथ हस्ताक्षर किए गए हैं।
- और सत्यापन के लिए **दोनों** हस्ताक्षरों की आवश्यकता होती है: केवल एक योजना को तोड़ने से ही ऐसा होता है
एक प्रमाण न खोलें. गवाह यातायात एक सीलबंद परिवहन पर यात्रा करता है जो जोड़ता है
**एमएल-केईएम** (एफआईपीएस 203) सत्र के लिए, और एक रूट को स्वतंत्र द्वारा प्रमाणित किया जा सकता है
गवाह (`N of M`), बेल्ट के रूप में बिटकॉइन एंकर के साथ।

## लाइसेंसिंग

 SDK रैपर बिजनेस सोर्स लाइसेंस 1.1 हैं - देखें [`LICENSE`](../LICENSE).
प्रत्येक बाइनरी को अपने स्वयं के साथ वितरित किया जाता है [`EULA.txt`](../EULA.txt). तृतीय पक्ष
नोटिस: [`THIRD-PARTY-NOTICES.txt`](../THIRD-PARTY-NOTICES.txt).

