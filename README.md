# EEG Motor Imagery Stroke: Klasifikasi Tangan Kiri vs Kanan

Aplikasi untuk mengklasifikasikan **motor imagery** (membayangkan gerakan tangan kiri atau kanan) dari sinyal EEG **pasien stroke akut**, dengan alur CSP + LDA, cross-validation, dan evaluasi lengkap.

Aplikasi ini hanya satu file `.bat` dan berjalan di browser tanpa perlu install apa pun. Semua perhitungan dilakukan di komputer pengguna, dan data tidak dikirim ke mana pun.

---

## Cara menjalankan

1. Klik tombol hijau **Code → Download ZIP**, lalu **Extract All**.
2. Klik dua kali file **`Klasifikasi_MI_Stroke_EEG_PerFile_terbaru_revisi_CV_evaluasi.bat`**.
3. Aplikasi terbuka sebagai jendela Microsoft Edge atau Google Chrome.

> Kalau muncul layar **"Windows protected your PC"**, klik **More info → Run anyway**. Ini normal untuk file `.bat` hasil unduhan.

**Kebutuhan:** Windows dengan PowerShell (bawaan Windows) dan Microsoft Edge atau Google Chrome.

---

## Data yang dipakai

Dataset: **Liu dkk. 2024**, *An EEG motor imagery dataset for brain computer interface in acute stroke patients*, Scientific Data 11:131.

- 50 pasien stroke akut (direkam 1–30 hari setelah stroke)
- 29 kanal EEG, 500 Hz
- 40 trial per pasien: 20 kiri dan 20 kanan, masing-masing 8 detik (instruksi, membayangkan gerakan 4 detik, istirahat)
- Unduh di Figshare: https://doi.org/10.6084/m9.figshare.21679035.v5

**File yang diunggah ke aplikasi (satu pasien per kali):**
- `sub-XX_task-motor-imagery_eeg.edf` (sinyal EEG)
- `task-motor-imagery_events.tsv` (waktu trial dan label kiri/kanan)

Pilih **kedua file bersamaan** di tombol *Pilih berkas…*.

Tanpa dataset, aplikasi tetap bisa dicoba lewat tombol **Pakai data simulasi**.

> File data pasien **tidak disimpan di repository ini**. Silakan unduh langsung dari sumber resminya.

---

## Alur aplikasi (11 tahap)

| Tahap | Nama | Isi | Penanggung jawab |
| --- | --- | --- | --- |
| 1 | Unggah data | Membaca sinyal EEG (.edf) dan label trial (.tsv) | – |
| 2 | Filter 8–30 Hz | Notch 50 Hz, bandpass 8–30 Hz, buang kanal rusak | Adin, Ninot |
| 3 | Epoching | Memotong 0,5–3,5 detik setelah awal imajinasi, buang epoch dengan amplitudo ekstrem | Adin, Ninot |
| 4 | Kontrol kualitas | Memeriksa label, kanal, C3/C4, dan jumlah epoch | – |
| 5 | Analisis C3/C4 | Membandingkan daya mu dan beta di C3 dan C4 (teori kontralateral) | Galuh |
| 6 | Ekstraksi fitur (CSP) | Filter spasial yang paling membedakan kiri dan kanan | Galuh |
| 7 | Machine learning (LDA) | Klasifikasi kiri/kanan dari fitur CSP | – |
| 8 | Cross-validation | Stratified k-fold berulang, CSP + LDA dilatih ulang di setiap fold | Farrasah |
| 9 | Evaluasi | Metrik lengkap, ambang kebetulan, uji permutasi, pembanding | Farrasah |
| 10 | Kesimpulan | Teks kesimpulan otomatis dari hasil semua tahap | – |
| 11 | Rekap per pasien | Mengumpulkan hasil beberapa pasien | – |

Cara cepat: unggah data atau klik **Pakai data simulasi**, lalu klik **Jalankan semua tahap**.

---

## Tahap 8: Cross-validation

- **Stratified k-fold**: epoch dibagi ke k fold yang seimbang kiri dan kanan. Bergiliran, satu fold diuji dan sisanya dipakai melatih.
- **Pengulangan**: seluruh k-fold diulang dengan pengacakan berbeda, lalu akurasinya dirata-rata.
- **Seed**: angka awal pengacak, supaya hasil bisa diulang persis.
- **Tanpa data leakage**: CSP dan LDA dilatih ulang di setiap fold, hanya dari data latih.
- **Simulasi bergerak**: cross-validation dengan data mini (12 epoch, 2 fitur, 3 fold) yang bisa diputar langkah demi langkah.
- **Bahan belajar**: penjelasan konsep k-fold, stratified, seed, dan leakage.

Pengaturan bawaan: **5 fold × 5 pengulangan, seed 0**, sehingga ada 25 skor akurasi dan 200 tebakan.

## Tahap 9: Evaluasi

- **Metrik lengkap**: akurasi, sensitivitas, spesifisitas, presisi, F1 per kelas, F1 makro, balanced accuracy, Cohen's kappa, dan matriks konfusi gabungan. Kelas **kanan** dianggap positif.
- **Bahan belajar cara menghitung**: setiap rumus memakai angka pasien yang sedang dibuka. Sel matriks yang dipakai akan menyala saat rumusnya disorot.
- **Simulasi ambang keputusan**: ambang LDA bisa digeser untuk melihat perubahan sensitivitas, spesifisitas, kurva ROC, dan AUC.
- **Simulasi dari skor ke matriks konfusi**: epoch uji dimasukkan satu per satu ke matriks.
- **Ambang tebakan acak**: uji binomial (65% untuk 40 epoch).
- **Uji permutasi**: label diacak 50–500 kali untuk menguji apakah akurasi hanya kebetulan.
- **Pembanding**: akurasi dengan data leakage (cara salah) dan model sederhana C3/C4 saja.
- **Teks laporan otomatis**: bisa disalin atau diunduh sebagai .txt.

---

## Contoh hasil: pasien sub-01

| Pemeriksaan | Hasil | Batas |
| --- | --- | --- |
| Akurasi cross-validation | 48,5% ± 13,2 | ≥ 65% |
| Cohen's kappa (200 tebakan) | −0,030 | > 0 |
| Uji permutasi | p ≈ 0,53 | < 0,05 |
| Leakage (cara salah, hanya pembanding) | 89,5% | – |
| Model C3/C4 saja | 67,5% | ≥ 65% |

**Kesimpulan untuk sub-01:** model CSP + LDA belum bisa membedakan imajinasi tangan kiri dan kanan lebih baik daripada menebak asal. Angka 89,5% menunjukkan seberapa besar hasil bisa terlihat bagus kalau pengujiannya bocor.

Sebagai pembanding, paper dataset melaporkan CSP + LDA rata-rata **55,57%** pada 50 pasien.

---

## Keterbatasan

- Hasil di atas hanya untuk **satu pasien** (sub-01). Kesimpulan umum tentang metode perlu diuji pada lebih banyak pasien lewat tahap Rekap per pasien.
- Satu pasien hanya punya 40 trial, sehingga satu fold menguji sekitar 8 epoch dan akurasi per fold sangat bergejolak.
- Model dilatih per pasien (subject-dependent).
- Aplikasi ini adalah **alat belajar**, bukan alat diagnosis.

---

## Sumber

- Liu, H. dkk. (2024). An EEG motor imagery dataset for brain computer interface in acute stroke patients. *Scientific Data*, 11, 131. https://doi.org/10.1038/s41597-023-02787-8
- Dataset: https://doi.org/10.6084/m9.figshare.21679035.v5
