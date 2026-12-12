## This machine (local setup)

- Linux, no GPU, no Homebrew: drop `-hwaccel videotoolbox` / `h264_videotoolbox` from every ffmpeg command (use libx264).
- `whisper` is whisper-ctranslate2 (same flags as openai-whisper, faster-whisper inside). For Russian use `--language ru --model medium` (or `large-v3`), never `*.en` models.
- MFA is already installed: conda env `mfa` (`source "$(conda info --base)/etc/profile.d/conda.sh"`).
  `mfa model download` cannot reach GitHub's API here; the models are already present:
  `english_mfa` and `russian_mfa` (acoustic + dictionary). For Russian: `mfa align ... russian_mfa russian_mfa ...`.
- Whisper drops most fillers ("э-э", "ну"), so look for them in MFA gaps and silences, not only in the text.
