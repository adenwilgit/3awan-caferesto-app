# ☕ 3awan Cafe & Resto App (Frontend Flutter)

Aplikasi mobile untuk pemesanan menu di **3awan Cafe & Resto**.
Dibangun menggunakan **Flutter** dan terhubung ke **Flask REST API** (backend).

---

## 🚀 Teknologi yang Digunakan

* Flutter 3.x (SDK terbaru)
* Dart
* Provider (state management)
* HTTP (koneksi API)
* Google Fonts
* Railway API backend (Flask + PostgreSQL)

---

## 📱 Fitur Utama

✅ Tampilkan daftar menu dari API
✅ Filter kategori **Makanan / Minuman / Semua**
✅ Pencarian menu secara real-time
✅ Detail menu dengan gambar, harga, dan kategori
✅ Tambah & hapus item dari keranjang
✅ Tombol keranjang mengambang (floating cart)
✅ Pull-to-refresh daftar menu
✅ Responsif di web & perangkat Android

---

## 📂 Struktur Folder

```
3awan_caferesto_app/
│
├── lib/
│   ├── models/
│   │   ├── cart_item.dart
│   │   └── menu_model.dart
│   ├── pages/
│   │   ├── home_page.dart
│   │   ├── food_page.dart
│   │   ├── drink_page.dart
│   │   ├── cart_page.dart
│   │   └── menu_detail_page.dart
│   ├── providers/
│   │   ├── cart_provider.dart
│   │   └── menu_provider.dart
│   ├── services/
│   │   └── api_service.dart
│   ├── widgets/
│   │   ├── menu_card.dart
│   │   └── cart_floating_button.dart
│   └── main.dart
│
├── android/                # Konfigurasi Android
├── ios/                    # Konfigurasi iOS
├── web/                    # Konfigurasi Flutter Web
└── README.md
```

---

## ⚙️ Instalasi & Menjalankan Aplikasi

1. Pastikan sudah menginstal **Flutter SDK**

   ```bash
   flutter --version
   ```

2. Clone project

   ```bash
   git clone https://github.com/adenwilgit/3awan-caferesto-api.git  
   cd 3awan_cafereesto_app
   ```

3. Install dependencies

   ```bash
   flutter pub get
   ```

4. Jalankan aplikasi (mode debug)

   ```bash
   flutter run
   ```

5. Build APK release (opsional)

   ```bash
   flutter build apk --release
   ```

---

## 🔗 Koneksi ke API

Pastikan file `api_service.dart` memiliki URL seperti berikut:

```dart
final String baseUrl = "https://3awan-caferesto-api.up.railway.app/api/menus";
```

> Jika kamu menjalankan backend di lokal, ubah ke:
>
> ```dart
> final String baseUrl = "http://127.0.0.1:5000/api/menus";
> ```

---

## 🧩 Integrasi dengan Backend

Frontend ini terhubung ke backend Flask API yang berisi endpoint:

| Method | Endpoint          | Deskripsi        |
| ------ | ----------------- | ---------------- |
| GET    | `/api/menus`      | Ambil semua menu |
| POST   | `/api/menus`      | Tambah menu baru |
| PUT    | `/api/menus/<id>` | Update menu      |
| DELETE | `/api/menus/<id>` | Hapus menu       |

---

## 🧠 Tips Penggunaan

* Jika gambar tidak tampil di web, pastikan API di Railway aktif.
* Jika muncul `TimeoutError`, backend di Railway sedang “sleep” — coba refresh API di dashboard Railway.
* Kamu juga bisa menggunakan fitur **pull-to-refresh** di `HomePage` untuk memuat ulang data menu.

---

## ✨ Author

**Aden Wilgit**
📧 Email: [adenwildanzamzami@gmail.com](mailto:adenwildanzamzami@gmail.com)
🚀 Backend API: [3awan-caferesto-api.up.railway.app](https://3awan-caferesto-api.up.railway.app)
