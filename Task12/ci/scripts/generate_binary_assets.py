"""Генерация бинарных ассетов: WAV, SQLite, ZIP, бинарный файл."""

import math
import os
import random
import sqlite3
import struct
import wave
import zipfile

ROOT = os.path.join(os.path.dirname(__file__), "..", "..", "assets")
AUDIO = os.path.join(ROOT, "audio")
BINARY = os.path.join(ROOT, "binary")
ARCHIVE = os.path.join(ROOT, "archive")


def make_tone(path: str, freq: float, seconds: float = 0.25) -> None:
    rate = 22050
    frames = int(rate * seconds)
    with wave.open(path, "w") as f:
        f.setnchannels(1)
        f.setsampwidth(2)
        f.setframerate(rate)
        for i in range(frames):
            fade = 1.0 - i / frames
            value = int(16000 * fade * math.sin(2 * math.pi * freq * i / rate))
            f.writeframesraw(struct.pack("<h", value))


def main() -> None:
    for folder in (AUDIO, BINARY, ARCHIVE):
        os.makedirs(folder, exist_ok=True)

    make_tone(os.path.join(AUDIO, "click.wav"), 880)
    make_tone(os.path.join(AUDIO, "beep.wav"), 440)
    make_tone(os.path.join(AUDIO, "success.wav"), 1320)

    rng = random.Random(12)
    with open(os.path.join(BINARY, "sample.bin"), "wb") as f:
        f.write(bytes(rng.randrange(256) for _ in range(65536)))

    db_path = os.path.join(BINARY, "prepopulated.db")
    if os.path.exists(db_path):
        os.remove(db_path)
    with sqlite3.connect(db_path) as db:
        db.execute("CREATE TABLE cities (id INTEGER PRIMARY KEY, name TEXT, region TEXT)")
        db.executemany(
            "INSERT INTO cities (name, region) VALUES (?, ?)",
            [("Москва", "Москва"), ("Казань", "Татарстан"), ("Сочи", "Краснодарский край")],
        )

    with zipfile.ZipFile(os.path.join(ARCHIVE, "sounds.zip"), "w", zipfile.ZIP_DEFLATED) as z:
        for name in ("click.wav", "beep.wav", "success.wav"):
            z.write(os.path.join(AUDIO, name), name)


if __name__ == "__main__":
    main()
