# Vxelz UI Viewer

Visual viewer **read-only** untuk Minecraft Bedrock JSON UI. Aplikasi berjalan di browser Windows menggunakan React, TypeScript, Vite, dan DOM renderer. Tidak perlu Minecraft, backend, atau Android Studio.

> Catatan kompatibilitas: Minecraft Bedrock JSON UI memiliki banyak ekspresi, binding, factory, control inheritance, dan perilaku runtime yang bergantung pada game. Viewer ini merender struktur serta properti statis yang dikenali dan menandai properti dinamis atau tipe yang belum didukung. Hasilnya adalah pendekatan visual, bukan replika engine Minecraft 1:1.

## Fitur

- Import satu atau beberapa file `.json` melalui tombol atau drag-and-drop.
- Import ZIP Resource Pack untuk mencari file PNG dan `ui_texture_map.json`.
- Mencoba membaca file JSON di dalam folder `ui/` pada Resource Pack ZIP.
- Renderer DOM untuk panel, stack panel, label, image, button, progress bar, dan fallback control.
- Resolusi landscape/portrait, pilihan resolusi, zoom in/out/reset.
- Inspector read-only untuk properti elemen yang dipilih.
- Peringatan untuk expression/binding yang belum dievaluasi, referensi yang tidak ditemukan, dan tipe kontrol yang belum memiliki renderer.
- File diproses lokal di browser; tidak diunggah ke server.
- GitHub Actions untuk deployment GitHub Pages.

## Menjalankan di Windows

Tersedia juga file `JALANKAN-VXELZ-UI-VIEWER.bat` untuk membuka aplikasi lewat Windows. File tersebut memeriksa Node.js, memasang dependency ketika folder `node_modules` belum ada, lalu menjalankan Vite dan membuka browser.

### 1. Pasang Node.js

Pasang **Node.js 20 LTS** dari situs resmi Node.js: https://nodejs.org/ . Setelah instalasi, buka PowerShell baru.

Pastikan Node dan npm terdeteksi:

```powershell
node --version
npm --version
```

### 2. Buka folder proyek

Ekstrak ZIP proyek ini, lalu buka folder `vxelz-ui-viewer` di File Explorer. Dari folder itu, klik kanan dan pilih **Open in Terminal**, atau jalankan:

```powershell
cd path\to\vxelz-ui-viewer
```

### 3. Install dan jalankan

```powershell
npm install
npm run dev
```

Vite akan menampilkan alamat lokal, biasanya `http://localhost:5173`. Buka alamat tersebut di Chrome atau Edge.

Untuk menghentikan server lokal, tekan `Ctrl + C` di terminal.

### 4. Build versi production

```powershell
npm run build
```

Hasil build berada di folder `dist/`. Untuk melihat hasil build secara lokal:

```powershell
npm run preview
```

## Upload ke GitHub

1. Buat repository GitHub baru.
2. Upload **isi folder proyek** ini, termasuk folder `.github`.
3. Pastikan nama branch utamanya `main`.
4. Buka **Settings → Pages** dan pilih **GitHub Actions** sebagai Build and deployment source.
5. Push perubahan ke `main`, atau jalankan workflow **Deploy Vxelz UI Viewer to GitHub Pages** dari tab Actions.

Workflow `.github/workflows/deploy.yml` akan menjalankan `npm install`, `npm run build`, lalu menerbitkan folder `dist` ke GitHub Pages.

## Cara menggunakan

1. (Opsional) Coba `examples/sample-ui.json` untuk melihat contoh render.
2. Pilih **Import JSON files** untuk memasukkan file JSON UI.
3. Pilih file di daftar kiri untuk menampilkannya.
4. Klik elemen di layar preview untuk melihat propertinya di JSON Inspector.
5. Import Resource Pack ZIP bila file UI menggunakan gambar/ikon dari pack tersebut.
6. Gunakan Landscape/Portrait, resolusi, dan zoom untuk mengatur tampilan preview.
7. Buka tab **Warnings** di Inspector untuk melihat properti yang belum didukung.

## Batasan renderer saat ini

- Parser mengurai kontrol top-level, nested `controls`, referensi `name@namespace.control`, serta mencoba mewarisi properti kontrol referensi.
- Binding, ekspresi `$...`, localization key `#...`, dan nilai runtime tidak dieksekusi. Indikator/peringatan ditampilkan jika terdeteksi.
- Anchor/offset dasar, ukuran angka/persen, warna array/hex/RGB, alpha, font size/style, alignment, layer, dan beberapa border ditampilkan secara pendekatan.
- Texture resolver memeriksa path langsung, folder `textures/ui/`, alias atlas, dan suffix path dalam ZIP. Atlas UV/cropping dan sprite sheet belum dirender sebagai potongan gambar.
- Berbagai tipe khusus Minecraft (misalnya factory, custom renderer, binding-driven state, scrolling, nine-slice, grid, dan animasi) belum direplikasi secara penuh.
- Properti JSON yang belum dikenali tetap tersedia di Inspector dan tidak dianggap berhasil dievaluasi.

## Struktur proyek

```text
vxelz-ui-viewer/
├── .github/workflows/deploy.yml
├── src/
│   ├── components/ControlRenderer.tsx
│   ├── lib/parser.ts
│   ├── lib/rendering.ts
│   ├── lib/textures.ts
│   ├── App.tsx
│   ├── main.tsx
│   ├── styles.css
│   └── types.ts
├── index.html
├── package.json
├── tsconfig*.json
└── vite.config.ts
```

## Lisensi

Source code proyek ini disediakan untuk penggunaan dan pengembangan pribadi. Minecraft dan Minecraft Bedrock adalah merek dagang pemiliknya masing-masing; proyek ini bukan produk resmi Mojang atau Microsoft.
