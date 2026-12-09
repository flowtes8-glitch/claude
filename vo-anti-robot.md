# VO Anti-Robot

Dipakai kalau user butuh suara AI (Mode B, atau narasi tambahan). Rahasianya: ganti-ganti suara tidak membuat VO natural, yang membuat beda adalah arahan cara baca (style).

## Menulis arahan seperti mengarahkan aktor
1. **Siapa, ngomong ke siapa.** Contoh: "seperti kreator yang curhat ke teman".
2. **Tempo.** Cepat atau pelan, jeda antarkalimat pendek atau panjang.
3. **Emosi di kalimat penting.** Kutip kalimatnya, tulis cara bacanya: kaget, ketawa kecil, berbisik, tegas.

Kurang: "santai". Pas: "Bacakan seperti orang curhat ke teman, santai, bukan seperti iklan."

Belum pas? Ubah style-nya, naskahnya jangan diutak-atik. Kata salah baca? Tulis cara bacanya di style (misalnya "AI" dibaca "ei-ai").

## Naskah
Bahasa lisan, satu kalimat per baris, maksimal 14 kata, tanpa emoji atau tanda kurung. Tulis angka dan singkatan sesuai cara ucapnya.

## Google AI Studio (gratis)
aistudio.google.com → Playground → model Gemini TTS → "Turn text into natural-sounding speech" → tempel naskah di kolom teks → pilih karakter suara di Speaker 1 → hapus isi kolom style di sebelah nama speaker, tempel style → Run → unduh. Nama model dan tampilan bisa berubah, cek di layar user.

Prompt untuk membuat naskah + style (jawab dengan judul STYLE lalu NASKAH):
> Bikinin naskah VO + style instructions buat Google AI Studio. Topik: [..]. Durasi: [45] detik. Gaya: [santai, pakai aku–kamu]. Naskah: bahasa lisan, satu kalimat per baris, maks 14 kata, tanpa emoji atau tanda kurung. Style: satu paragraf, tulis kayak sutradara ngarahin aktor: siapa ngomong ke siapa, temponya, emosi di kalimat penting (kutip kalimatnya), dan cara baca istilah asing.

## ElevenLabs
Tidak ada kolom style, arahan ditulis di naskah dalam [kurung siku], bahasa Inggris, tepat sebelum kalimatnya, satu tag tiap 1–3 kalimat. Jeda pakai titik-titik (...). Pakai model Eleven v3 atau lebih baru (model lama tidak membaca tag), bahasa Indonesian. Tag umum: [excited], [curious], [surprised], [calm], [laughs], [sighs], [whispers], [softly]. Tag tidak berefek? Geser Stability ke arah Creative. Kuota gratis sekitar 10.000 karakter per bulan. Clone suara hanya suara sendiri atau yang sudah memberi izin.

## Contoh kalimat sama, dua alat
- AI Studio — Style: "Bacakan seperti orang yang kaget dan tidak percaya waktu dengar kabar seru dari teman. Santai, tempo cepat. 'Loh' diucapkan kaget, nada naik di kata 'video', lalu tertawa kecil di 'Gokil sih'. Ucapkan 'AI' sebagai 'ei-ai'." Naskah: "Loh, AI bisa bikin animasi? Sampai jadi video? Gokil sih."
- ElevenLabs: "[surprised] Loh, AI bisa bikin animasi? [excited] Sampai jadi video? [laughs] Gokil sih."

Kamu tidak bisa membuat suara sendiri di sini (TTS biasanya tidak ada). Buatkan naskah + style/tag, user yang menghasilkan suaranya lalu mengunggah.
