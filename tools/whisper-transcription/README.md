# التفريغ الصوتي العربي — whisper.cpp

تفريغ صوتي عربي أوفلاين تماماً، بيشتغل على معالج واحد و٢ جيجا رام من غير GPU.

## التشغيل

```bash
./whisper-ar episode.mp4 small   # موديل دقيق (حوالي ٢٥ ضعف الزمن الحقيقي على جهاز صغير)
./whisper-ar episode.mp4 tiny    # موديل سريع (حوالي ٣ أضعاف الزمن الحقيقي)
```

بيطلع ملف `episode.srt` جنب الملف الأصلي.

## التثبيت من الصفر

```bash
git clone --depth 1 https://github.com/ggml-org/whisper.cpp.git
cd whisper.cpp && cmake -B build && cmake --build build --config Release -j$(nproc)
curl -sSL -o models/ggml-tiny.bin  https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-tiny.bin
curl -sSL -o models/ggml-small.bin https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-small.bin
```

السكريبت `whisper-ar` بيفترض إن whisper.cpp متثبت في `$HOME/toolkit/whisper.cpp` — عدّل المتغير `D` جواه لو مكانه مختلف.

## مثال حقيقي

مقطع عربي ٤ ثواني اتفرغ صح في ١١ ثانية بالموديل الصغير على معالج واحد (٣ ديسمبر ٢٠٢٦).

للموديل الأكبر (medium، أدق في العامية) شوف ورك فلو GitHub Actions في `.github/workflows/` — بيشتغل على سيرفر جيت هاب المجاني.
