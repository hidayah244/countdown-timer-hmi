from pathlib import Path

# Konfigurasi simulasi
CLK_HZ = 20
INITIAL_VALUE = 60

# Encoding FSM
IDLE = 0
RUNNING = 1
PAUSED = 2
DONE = 3

state = IDLE
count = INITIAL_VALUE
phase = 0

vectors = []


def step(reset=0, start=0, pause=0, resume=0):
    global state, count, phase

    if reset:
        state = IDLE
        count = INITIAL_VALUE
        phase = 0

    elif state == IDLE:
        count = INITIAL_VALUE
        phase = 0

        if start:
            state = RUNNING

    elif state == RUNNING:

        if pause:
            state = PAUSED

        else:
            phase += 1

            if phase == CLK_HZ:
                phase = 0
                count -= 1

                if count == 0:
                    state = DONE

    elif state == PAUSED:

        if resume:
            state = RUNNING

    elif state == DONE:
        count = 0

    vectors.append(
        f"{reset} {start} {pause} {resume} "
        f"{count} {state}"
    )


def wait_cycles(n):
    for _ in range(n):
        step()


# 1. Reset awal
step(reset=1)
wait_cycles(3)

# 2. Mulai countdown
step(start=1)
wait_cycles(60)

# 3. Pause setelah setengah detik
wait_cycles(10)
step(pause=1)
wait_cycles(100)

# 4. Resume
step(resume=1)
wait_cycles(10)

# 5. Countdown sampai selesai
wait_cycles(1200)

# 6. Start saat DONE harus diabaikan
step(start=1)
wait_cycles(5)

# 7. Reset saat RUNNING
step(reset=1)
step(start=1)
wait_cycles(45)
step(reset=1)

# 8. Reset saat PAUSED
step(start=1)
wait_cycles(25)
step(pause=1)
wait_cycles(10)
step(reset=1)

# 9. Pengujian tombol bersamaan
step(start=1)
wait_cycles(19)
step(pause=1)
wait_cycles(5)
step(resume=1)
wait_cycles(1)

# 10. Reset akhir
step(reset=1)

# Simpan hasil pengujian
output = Path("build/golden_vectors.txt")
output.parent.mkdir(exist_ok=True)

output.write_text(
    "\n".join(vectors) + "\n"
)

print("================================")
print("GOLDEN MODEL BERHASIL DIBUAT")
print("Total test vectors:", len(vectors))
print("Output:", output)
print("================================")