# الأصوات العصبية — edge-tts

أصوات قراءة عصبية ببلاش من أصوات مايكروسوفت إيدج. فيها صوت مصري وأصوات إنجليزي ممتازة — الطريق الأسرع لنسخة إنجليزية من أي حلقة. محتاجة إنترنت.

## التثبيت

```bash
pip install edge-tts
```

## التشغيل

```bash
# صوت مصري (ست)
edge-tts --voice ar-EG-SalmaNeural --text "النص هنا" --write-media out.mp3

# صوت مصري (راجل)
edge-tts --voice ar-EG-ShakirNeural --text "النص هنا" --write-media out.mp3

# إنجليزي أمريكي
edge-tts --voice en-US-GuyNeural --text "Your text here" --write-media out.mp3

# شوف كل الأصوات المتاحة
edge-tts --list-voices | grep -E "ar-|en-"
```

## ملاحظة

الأصوات دي خدمة أونلاين مجانية، فجودتها ثابتة لكنها مش أوفلاين. للاستنساخ الصوتي الحقيقي محتاجين جهاز أكبر (شوف صفحة الأتمتة).
