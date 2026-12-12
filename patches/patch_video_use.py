"""Make video-use transcribe locally with faster-whisper when no ElevenLabs key is set.

Writes the same Scribe-shaped JSON (words with type word/spacing, start, end,
speaker_id), so pack_transcripts.py, render.py and timeline_view.py work unchanged.
Idempotent: running it twice changes nothing.
"""
import sys
from pathlib import Path

p = Path(sys.argv[1]) / "helpers" / "transcribe.py"
s = p.read_text()
if "def local_whisper(" in s:
    sys.exit(0)

s = s.replace(
    'sys.exit("ELEVENLABS_API_KEY not found in .env or environment")',
    'return ""  # no key: transcribe locally with Whisper (local_whisper)',
)
s = s.replace(
    "payload = call_scribe(audio, api_key, language, num_speakers)",
    "payload = (call_scribe(audio, api_key, language, num_speakers) if api_key\n"
    "                   else local_whisper(audio, language, verbose))",
)
local = '''
def local_whisper(audio: Path, language: str | None = None, verbose: bool = True) -> dict:
    """Local, free transcription with faster-whisper, shaped like a Scribe response.

    Model from VIDEO_USE_WHISPER_MODEL (default large-v3). Whisper drops most
    fillers ("um", "э-э"), so filler-based cuts need silence gaps instead.
    """
    from faster_whisper import WhisperModel

    model_name = os.environ.get("VIDEO_USE_WHISPER_MODEL", "large-v3")
    if verbose:
        print(f"  transcribing locally with whisper {model_name}", flush=True)
    model = WhisperModel(model_name, device="cpu", compute_type="int8")
    segments, info = model.transcribe(
        str(audio), language=language, word_timestamps=True, vad_filter=True, beam_size=5
    )
    words: list[dict] = []
    for seg in segments:
        for w in seg.words or []:
            text = w.word.strip()
            if not text:
                continue
            if words:
                prev = words[-1]
                words.append({"text": " ", "start": prev["end"], "end": round(w.start, 3),
                              "type": "spacing", "speaker_id": "speaker_0"})
            words.append({"text": text, "start": round(w.start, 3), "end": round(w.end, 3),
                          "type": "word", "speaker_id": "speaker_0",
                          "logprob": round(math.log(max(w.probability, 1e-6)), 4)})
    return {
        "language_code": info.language,
        "language_probability": info.language_probability,
        "text": "".join(w["text"] for w in words),
        "words": words,
        "transcriber": f"faster-whisper {model_name} (local)",
    }

'''
s = s.replace("\ndef main() -> None:", local + "\ndef main() -> None:", 1)
p.write_text(s)

skill = Path(sys.argv[1]) / "SKILL.md"
note = """

## This machine (local setup)

- Run helpers with `~/.claude/skills/video-use/.venv/bin/python helpers/<name>.py`.
- No ElevenLabs key here: `transcribe.py` / `transcribe_batch.py` transcribe locally with
  faster-whisper (model `large-v3`, set `VIDEO_USE_WHISPER_MODEL=medium` for speed) and write the
  same JSON. One speaker only (no diarization), and Whisper drops most fillers, so find
  um/э-э cuts from silence gaps and timing, not from filler tags. No GPU: use
  `transcribe_batch.py --workers 1` (or transcribe files one by one) to avoid running out of CPU.
"""
st = skill.read_text()
if "## This machine (local setup)" not in st:
    skill.write_text(st + note)
