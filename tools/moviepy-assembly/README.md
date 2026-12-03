# تجميع الفيديو برمجياً — MoviePy

قص ودمج وكروت ونصوص وصوت من بايثون. ده العمود الفقري لخط الإنتاج.

## التثبيت

مهم: ثبّته في بيئة معزولة (venv) مش في بايثون النظام، عشان متبوظش مكتبات تانية:

```bash
python3 -m venv ~/toolkit/venv
~/toolkit/venv/bin/pip install moviepy
```

## مثال: قص مقطع

```python
from moviepy import VideoFileClip
clip = VideoFileClip("episode.mp4")
clip.subclipped(60, 90).write_videofile("short1.mp4")
```

## للنص العربي على الفيديو

MoviePy نفسه مش بيشكّل العربي. استخدم `arabic-reshaper` و`python-bidi` مع Pillow لعمل صورة النص، أو مرر النص لـffmpeg drawtext بخط Noto Naskh Arabic (مش Kufi — بيطلع مربعات فاضية).
