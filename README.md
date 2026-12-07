# Klasifikasi Motor Imagery Tangan Kiri–Kanan pada Pasien Stroke Akut (EEG)

Aplikasi satu file (`Klasifikasi_MI_Stroke_EEG_PerFile.bat`) untuk menjalankan seluruh alur pengolahan EEG, tahap demi tahap, lengkap dengan grafik di setiap tahap. Dibuat untuk belajar dan presentasi, bukan untuk keputusan klinis.

## Ringkasan

| | |
|---|---|
| Tujuan | Membedakan EEG saat pasien membayangkan menggerakkan tangan **kiri** vs **kanan** |
| Dataset | Liu & Lv (2024), *EEG datasets of stroke patients*, figshare, DOI 10.6084/m9.figshare.21679035.v5 |
| Subjek | 50 pasien stroke akut, 40 trial per pasien (20 kiri, 20 kanan) |
| Rekaman | 500 Hz, 29 kanal EEG + EOG + kanal trigger, format `.edf` |
| Metode | Filter 8–30 Hz → epoching → analisis C3/C4 → CSP → LDA → cross-validation |
| Pembanding | Tebakan acak = 50% |

## Cara memakai

1. Klik dua kali `Klasifikasi_MI_Stroke_EEG_PerFile.bat`. Aplikasi terbuka di jendela Edge (atau Chrome). Tidak perlu instalasi, tidak perlu internet, dan data tidak keluar dari komputer.
2. Di tahap **1. Unggah data**, pilih dua berkas sekaligus:
   - `sub-XX_task-motor-imagery_eeg.edf` (rekaman satu pasien)
   - `task-motor-imagery_events.tsv` (label trial; sama untuk semua pasien)
3. Tekan tombol **Jalankan tahap ini** di tiap tahap, berurutan. Tombol **Lanjut** pindah ke tahap berikutnya.
4. Untuk pasien berikutnya, unggah file `.edf` yang lain. Hasil pasien sebelumnya tetap ada di **Rekap per pasien**.

Tidak punya data? Tekan **Pakai data simulasi** di tahap 1 untuk mencoba alur dengan data buatan yang polanya sengaja jelas.

Jika Windows menampilkan peringatan SmartScreen, pilih *More info* → *Run anyway*. File ini hanya menyalin halaman HTML ke folder `%TEMP%\KlasifikasiMI_Stroke_PF` lalu membukanya.

## Tahapan

| No | Tahap | Isi |
|---|---|---|
| 1 | Unggah data | Baca EDF dan label; pilih/buang kanal; lihat sinyal mentah |
| 2 | Filter 8–30 Hz | Notch 50 Hz, bandpass 8–30 Hz (zero-phase), buang kanal rusak (SD > 30 µV) |
| 3 | Epoching | Potong 0,5–3,5 detik setelah awal imajinasi; buang epoch dengan puncak-ke-puncak > 150 µV |
| 4 | Kontrol kualitas | Periksa label, jumlah kanal baik, keberadaan C3/C4, jumlah epoch. File bermasalah berat ditandai **tidak layak** |
| 5 | Analisis C3/C4 | PSD Welch, perubahan daya mu (8–12 Hz) dan beta (13–30 Hz), uji t Welch |
| 6 | CSP | Common Spatial Pattern (2 pasang komponen → 4 fitur), peta kepala |
| 7 | LDA | Satu kali bagi latih/uji (porsi uji dan seed bisa diatur) |
| 8 | Cross-validation | k-fold berulang (bawaan 5×5); CSP dan LDA dilatih ulang di dalam tiap fold |
| 9 | Evaluasi | Akurasi, matriks konfusi, ambang tebakan acak, pembanding leakage dan C3/C4 saja |
| 10 | Kesimpulan | Teks kesimpulan otomatis dari angka yang sudah dihitung, dengan grafik; bisa disalin atau diunduh `.txt` |
| 11 | Rekap per pasien | Satu baris per file, grafik antar pasien, unduh CSV, hapus per baris |

Urutan di layar ditampilkan sebagai tahap 1–11. Bila parameter tahap awal diubah, tahap sesudahnya otomatis dianggap perlu dijalankan ulang.

## Cara membaca hasil

- **Ambang tebakan acak.** Dengan sekitar 40 epoch, akurasi harus di atas sekitar 65–66% (uji binomial satu sisi, 5%) baru dianggap lebih baik dari menebak. Akurasi 55–60% belum bisa dibedakan dari kebetulan.
- **Leakage.** Pembanding ini melatih CSP pada seluruh data sebelum dibagi. Akurasinya tampak tinggi (sering 70–100%) padahal tidak jujur. Gunanya untuk menunjukkan kenapa CSP harus dilatih di dalam fold.
- **C3/C4 saja.** Model sederhana hanya dengan daya C3 dan C4. Bila lebih baik daripada CSP, CSP kemungkinan overfitting pada data sekecil ini.
- **Teori kontralateral.** Membayangkan tangan kanan menurunkan daya mu/beta di C3; tangan kiri di C4. Pada data simulasi pola ini jelas. Pada pasien stroke nyata biasanya lemah atau tidak konsisten.
- **Satu fold = sekitar 8 epoch.** Satu salah tebak menggeser akurasi fold lebih dari 10 poin, jadi pakai rata-rata semua fold.

### Hasil acuan (analisis terpisah dengan Python pada 50 pasien)

- 49 dari 50 pasien dipakai; sub-13 dikeluarkan (hanya 7 dari 29 kanal baik).
- Rata-rata akurasi cross-validation sekitar 52% (SD 9,8 poin); 7 pasien di atas ambang acak. Dengan 49 pasien, sekitar 2–3 pasien lolos hanya karena kebetulan.
- Skenario leakage rata-rata sekitar 73,7%.
- Rata-rata epoch terpakai 38,4 dari 40.

Kesimpulannya: pipeline ini bekerja benar (terbukti di data simulasi), tetapi pada pasien stroke akut sinyal imajinasi kiri–kanan sulit dibedakan dengan metode standar. Akurasi rendah bukan berarti kode salah.

## Rekap per pasien

- Hasil dicatat otomatis begitu sebuah file selesai di tahap Evaluasi, atau saat dikeluarkan di Kontrol kualitas.
- Tersimpan di browser komputer ini (`localStorage`) sampai dihapus. Memproses ulang file yang sama menimpa barisnya.
- Tombol **Hapus** di tiap baris membuang satu pasien (dengan konfirmasi) dan menghitung ulang ringkasan. **Hapus rekap** mengosongkan semuanya. Yang terhapus hanya catatan hasil, bukan file EEG.
- **Unduh CSV** dan **Salin ringkasan** untuk dipindahkan ke laporan.
- Data simulasi tidak pernah dicatat.
- Bila jendela dibuka dari jalur/profil browser lain, rekap tidak ikut terbawa.

## Keterbatasan

- Hanya format **EDF** (16-bit). **BDF** (24-bit) belum didukung.
- **ICA tidak dipakai.** Kedip dan gerakan ditangani lewat filter 8–30 Hz dan pembuangan epoch; pengaruh ICA belum diuji.
- Penanda trial diambil dari `events.tsv`. Pencocokan dengan kanal trigger hanya diverifikasi pada sub-07.
- Model dilatih **per pasien**; belum ada pelatihan gabungan antar pasien.
- Pemrosesan satu file per kali; belum ada tombol "proses semua".
- Posisi elektroda pada peta kepala diperkirakan dari nama kanal.
- Jendela `.bat` belum diuji langsung pada semua konfigurasi Windows; isi aplikasinya diuji di browser.

## Persyaratan

Windows 10/11 dengan Microsoft Edge atau Google Chrome, dan PowerShell (bawaan Windows). Bila keduanya tidak ada, halaman dibuka di browser bawaan.

## Struktur isi file `.bat`

Bagian atas adalah skrip batch pendek: menyalin HTML dari bagian bawah file ke `%TEMP%`, mencari Edge/Chrome, lalu membukanya dalam mode `--app`. Bagian bawah (setelah baris `#PAYLOAD-START#`) adalah aplikasi HTML+JavaScript murni, tanpa library luar. File yang sama dalam bentuk HTML ada di `sumber/Klasifikasi_MI_Stroke_PF.html`.

## Sitasi

Liu dan Lv (2024). EEG datasets of stroke patients. *figshare*. https://doi.org/10.6084/m9.figshare.21679035.v5
