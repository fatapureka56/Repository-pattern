# SecureSpace — RPL & Keamanan Kode

Aplikasi Flutter praktikum dengan login demo, dashboard, Repository pattern,
REST API JSONPlaceholder, dependency injection sederhana, validasi input,
logging terstruktur, dan unit test.

## Fitur aplikasi

- **Login demo** dengan validasi email dan password. Password minimal 8 karakter,
  mengandung huruf kapital, angka, dan simbol. Login ini bersifat lokal untuk
  demonstrasi UI dan validasi; belum terhubung ke layanan autentikasi server.
- **Dashboard** dengan navigasi ke Post Explorer dan User Directory.
- **Post Explorer** mengambil data dari `GET /posts` melalui
  `PostRepository` → `PostRepositoryImpl` → `ApiService`.
- **User Directory** mengambil data pengguna melalui UserRepository.
- **DependencyScope** (InheritedWidget) menyediakan dependency ke widget tree.
  `DependencyInjector` mengelola singleton `ApiService` dan instance repository.
- **Validators** menyediakan validasi email, teks, nomor telepon, URL, password,
  serta sanitasi input HTML.
- **Logger** menyediakan level debug, info, warning, dan error; output hanya
  ditampilkan ketika `kDebugMode` aktif. Jangan masukkan password, token, atau
  data sensitif ke dalam pesan log.

## Menjalankan aplikasi

1. Pastikan Flutter SDK dan Android device/emulator tersedia.
2. Salin `.env.example` menjadi `.env` pada root project.
3. Pastikan `BASE_URL=https://jsonplaceholder.typicode.com` tersedia di `.env`.
4. Jalankan perintah berikut:

   ```bash
   flutter pub get
   flutter test
   flutter run
   ```

## Catatan keamanan

- `API_KEY` pada contoh hanyalah placeholder; JSONPlaceholder tidak membutuhkan
  API key.
- File `.env` yang dimasukkan sebagai asset aplikasi mobile dapat diekstrak.
  Jangan menyimpan secret produksi di dalam aplikasi. Secret sebenarnya harus
  disimpan dan digunakan di backend.
- Validasi di sisi client membantu pengalaman pengguna, tetapi validasi dan
  otorisasi tetap wajib dilakukan di server.
- Login demo tidak memverifikasi identitas pengguna dan tidak boleh dipakai
  sebagai mekanisme autentikasi produksi.
