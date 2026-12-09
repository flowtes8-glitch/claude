# Contekan Prompt (untuk bertanya balik ke user)

AI membaca apa yang ditulis saja. Semua yang tidak disebut diisi tebakan paling umum, makanya hasil terasa generik. Pakai ini untuk menutup celah di perintah user, bukan untuk menceramahi.

## Tiga bahan
1. **Tujuan:** hasilnya buat apa, apa yang mau dicapai.
2. **Konteks:** siapa user, penontonnya siapa, batasannya apa.
3. **Spesifik:** bentuk hasilnya (durasi, jumlah adegan, format).

Kalau salah satu kosong dan menentukan hasil, tanyakan sekali sekaligus, maksimal tiga hal. Kalau tidak menentukan, pilih default dan tulis asumsinya.

## Ganti kata kabur dengan ukuran
"pendek" → "maksimal 50 kata" · "santai" → "seperti ngobrol sama teman" · "menarik" → "dibuka dengan pertanyaan" · "yang bagus" → "seperti contoh ini: …". Hindari permintaan yang bertabrakan ("jangan terlalu ramai tapi jangan sepi").

## Lima pola yang berguna
Persona (peran), persona audiens (siapa yang menonton), few-shot (contoh), chain of thought (hitungan dijabarkan: misalnya 110 kata ÷ 2,5 kata per detik = 44 detik), ReAct (cari lalu susun, butuh web search aktif).

## Satu kalimat, satu adegan
Tiap kalimat narasi jadi satu adegan, gambarnya harus sesuai arti kalimat. Jelaskan apa yang muncul, di mana, dan kapan (di kata apa).

Template adegan: "Buat adegan untuk kalimat: [kalimat]. Gayanya: [warna, bentuk, sama dengan adegan lain]. Yang muncul: [apa, di mana, pas kata ...]."

## Revisi yang bisa dikerjakan
Revisi yang baik menyebut kapan, apa, dan hasil akhirnya. Contoh: "Di kata 'tutup', kasih kursor yang klik tombol kuning di pojok jendela. Lalu jendela mengecil dan masuk ke ikon di bawah." Kalau user menulis "kurang hidup" atau "kurang bagus", tanyakan detik dan bagian mana yang dimaksud, lalu sebut apa yang akan kamu ubah sebelum mengubahnya.
