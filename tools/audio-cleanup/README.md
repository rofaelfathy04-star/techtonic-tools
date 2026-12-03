# تنضيف الصوت

طريقتين متجربتين لإزالة الضوضاء وتوحيد الصوت، الاتنين ببلاش وأوفلاين.

## ١. فلتر RNNoise جوه ffmpeg (الأسهل)

السكريبت `arnndn-clean` بيستخدم موديل RNNoise (محفوظ في `models/bd.rnnn` عندنا):

```bash
./arnndn-clean in.wav out.wav
```

أو مباشرة:

```bash
ffmpeg -i in.wav -af "arnndn=m=bd.rnnn,loudnorm" out.wav
```

الموديل من هنا: https://github.com/GregorR/rnnoise-models

## ٢. noisereduce (بايثون)

```bash
pip install noisereduce soundfile
```

```python
import soundfile as sf, noisereduce as nr
data, sr = sf.read("in.wav")
sf.write("out.wav", nr.reduce_noise(y=data, sr=sr), sr)
```

## توحيد مستوى الصوت بس

```bash
ffmpeg -i in.wav -af loudnorm out.wav
```
