#!/bin/bash
# Recreate the whole toolkit on a fresh box. Run: bash $HOME/toolkit/reinstall.sh
set -e
T="$HOME/toolkit"
mkdir -p "$T/bin" "$T/models" "$T/test"

# 1. Python venv with all pip tools
python3 -m venv "$T/venv"
"$T/venv/bin/pip" -q install --upgrade pip
"$T/venv/bin/pip" -q install edge-tts argostranslate scenedetect opencv-python moviepy noisereduce soundfile pillow arabic-reshaper python-bidi

# 2. argos ar->en package
"$T/venv/bin/python" - <<'PY'
from argostranslate import package
package.update_package_index()
p = [p for p in package.get_available_packages() if p.from_code=="ar" and p.to_code=="en"][0]
package.install_from_path(p.download())
PY

# 3. whisper.cpp build + models (needs git, cmake, g++)
if [ ! -d "$T/whisper.cpp/.git" ]; then git clone --depth 1 https://github.com/ggml-org/whisper.cpp.git "$T/whisper.cpp"; fi
cd "$T/whisper.cpp" && cmake -B build > /dev/null && cmake --build build --config Release -j"$(nproc)" > /dev/null
[ -f models/ggml-tiny.bin ] || curl -sSL -o models/ggml-tiny.bin https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-tiny.bin
[ -f models/ggml-small.bin ] || curl -sSL -o models/ggml-small.bin https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-small.bin

# 4. lychee binary
[ -f "$T/bin/lychee" ] || { curl -sSL -o /tmp/lychee.tgz https://github.com/lycheeverse/lychee/releases/download/lychee-v0.18.1/lychee-x86_64-unknown-linux-gnu.tar.gz && tar xzf /tmp/lychee.tgz -C "$T/bin" lychee && chmod +x "$T/bin/lychee"; }

# 5. rnnoise model for ffmpeg arnndn
[ -f "$T/models/bd.rnnn" ] || curl -sSL -o "$T/models/bd.rnnn" https://raw.githubusercontent.com/GregorR/rnnoise-models/master/beguiling-drafter-2018-08-30/bd.rnnn

# 6. wrapper scripts
cat > "$T/bin/whisper-ar" <<'EOF'
#!/bin/bash
F="$1"; M="${2:-tiny}"
D="$HOME/toolkit/whisper.cpp"
WAV="$(mktemp --suffix=.wav)"
ffmpeg -y -v error -i "$F" -ar 16000 -ac 1 "$WAV" || exit 1
LD_LIBRARY_PATH="$D/build/src" "$D/build/bin/whisper-cli" -m "$D/models/ggml-$M.bin" -l ar -f "$WAV" -osrt -of "${F%.*}"
rm -f "$WAV"
EOF
cat > "$T/bin/arnndn-clean" <<'EOF'
#!/bin/bash
ffmpeg -y -v error -i "$1" -af "arnndn=m=$HOME/toolkit/models/bd.rnnn,loudnorm" "$2"
EOF
chmod +x "$T/bin/whisper-ar" "$T/bin/arnndn-clean"
echo "reinstall complete"
