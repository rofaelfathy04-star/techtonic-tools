# كشف لحظات القطع — PySceneDetect

بيلاقي لحظات القطع وتغيّر المشاهد في الفيديو الطويل تلقائياً. ده أساس تقطيع الشورتس من الحلقة: كل مشهد قوي ممكن يبقى شورت.

## التثبيت

```bash
pip install scenedetect opencv-python
```

## التشغيل

```bash
# اطبع قائمة المشاهد بوقت البداية والنهاية
scenedetect -i episode.mp4 detect-content list-scenes

# أو قطّع الفيديو فعلياً عند المشاهد
scenedetect -i episode.mp4 detect-content split-video
```

## مثال حقيقي

فيديو تجربة ٦ ثواني فيه قطعتين، الأداة لقتهم بالظبط عند ٢.٠ و٤.٠ ثانية (٣ ديسمبر ٢٠٢٦).
