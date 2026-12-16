# claude-video-kit

Установщик видео-инструментов для Claude Code в облачных сессиях (Linux, без видеокарты).
Окружение запускает `install.sh` при старте каждой новой сессии. Повторный запуск безопасен.

| Инструмент | Что делает |
|---|---|
| [whisper-ctranslate2](https://github.com/Softcatala/whisper-ctranslate2) | бесплатная расшифровка речи с таймкодом каждого слова (команда `whisper`) |
| [claude-shorts](https://github.com/AgriciDaniel/claude-shorts) | нарезка шортсов из длинного видео с титрами |
| [hyperframes](https://github.com/heygen-com/hyperframes) | видео из HTML: титры, графика, анимации |
| [OpenMontage](https://github.com/calesthio/OpenMontage) | ролик в стиле рилса-образца на вашу тему, 11 сценариев |
| [video-use](https://github.com/browser-use/video-use) | монтаж диалогом: склейки, цвет, анимации, субтитры |
| [cut-video](https://github.com/louisedesadeleer/cut-video) | вырезает паузы, «эээ», дубли |
| [add-zooms](https://github.com/louisedesadeleer/add-zooms) | наезды на акцентных словах |
| [remotion-dev/skills](https://github.com/remotion-dev/skills) | моушн-графика кодом |

## Доработки под облако

- Remotion рендерит через уже установленный Chromium (`/opt/pw-browsers`) вместо скачивания своего.
- `av<18`: PyAV 19 ломает чтение аудио в faster-whisper.
- claude-shorts: mediapipe 0.10.21 на Python 3.12 (в новых версиях нет `mp.solutions`).
- video-use: без ключа ElevenLabs расшифровывает локально через faster-whisper (`patches/patch_video_use.py`).
- cut-video: Montreal Forced Aligner через Miniforge, модели `russian_mfa` и `english_mfa` качаются из релизов GitHub.
- Заметки для навыков (`notes/`) дописываются в их SKILL.md: Linux вместо Mac, русские модели Whisper.

## Сеть

Окружению нужен доступ к Hugging Face для моделей Whisper:
`huggingface.co`, `cas-bridge.xethub.hf.co`, `cdn-lfs.hf.co`, `cas-server.xethub.hf.co`, `transfer.xethub.hf.co`, `us.aws.cdn.hf.co`.

## Агент-аналитик монтажа

`agents/edit-analyst.md` — агент, который читает приватный журнал роликов (`voitkevichek/claude-video-journal`) и правила `video-edit-style` и находит: повторяющиеся ошибки, что владелец одобряет, что удерживает зрителей (по статистике Instagram). Установщик кладёт его в `~/.claude/agents`.

`agents/edit-reviewer.md` — независимый проверяющий: смотрит готовый рендер свежим взглядом, не зная, как его монтировали, и сверяет с правилами формата (технические проверки, кадры по всей длине, повторная расшифровка). Запускается на каждом полном рендере до показа владельцу.
