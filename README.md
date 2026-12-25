# Countdown Timer HMI

**Kelompok 10 · TK-48-04 · Aplikasi Sistem Digital (ACK3DAB3)**  
S1 Teknik Komputer, Telkom University · Semester Ganjil 2026/2027

Timer menghitung mundur dari 60 hingga 00 detik pada dua digit seven segment. Start memulai hitungan, Pause menahan waktu, Resume melanjutkan hitungan, dan Reset mengembalikan tampilan ke 60. Hitungan berhenti di 00 tanpa buzzer.

| Anggota | NIM |
|---|---|
| Fikri Nur Hidayah S | 101032400027 |
| Azmi Lazimatun Ni'mah | 101032400158 |
| M. Fadhil Adi Prabowo | 101032400243 |

## Arsitektur

Modul utama [countdown_timer_core](src/countdown_timer_core.sv) menggunakan clock 10 MHz. Tiga tombol perintah melewati sinkronisasi dan debounce selama 100.000 siklus (10 ms). Reset memiliki jalur sinkronisasi tersendiri.

```mermaid
flowchart TD
  B["Start, Pause, Resume"] --> C[button_conditioner] --> F[fsm_controller]
  K[clock_enable] -->|tick_1s| F
  K -->|tick_1s| N[countdown_counter]
  F -->|load, enable| N
  N -->|count| F
  N --> D[binary_to_bcd] --> M[display_scanner]
  K -->|scan_toggle| M
  M -->|digit_select| S[Seven segment]
  M --> E[seven_segment_decoder] -->|seg| S
```

## Menjalankan pengujian RTL

Jalankan dari direktori utama di Linux atau WSL dengan Bash, Python 3, Icarus Verilog, dan Verilator.

```bash
./scripts/run_regression.sh
verilator --lint-only -Wall --top-module countdown_timer_core src/*.sv
```

Seluruh 10 testbench lulus, termasuk pengujian terhadap 1.508 vektor model referensi Python. Lihat [log regresi](docs/logs/repository_regression.log) dan [hasil lint](docs/logs/repository_lint.log).

## Hasil ASIC

LibreLane 3.0.17 menggunakan PDK sky130A dan standard cell library sky130_fd_sc_hd. Run 5 memenuhi batas slew dan fanout setelah jarak antarbuffer clock diatur ke 30 µm dan margin perbaikan slew setelah global routing dinaikkan ke 40%.

| Metrik Run 5 | Hasil |
|---|---:|
| Target clock | 10 MHz (100 ns) |
| Slack setup / hold minimum | +71,839 ns / +0,105 ns |
| Estimasi daya nominal / tertinggi dari 9 corner | 85,636 µW / 100,438 µW |
| Luas die / core | 18.217,90 µm² / 13.880,80 µm² |
| Luas standard cell / utilisasi | 7.518,46 µm² / 54,16% |
| Standard cell / total instance | 877 / 2.775 |
| Pelanggaran setup, hold, slew, fanout dan kapasitansi | 0 |
| DRC Magic dan KLayout, LVS, antenna | Lulus |

Estimasi pascalayout diperoleh dengan mengalikan jumlah instance tiap jenis sel dengan jumlah MOS dalam definisi SPICE. Totalnya 11.552 transistor (5.776 NMOS dan 5.776 PMOS), atau 8.568 jika transistor decap dikeluarkan. Sintesis Yosys terpisah menghasilkan 5.172 transistor sebelum implementasi fisik.

[Konfigurasi](librelane/config.json) · [Perbandingan lima run](final_asic/reports/comparison.txt) · [PPA per corner](final_asic/ppa/ppa_corners.csv) · [Transistor](final_asic/transistor/transistor_final.csv) · [GDSII](final_asic/layout/countdown_timer_core.gds)

![Layout ASIC Run 5](final_asic/images/countdown_timer_core.png)

## Verifikasi netlist

Arahkan PDK_ROOT ke direktori yang memuat sky130A. Jalankan sintesis terpisah hanya jika ingin membuat ulang netlist dan laporan di synthesis/.

```bash
export LIB_DIR="${PDK_ROOT:?Atur PDK_ROOT}/sky130A/libs.ref/sky130_fd_sc_hd"
export SPICE="$LIB_DIR/spice/sky130_fd_sc_hd.spice"
./gls/scripts/run_gls.sh quick
./gls/scripts/run_gls.sh long
python3 scripts/analyze_ppa.py
python3 scripts/count_transistors_final.py
```

Untuk sintesis terpisah, gunakan Yosys 0.62 dan jalankan `./scripts/run_synthesis.sh`. Template di `synthesis/scripts/synth_sky130.ys.in` mengambil lokasi Liberty dari LIB_DIR.

[GLS fungsional](final_asic/gls/long/run5_long.log) membandingkan keluaran RTL dan netlist selama 20.478.010 siklus. Skenario mencakup Pause, Resume, perubahan 60 ke 59, dan Reset. Pengujian RTL mencakup hitungan hingga 00.

**Batas verifikasi** — STA memenuhi target di sembilan corner dengan SDC bawaan LibreLane. [GLS timing](final_asic/gls/sdf/diagnostic/diagnosis.txt) belum berhasil. Icarus Verilog 12.0 melaporkan timing checks yang tidak didukung dan sinyal internal tanpa penggerak. Anotasi SDF belum terverifikasi.

## FPGA

Board masih menunggu informasi dari pengampu. Wrapper, pemetaan pin, laporan resource, Fmax, demo, dan perbandingan FPGA dengan ASIC belum tersedia.

## Penggunaan AI

Kelompok menggunakan ChatGPT untuk membantu menyusun RTL, testbench, skrip analisis, diagnosis log, dan dokumentasi. Hasil pengujian yang dicantumkan berasal dari keluaran alat yang dijalankan pada proyek.
