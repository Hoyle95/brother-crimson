import sys
import wave
import numpy as np

with wave.open(sys.argv[1]) as f:
    rate = f.getframerate()
    sound = np.frombuffer(f.readframes(f.getnframes()), np.int16).reshape(-1, f.getnchannels())[:, 0] / 32768
want = float(sys.argv[2])
loud = np.abs(sound) > 0.02
if not loud.any():
    sys.exit("silent")
start = int(np.argmax(loud)) + rate // 2
part = sound[start:start + rate]
power = np.abs(np.fft.rfft(part * np.hanning(len(part)))) ** 2
hz = np.fft.rfftfreq(len(part), 1 / rate)
near = lambda f: power[(hz > f - 6) & (hz < f + 6)].sum()
quiet = np.abs(part).reshape(-1, len(part) // 200)[:, :].max(axis=1).min() if len(part) % 200 == 0 else -1
print(f"peak {np.abs(part).max():.2f}, share at {want} Hz and its overtones {sum(near(want * n) for n in range(1, 30)) / power.sum():.2f}, quietest 5 ms {quiet:.3f}")
if near(want) + near(want * 2) < near(want * 1.06) + near(want * 2.12):
    sys.exit("wrong note")
if quiet == 0:
    sys.exit("gaps in the sound")
