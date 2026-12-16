#!/bin/bash
# Installs video tools for Claude Code in a cloud session (Linux, no GPU).
# Idempotent: safe to run again; a step that fails is skipped, the rest still run.
# Usage: bash install.sh

KIT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SK="$HOME/.claude/skills"
BIN="$HOME/.local/bin"
CHROME="/opt/pw-browsers/chromium_headless_shell"
mkdir -p "$SK" "$BIN"
export PATH="$BIN:$PATH"

log() { echo "==> $*"; }

clone() { # clone URL DIR: shallow clone unless DIR is already a git checkout
  [ -d "$2/.git" ] && return 0
  rm -rf "$2"
  GIT_LFS_SKIP_SMUDGE=1 git clone -q --depth 1 "$1" "$2"
}

append_note() { # append_note NOTE_FILE SKILL_MD: add the local-setup note once
  grep -q "^## This machine (local setup)" "$2" 2>/dev/null && return 0
  { echo; cat "$1"; } >> "$2"
}

# ---------------------------------------------------------------------------
log "Whisper (whisper-ctranslate2) + 'whisper' command"
UV="$(command -v uv || echo "$BIN/uv")"
"$UV" tool install whisper-ctranslate2 >/dev/null 2>&1 || true
[ -x "$BIN/whisper-ctranslate2" ] && ln -sfn "$BIN/whisper-ctranslate2" "$BIN/whisper"
mkdir -p "$SK/whisper-transcribe"
cp "$KIT/skills/whisper-transcribe/SKILL.md" "$SK/whisper-transcribe/SKILL.md"

# Owner's editing style and recorded corrections (keep the live copy in the kit repo)
ln -sfn "$KIT/skills/video-edit-style" "$SK/video-edit-style"
# talking-head-edit-style skill (github.com/nettcom8-ui/reels-by-sergienko), fetched from its repo
SRC="$HOME/.claude/skill-sources/reels-by-sergienko"
if [ -d "$SRC/.git" ]; then git -C "$SRC" pull -q --ff-only || true
else mkdir -p "$(dirname "$SRC")"; GIT_LFS_SKIP_SMUDGE=1 git clone -q --depth 1 https://github.com/nettcom8-ui/reels-by-sergienko "$SRC" || true; fi
[ -d "$SRC/talking-head-edit-style" ] && ln -sfn "$SRC/talking-head-edit-style" "$SK/talking-head-edit-style"
# agents (edit-analyst, edit-reviewer)
mkdir -p "$HOME/.claude/agents"
for f in "$KIT"/agents/*.md; do ln -sfn "$f" "$HOME/.claude/agents/$(basename "$f")"; done

# ---------------------------------------------------------------------------
log "Montserrat font (brand font, SIL Open Font License)"
FD="$HOME/.local/share/fonts/montserrat"
mkdir -p "$FD"
GF=https://raw.githubusercontent.com/google/fonts/main/ofl/montserrat
for f in "Montserrat[wght].ttf" "Montserrat-Italic[wght].ttf" OFL.txt; do
  enc="$(echo "$f" | sed 's/\[/%5B/; s/\]/%5D/')"
  [ -s "$FD/$f" ] || curl -sSfL -o "$FD/$f" "$GF/$enc" || true
done
fc-cache -f >/dev/null 2>&1 || true

# ---------------------------------------------------------------------------
log "claude-shorts (long video -> vertical shorts)"
S="$SK/shorts"
if clone https://github.com/AgriciDaniel/claude-shorts.git "$S"; then
  sed -i "s|openBrowser(\"chrome\")|openBrowser(\"chrome\", {browserExecutable: \"$CHROME\"})|" "$S/remotion/render.mjs"
  (cd "$S/remotion" && npm install --silent >/dev/null 2>&1) || true
fi
[ -x "$HOME/.shorts-skill/bin/python" ] || python3.12 -m venv "$HOME/.shorts-skill" || true
"$HOME/.shorts-skill/bin/pip" install --quiet faster-whisper "av<18" "mediapipe==0.10.21" numpy opencv-python || true

# ---------------------------------------------------------------------------
log "hyperframes plugin"
if command -v claude >/dev/null; then
  claude plugin marketplace add heygen-com/hyperframes >/dev/null 2>&1 || true
  claude plugin install hyperframes@hyperframes >/dev/null 2>&1 || true
fi

# ---------------------------------------------------------------------------
log "OpenMontage (remake a reference reel on your topic, 11 pipelines)"
OM="$HOME/OpenMontage"
if clone https://github.com/calesthio/OpenMontage.git "$OM"; then
  (cd "$OM" && make setup >/dev/null 2>&1) || true
  "$OM/.venv/bin/pip" install --quiet yt-dlp faster-whisper "av<18" || true
  cp "$KIT/files/openmontage-remotion.config.ts" "$OM/remotion-composer/remotion.config.ts"
  mkdir -p "$SK/openmontage"
  cp "$KIT/skills/openmontage/SKILL.md" "$SK/openmontage/SKILL.md"
fi

# ---------------------------------------------------------------------------
log "video-use (edit by conversation), local Whisper instead of ElevenLabs"
V="$SK/video-use"
if clone https://github.com/browser-use/video-use.git "$V"; then
  [ -x "$V/.venv/bin/python" ] || "$UV" venv -q --python 3.12 "$V/.venv" || true
  "$UV" pip install -q --python "$V/.venv/bin/python" requests librosa matplotlib pillow numpy faster-whisper "av<18" || true
  "$V/.venv/bin/python" "$KIT/patches/patch_video_use.py" "$V" || true
fi

# ---------------------------------------------------------------------------
log "cut-video and add-zooms"
for r in cut-video add-zooms; do
  if clone "https://github.com/louisedesadeleer/$r.git" "$SK/$r"; then
    append_note "$KIT/notes/$r.md" "$SK/$r/SKILL.md"
  fi
done

# ---------------------------------------------------------------------------
log "Montreal Forced Aligner (precise word boundaries for cut-video)"
MF="$HOME/miniforge3"
if [ ! -x "$MF/bin/conda" ]; then
  TMPD="$(mktemp -d)"
  curl -sSfL -o "$TMPD/miniforge.sh" \
    https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-Linux-x86_64.sh \
    && bash "$TMPD/miniforge.sh" -b -p "$MF" >/dev/null 2>&1
  rm -rf "$TMPD"
fi
if [ -x "$MF/bin/conda" ]; then
  ln -sfn "$MF/bin/conda" "$BIN/conda"
  "$MF/bin/conda" env list | grep -q '^mfa ' \
    || "$MF/bin/conda" create -q -n mfa -c conda-forge montreal-forced-aligner -y >/dev/null 2>&1 || true
  # mfa model download needs GitHub's API, which the cloud proxy blocks: fetch release files directly.
  M="$HOME/Documents/MFA/pretrained_models"
  mkdir -p "$M/acoustic" "$M/dictionary"
  B=https://github.com/MontrealCorpusTools/mfa-models/releases/download
  for lang in russian_mfa english_mfa; do
    [ -s "$M/acoustic/$lang.zip" ] || curl -sSfL -o "$M/acoustic/$lang.zip" "$B/acoustic-$lang-v3.1.0/$lang.zip" || true
    [ -s "$M/dictionary/$lang.dict" ] || curl -sSfL -o "$M/dictionary/$lang.dict" "$B/dictionary-$lang-v3.1.0/$lang.dict" || true
  done
fi

# ---------------------------------------------------------------------------
log "Remotion agent skills (remotion-dev/skills)"
TMPR="$(mktemp -d)"
if GIT_LFS_SKIP_SMUDGE=1 git clone -q --depth 1 https://github.com/remotion-dev/skills.git "$TMPR/skills"; then
  for d in "$TMPR"/skills/skills/*/; do
    n="$(basename "$d")"
    rm -rf "$SK/$n" && cp -r "$d" "$SK/$n"
  done
fi
rm -rf "$TMPR"

log "Done"
exit 0
