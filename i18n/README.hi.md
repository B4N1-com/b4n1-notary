05d2bd37-bb1c-4b70-85a6-3db8e10f426b
# b4n1-नोटरी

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

साबित करें कि आपने क्या दिया और कब दिया।

b4n1-नोटरी एक प्रोजेक्ट को एक मर्कल रूट में सील करता है और एक पोर्टेबल प्रूफ़ फ़ाइल लिखता है। इसे बाद में सत्यापित करें, या इसे किसी ग्राहक को सौंप दें, और उत्तर एक ही पंक्ति में होगा: सत्यापित, या पहली फ़ाइल जो अब मेल नहीं खाती।

## यह क्यों मायने रखता है

संस्करण नियंत्रण रिकॉर्ड करता है कि क्या परिवर्तन हुआ। यह रिकॉर्ड नहीं करता कि आपने किसी दिन वास्तव में क्या वितरित किया: एक टैग स्थानांतरित हो सकता है और एक संग्रह को फिर से ज़िप किया जा सकता है। टाइमस्टैम्प के साथ प्रत्येक फ़ाइल पर एक मर्कल रूट, यह सबूत है कि इसे बनाने वाले व्यक्ति पर भरोसा करने पर निर्भर नहीं है।

## स्थापित करें

- पायथन: पिप इंस्टॉल b4n1-नोटरी
- जावास्क्रिप्ट: एनपीएम इंस्टॉल बी4एन1-नोटरी
- जावा: com.b4n1:b4n1-नोटरी:0.2.0
- .NET: डॉटनेट पैकेज B4n1.नोटरी जोड़ें
- रूबी: रत्न स्थापित b4n1-नोटरी
- PHP: संगीतकार को b4n1/b4n1-नोटरी की आवश्यकता होती है
- जाएं: github.com/B4N1-com/b4n1-notary/sdks/go पर जाएं

प्रत्येक पैकेज में Linux, macOS और Windows के लिए पूर्व-संकलित बायनेरिज़ होते हैं। किसी कंपाइलर की आवश्यकता नहीं है और इंस्टॉल करने के लिए और कुछ नहीं है।

## आप क्या कर सकते हैं

- एक पेड़ को सील करें: स्टैम्प फ़ाइल गिनती, मर्कल रूट और प्रूफ़ पथ प्रिंट करता है।
- बाद में सत्यापित करें: सत्यापित करें रूट की पुनः गणना करता है और किसी भी बेमेल को नाम देता है।
- बिटकॉइन में एंकर: वेरिफाई-ओटीएस टाइप किए गए निकास कोड के साथ ओपनटाइमस्टैम्प रसीद की जांच करता है।
- ऑडिट इतिहास: इतिहास पहले से सील किए गए हर सबूत को सूचीबद्ध करता है।

## लाइसेंसिंग

एसडीके रैपर बिजनेस सोर्स लाइसेंस 1.1 हैं। प्रत्येक बाइनरी को अपने स्वयं के EULA के साथ वितरित किया जाता है।
