# Автоматизация производства

Скрипты здесь — вспомогательные инструменты для технических задач. Они не заменяют творческий монтаж и ручную проверку.

## Требования
- FFmpeg и ffprobe установлены отдельно и доступны в PATH.
- Python 3 — для проверки субтитров.
- Работать с копиями исходников; оригиналы хранить отдельно.
- Перед публикацией проверять экспорт целиком.

## Скрипты
- scripts/ffmpeg/probe_media.sh — техническая информация о медиафайле.
- scripts/ffmpeg/extract_audio.sh — извлечение звука в WAV.
- scripts/ffmpeg/make_proxy.sh — облегчённая копия для монтажа.
- scripts/ffmpeg/export_vertical.sh — вертикальный экспорт 1080×1920, H.264/AAC.
- scripts/python/validate_srt.py — проверка структуры SRT, таймингов и пересечений.

## Запуск
Из корня репозитория запускай shell-скрипты через bash (флаг executable для этого не требуется):
- bash scripts/ffmpeg/probe_media.sh "input.mp4"
- bash scripts/ffmpeg/extract_audio.sh "input.mp4"
- bash scripts/ffmpeg/make_proxy.sh "input.mp4"
- bash scripts/ffmpeg/export_vertical.sh "input.mp4"
- python3 scripts/python/validate_srt.py "subtitles.srt"

Скрипты отказываются перезаписывать существующий выходной файл. Вертикальный экспорт делает центральную обрезку 9:16 — обязательно проверь кадрирование вручную, чтобы не обрезать важные элементы.

Скрипты не загружают файлы в интернет, не используют API-ключи и не оформляют платные услуги.
