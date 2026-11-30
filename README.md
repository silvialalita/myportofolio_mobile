# MyPortfolio Mobile 

[![CI](https://github.com/silvialalita/myportofolio_mobile/actions/workflows/main.yaml/badge.svg)](https://github.com/silvialalita/myportofolio_mobile/actions/workflows/main.yaml)

**Nama   :** Silvia Lalita Damayanti   |
**NPM    :** 2506621863                |
**Kelas  :** PBP-D                     

Aplikasi mobile portofolio pribadi yang dikembangkan menggunakan Flutter dan bahasa pemrograman Dart. Bagian dari Proyek Individu mata kuliah **Pemrograman Berbasis Platform (PBP)**, Fasilkom UI, Semester Gasal 2026/2027. Aplikasi ini menampilkan portofolio pribadi dan informasi dasar pemilik portofolio.

## Backend
**[myportofolio repository]** https://github.com/silvialalita/myportofolio

## Fitur

- **Profile Information:** Menampilkan informasi NPM, nama lengkap, dan kelas pemilik portofolio.
- **Portfolio Menu:** Menyediakan beberapa menu aksi, seperti Lihat Proyek, Tambah Proyek, dan Logout.
- **Interactive Feedback:** Menampilkan SnackBar ketika pengguna menekan salah satu tombol.
- **Custom UI:** Menggunakan ikon dan warna latar yang berbeda untuk setiap tombol menu.
- **Project & Experience List dan Detail:** Menampilkan daftar proyek dan pengalaman yang pernah dikerjakan atau diikuti, beserta detail informasinya. Data proyek dan pengalaman diambil dari backend Django melalui REST API.
- **Project & Experience Form:** Menyediakan formulir untuk menambahkan data proyek dan pengalaman baru melalui aplikasi, dengan validasi input sebelum data dikirim ke backend melalui REST API.

## Cara Menjalankan

1. Pasang [Flutter SDK](https://docs.flutter.dev/get-started/install) dan IDE (Android Studio / VS Code).
2. Clone repositori ini, lalu masuk ke foldernya.
3. Jalankan perintah berikut:

```bash
flutter pub get      # unduh dependensi
flutter run          # jalankan aplikasi (pilih device: Chrome/emulator)
flutter analyze      # analisis kode, hasil: No issues found!
flutter test         # jalankan widget test
```

## Progres Mingguan
### **Tugas 7**
---
#### **AI Disclosure 🤖**
   Saya menggunakan ChatGPT untuk membantu panduan instalasi dan setup Flutter, memahami requirement serta tahapan pengerjaan Tugas 7, mempelajari konsep dan penggunaan widget Flutter, serta membantu debugging ketika menemukan error. Saya juga menggunakan AI untuk mengevaluasi kesesuaian implementasi dengan requirement tugas. Seluruh kode tetap saya pelajari, sesuaikan, dan uji secara mandiri.
   1. **Panduan Tugas 7** https://chatgpt.com/share/6afacbca-e778-83ec-91cc-135fc3bf5a98 
   2. **Memeriksa Tugas 7** https://chatgpt.com/share/6afacb9c-d468-83ec-aaab-1962c36aab65 
---
#### **Refleksi**
1. **Jelaskan apa yang dimaksud dengan widget tree pada Flutter dan bagaimana hubungan induk-anak (parent-child) bekerja antar-widget!**

   Widget tree adalah struktur hierarki yang menggambarkan bagaimana widget-widget disusun dalam aplikasi Flutter. Setiap widget dapat memiliki satu atau lebih widget anak (child) untuk membentuk tampilan dan mengatur perilaku aplikasi.

   Hubungan parent-child berarti widget induk bertanggung jawab untuk mengatur atau membungkus widget anaknya. Widget anak akan menjadi bagian dari struktur widget induk dan dapat menerima pengaturan seperti ukuran, warna, posisi, maupun tata letak dari induknya. Widget tree memungkinkan tampilan aplikasi dibangun secara terstruktur dan modular. Setiap widget memiliki tanggung jawab masing-masing sehingga kode lebih mudah dipahami dan dikembangkan.

   Contohnya, pada proyek MyPortfolio Mobile, MaterialApp menjadi widget utama yang memiliki MyHomePage sebagai halaman awal. Kemudian, MyHomePage menggunakan Scaffold untuk menyusun halaman, yang memiliki AppBar dan SafeArea sebagai bagian dari tampilannya. Di dalam SafeArea, terdapat Center, ConstrainedBox, SingleChildScrollView, dan Column yang menyusun konten halaman.

2. **Sebutkan semua widget yang kamu gunakan dalam proyek ini dan jelaskan fungsinya masing-masing!**

   - `MaterialApp`: root aplikasi, menyediakan tema Material, halaman awal, dan navigasi.
   - `Scaffold`: kerangka dasar halaman (AppBar, body, dan tempat SnackBar).
   - `AppBar`: bar judul di bagian atas halaman.
   - `SafeArea`: menjaga konten tidak tertutup notch atau tepi layar.
   - `Center` dan `ConstrainedBox`: menengahkan konten dan membatasi lebar maksimum (600) agar rapi di layar lebar.
   - `SingleChildScrollView`: membuat konten bisa di-scroll sehingga tidak overflow di layar kecil.
   - `Column` dan `Row`: menyusun anak secara vertikal dan horizontal.
   - `IntrinsicHeight`: membuat ketiga `InfoCard` dalam satu `Row` sama tinggi.
   - `Expanded`: membagi lebar `Row` secara proporsional (`flex`) kepada anak-anaknya.
   - `Card`: kartu dengan sudut membulat dan bayangan (kartu sambutan dan dasar `InfoCard`).
   - `Padding` dan `SizedBox`: memberi jarak di dalam widget dan antarwidget.
   - `Text` dan `Icon`: menampilkan teks dan ikon.
   - `GridView.count`: menyusun tombol dalam kisi 3 kolom.
   - `Material`: permukaan berwarna dengan sudut membulat sebagai latar `ItemCard`.
   - `InkWell`: area yang bisa ditekan dengan efek percikan (*ripple*) dan memicu `onTap`.
   - `SnackBar` (ditampilkan lewat `ScaffoldMessenger`): pesan singkat di bawah layar saat tombol ditekan.
   - Widget buatan sendiri: `MyApp` (root), `MyHomePage` (halaman utama), `InfoCard` (kartu identitas), `ItemCard` (tombol aksi).

3. **Apa fungsi dari widget MaterialApp? Jelaskan mengapa widget ini umumnya digunakan sebagai root widget pada aplikasi Flutter!**

   MaterialApp merupakan widget yang menyediakan konfigurasi dasar untuk aplikasi Flutter yang menggunakan desain Material Design.

   Fungsi MaterialApp antara lain:
   - Mengatur tema aplikasi melalui properti theme.
   - Menentukan halaman awal aplikasi melalui properti home.
   - Menentukan judul aplikasi melalui properti title.
   - Menyediakan konfigurasi navigasi dan pengelolaan halaman.
   - Menyediakan konteks Material yang dibutuhkan oleh widget seperti Scaffold, AppBar, dan SnackBar.
   
   Dengan menaruhnya di root, semua itu tersedia sekali untuk seluruh widget di bawahnya, dan tampilan aplikasi menjadi konsisten.

4. **Jelaskan perbedaan antara StatelessWidget dan StatefulWidget! Kapan kita sebaiknya memilih StatelessWidget dan kapan harus menggunakan StatefulWidget?**

   - `StatelessWidget` bersifat immutable: tidak memiliki state internal yang berubah, dan tampilannya hanya bergantung pada properti yang diberikan lewat konstruktor. `build` dipanggil ulang hanya ketika parent membangun ulang.
   - `StatefulWidget` memiliki objek `State` terpisah yang bertahan selama widget hidup. Ketika `setState()` dipanggil, Flutter membangun ulang widget tersebut. Ia punya siklus hidup (`initState`, `dispose`, dll.).

   Pilih `StatelessWidget` untuk tampilan yang statis atau hanya bergantung pada input (misalnya, di proyek ini: `MyHomePage`, `InfoCard`, `ItemCard`). Pilih `StatefulWidget` ketika tampilan harus berubah akibat interaksi, waktu, atau data asinkron, misalnya counter, isian form, checkbox, atau animasi. Praktik yang baik: mulai dari Stateless, ubah ke Stateful hanya jika benar-benar ada state yang berubah.

5. **Apa itu BuildContext dan mengapa penting di Flutter? Bagaimana penggunaannya di dalam metode build?**

   `BuildContext` adalah objek yang merepresentasikan posisi suatu widget di dalam widget tree Flutter. `BuildContext` penting karena memungkinkan sebuah widget mengakses informasi dan layanan yang disediakan oleh widget-widget induknya. Melalui `BuildContext`, kita dapat mengakses berbagai fitur Flutter, seperti mengambil tema aplikasi menggunakan `Theme.of(context)`, mendapatkan informasi ukuran layar menggunakan `MediaQuery.of(context)`, menampilkan SnackBar menggunakan `ScaffoldMessenger.of(context)`, dan melakukan navigasi menggunakan `Navigator.of(context)`.
   
   Dalam proyek MyPortfolio Mobile, `BuildContext` digunakan di dalam metode `build()` untuk mengambil warna utama aplikasi yang sudah dikonfigurasi melalui `MaterialApp`, seperti pada kode berikut:

   `backgroundColor: Theme.of(context).colorScheme.primary,`

6. **Jelaskan konsep hot reload di Flutter dan apa perbedaannya dengan hot restart! Kapan kita tidak bisa hanya mengandalkan hot reload dan harus melakukan hot restart atau full restart?**

   - **Hot reload** fitur Flutter yang memungkinkan developer melihat perubahan kode secara langsung tanpa harus menghentikan dan menjalankan ulang aplikasi. Ketika hot reload dilakukan, Flutter memperbarui kode yang berubah dan membangun ulang tampilan yang terdampak, tetapi tetap mempertahankan state aplikasi yang sedang berjalan. Fitur ini berguna ketika melakukan perubahan kecil, seperti mengubah warna, teks, ukuran font, ikon, atau padding pada widget.
   - **Hot restart** memulai ulang aplikasi Flutter dari awal sehingga state aplikasi kembali ke kondisi awal, tetapi proses development masih berjalan. Hot restart diperlukan ketika perubahan kode membutuhkan inisialisasi ulang aplikasi atau tidak dapat diterapkan melalui hot reload.
   - **Full restart** (stop lalu `flutter run` lagi) dilakukan dengan menghentikan aplikasi yang sedang berjalan, kemudian menjalankannya kembali. Full restart biasanya diperlukan ketika terdapat perubahan konfigurasi native, seperti konfigurasi Android atau iOS, penambahan plugin yang membutuhkan konfigurasi native, atau ketika hot reload dan hot restart belum berhasil menerapkan perubahan.

   Dalam pengembangan MyPortfolio Mobile, hot reload dapat digunakan ketika mengubah warna ItemCard, teks, ikon, atau susunan widget karena perubahan tersebut umumnya dapat langsung diterapkan tanpa mengatur ulang aplikasi. Namun, jika perubahan berkaitan dengan inisialisasi aplikasi atau membutuhkan pemuatan ulang state, developer dapat menggunakan hot restart. Jika perubahan melibatkan konfigurasi native atau penambahan plugin yang memerlukan proses build ulang, developer perlu melakukan full restart.

---
---
### **TUGAS 8**
---
#### **AI Disclosure 🤖**
   Saya menggunakan ChatGPT untuk membantu memahami dan melakukan refactoring kode Flutter, termasuk memberikan saran terkait struktur kode dan penggunaan komponen. Saya juga menggunakan ChatGPT untuk membantu mengembangkan tampilan UI, seperti penyesuaian warna tema, font, dan styling komponen.
   
   Strategi yang saya lakukan yaitu memberikan potongan kode dan konteks implementasi yang sedang dikerjakan, kemudian mengajukan pertanyaan mengenai konsep, masalah, dan alternatif perbaikan. Selain itu, ChatGPT juga digunakan untuk membantu meninjau kesesuaian implementasi dengan requirements tugas serta mengidentifikasi kemungkinan error atau masalah yang belum terdeteksi melalui Flutter Analyze. Seluruh saran yang diberikan tetap saya tinjau dan sesuaikan kembali dengan kebutuhan proyek.
   1. **Refactoring di Flutter** https://chatgpt.com/share/6b02e350-3860-83ec-8674-96396e9036a8 
   2. **Mengembangkan Tampilan di Flutter** https://chatgpt.com/share/6b02e35f-b42c-83ec-b1e1-675061d1b405
   3. **Meninjau Tugas 8** https://chatgpt.com/share/6b03d65c-4f38-83ec-950d-5fd2e9468811
---
#### **Refleksi**
1. **Jelaskan perbedaan antara Navigator.push(), Navigator.pushReplacement(), dan Navigator.pop(). Metode apa yang digunakan untuk membuka formulir dari kartu aksi? Jelaskan juga bagaimana opsi Home di drawer membawa pengguna kembali ke halaman utama.**
   - Method `Navigator.push()` menambahkan suatu route ke dalam stack route yang dikelola oleh Navigator. Method ini menyebabkan route yang ditambahkan berada pada paling atas stack, sehingga route yang baru saja ditambahkan tersebut akan muncul dan ditampilkan kepada pengguna.
   - Method `Navigator.pushReplacement()` menghapus route yang sedang ditampilkan kepada pengguna dan menggantinya dengan suatu route. Method ini menyebabkan aplikasi berpindah dari route yang sedang ditampilkan kepada pengguna ke suatu route yang diberikan. Pada stack route yang dikelola Navigator, route lama pada atas stack akan digantikan secara langsung oleh route baru yang diberikan tanpa mengubah kondisi elemen stack yang berada di bawahnya.
   - Method `Navigator.pop()` menghapus route yang sedang ditampilkan kepada pengguna (atau dalam kata lain, route yang berada pada paling atas stack) dari stack route yang dikelola oleh Navigator. Method ini menyebabkan aplikasi untuk berpindah dari route yang sedang ditampilkan kepada pengguna ke route yang berada di bawahnya.
   - Pada aplikasi ini, `Navigator.push()` digunakan untuk membuka formulir dari kartu aksi di halaman utama. Sementara itu, opsi Home pada Drawer menggunakan `Navigator.pushReplacement()` untuk menggantikan halaman formulir dengan halaman utama, sehingga pengguna dapat kembali ke Home melalui Drawer.

2. **Bagaimana susunan Scaffold, AppBar, dan Drawer membantu menjaga struktur halaman tetap konsisten? Berikan satu contoh penggunaan warna tema portofolio di lebih dari satu halaman.**
   - `Scaffold` menyediakan struktur dasar untuk setiap halaman, sedangkan `AppBar` digunakan sebagai bagian header dan `Drawer` sebagai penyedia menu untuk navigasi antar halaman. Susunan komponen yang konsisten membuat tampilan dan navigasi aplikasi menjadi lebih seragam sehingga pengguna tidak perlu mempelajari ulang cara mengakses halaman yang berbeda.
   - Sebagai contoh, warna `primary` dari `ColorScheme` dapat digunakan sebagai warna latar `AppBar` pada halaman Home maupun halaman-halaman Form. Kemudian  warna `surface` dari `ColorScheme` dapat digunakan sebagai warna latar di tiap halaman. Dengan begitu, setiap halaman memiliki identitas warna yang sama karena menggunakan tema yang didefinisikan di `main.dart`.
3. **Mengapa tata letak tersebut dipilih untuk formulir? Jelaskan peran widget pengatur jarak dan widget penggulir ketika ruang layar terbatas.**
   - Saya memilih `Column` untuk menyusun seluruh elemen formulir secara vertikal agar pengguna dapat mengisi setiap input secara berurutan. Widget `Padding` digunakan untuk memberikan jarak di sekitar setiap elemen sehingga formulir lebih rapi dan nyaman digunakan. Sementara itu, `SingleChildScrollView` memungkinkan pengguna menggulir halaman ketika seluruh elemen formulir tidak muat dalam ruang layar yang tersedia, misalnya ketika ukuran layar terbatas atau keyboard sedang terbuka. 

4. **Apa peran GlobalKey<FormState>, validator, dan validate() saat tombol Simpan ditekan? Berikan satu contoh nilai yang ditolak oleh validasi dan jelaskan mengapa memilih jenis input atau papan ketik saja belum cukup.**
   - `GlobalKey<FormState>` digunakan untuk mengakses dan mengelola state dari `Form` melalui variabel `_formKey`. Setiap input yang memerlukan validasi memiliki `validator` yang berisi aturan untuk menentukan apakah nilai yang dimasukkan valid atau tidak. Ketika tombol Save ditekan, `validate()` akan menjalankan seluruh validator pada formulir. Jika terdapat input yang tidak valid, pesan kesalahan akan ditampilkan dan `AlertDialog` tidak akan muncul. Sebaliknya, jika seluruh input valid, aplikasi akan menampilkan `AlertDialog` yang berisi nilai-nilai yang telah dimasukkan pengguna.
   - Sebagai contoh, input Nama Pengalaman yang hanya berisi spasi seperti `"   "` akan ditolak karena validator menggunakan `trim().isEmpty` untuk memastikan bahwa input tidak hanya terdiri dari whitespace. Pemilihan jenis input atau keyboard saja belum cukup karena hanya membantu mengatur cara pengguna memasukkan data, bukan menjamin bahwa data tersebut memenuhi aturan validasi yang ditentukan oleh aplikasi.
---
---
### **TUGAS 9**
---
#### **AI Disclosure 🤖**
Saya menggunakan Claude untuk membantu memahami alur integrasi backend Django REST Framework dengan Flutter, mulai dari pembuatan model `@JsonSerializable`, penyusunan `ApiClient` dan `ApiException`, penerapan `FutureBuilder`, serta alur autentikasi berbasis token melalui `ensureLoggedIn(context)` dan penanganan status 401. Claude juga membantu saya memahami konsep di balik pipeline CI/CD. 

Strategi yang saya lakukan yaitu memberikan potongan kode, pesan error, dan konteks implementasi yang sedang dikerjakan, kemudian mengajukan pertanyaan mengenai konsep, penyebab masalah, dan alternatif perbaikan, bukan sekadar meminta kode jadi. Saya juga menggunakan AI untuk meninjau kesesuaian implementasi dengan checklist dan rubrik tugas, serta mengidentifikasi kemungkinan error yang belum terdeteksi oleh `flutter analyze`. 

Saran dari AI tidak selalu langsung sesuai dengan proyek saya. Oleh karena itu, seluruh saran yang diberikan tetap saya tinjau, serta saya sesuaikan kembali dengan kebutuhan proyek.

**Flutter Backend Integration, Authentication, and CI/CD** https://claude.ai/share/8cb0eae9-931c-468b-ad2c-c831c859f7b8 

---
#### **Refleksi**
1. **Mengapa kita menggunakan `@JsonSerializable(fieldRename: FieldRename.snake)` dan `@JsonKey(includeToJson: false)` alih-alih mengirim objek `Map<String, dynamic>` mentah langsung dari widget? Jelaskan satu bug yang dicegah atau dapat dicegah oleh pendekatan ini pada model bagianmu.**

   `@JsonSerializable(fieldRename: FieldRename.snake)` digunakan agar proses konversi objek Dart ke JSON dan sebaliknya dilakukan secara otomatis dan konsisten. `fieldRename: FieldRename.snake` mengubah nama atribut Dart yang menggunakan camelCase menjadi snake_case sesuai format Django REST Framework. Sementara itu, `@JsonKey(includeToJson: false)` digunakan untuk mengecualikan atribut tertentu ketika objek dikirim ke API.

   Contohnya pada model Project dan Experience, atribut id diberi anotasi tersebut karena ID dibuat oleh backend Django, sehingga tidak perlu dikirim ketika membuat objek Project atau Experience baru. Pendekatan ini mencegah bug seperti kesalahan penamaan atribut JSON, misalnya projectUrl terkirim padahal backend mengharapkan project_url. Selain itu, kita juga mencegah pengiriman id yang seharusnya dibuat secara otomatis oleh backend.

2. **Mengapa `Future` yang diteruskan ke `FutureBuilder` harus diinisialisasi di dalam `initState()` alih-alih langsung di dalam `build()`, dan mengapa `ApiClient` sebaiknya melempar `ApiException` daripada mengembalikan null pada respons HTTP non-2xx?**

   `Future` diinisialisasi di `initState()` agar API hanya dipanggil sekali ketika halaman pertama kali dibuat, bukan setiap widget melakukan rebuild (request berulang) sehingga penggunaan resource lebih efisien. `ApiException` digunakan agar error HTTP non-2xx dapat dikenali dan ditangani dengan jelas, termasuk status code dan pesan error. Jika hanya mengembalikan null, informasi mengenai kegagalan request dan status HTTP dapat menjadi tidak jelas dan menyebabkan proses debugging lebih sulit.

3. **Bandingkan `SessionAuthentication` milik Django (dari Tutorial 04/07) dengan `TokenAuthentication` milik DRF (dari Tutorial 10). Mengapa myportfolio_mobile menggunakan `TokenAuthentication` sementara `SessionAuthentication` tetap diaktifkan pada backend Django?**
   
   Keduanya sama-sama merupakan metode autentikasi yang digunakan untuk memastikan bahwa request berasal dari pengguna yang sudah terautentikasi. Bedanya, `SessionAuthentication` menggunakan session dan cookie yang disimpan oleh Django dan browser. Metode ini cocok untuk autentikasi di website. Sedangkan `TokenAuthentication` menggunakan token yang dikirim melalui HTTP header `Authorization`. Metode ini lebih sesuai untuk aplikasi mobile karena aplikasi dapat menyimpan token setelah login dan menggunakannya pada request berikutnya, oleh sebab itu myportfolio_mobile menggunakan `TokenAuthentication`. `SessionAuthentication` tetap aktif agar backend masih bisa melayani autentikasi berbasis session melalui browser.

   Jadi, keduanya tidak bersifat saling menggantikan. Backend dapat mendukung kedua metode autentikasi sekaligus, `SessionAuthentication` untuk mengakses backend melalui browser, sedangkan aplikasi mobile menggunakan `TokenAuthentication` sesuai kebutuhan komunikasinya.

4. **Jelaskan peran job `build` (`very_good_workflows`) dan `build_apk` dalam pipeline `.github/workflows/main.yaml` milikmu (termasuk pemeriksaan apa saja yang dijalankan `very_good_workflows` di balik layar). Mengapa berkas `*.g.dart` dimasukkan ke `.gitignore` meskipun CI membutuhkannya untuk menganalisis dan membangun aplikasi?**
   - `build`: menjalankan setup Flutter dan instalasi dependencies, generate file JSON serialization menggunakan build_runner, formatting, analyze, dan testing menggunakan very_good_workflows untuk melakukan pemeriksaan kualitas kode Flutter secara otomatis.
   - `build_apk`: membangun aplikasi menjadi APK release dan menyimpan hasilnya sebagai artifact. Job ini berjalan setelah build berhasil. Urutan prosesnya adalah:
      1. Checkout source code dari repository.
      2. Setup Flutter.
      3. Install dependencies menggunakan flutter pub get.
      4. Generate file JSON serialization menggunakan build_runner.
      5. Build aplikasi menggunakan flutter build apk --release.
      6. Upload hasil APK sebagai artifact dengan nama app-release-apk.

   File *.g.dart dimasukkan ke .gitignore karena dihasilkan otomatis oleh `json_serializable` dan `build_runner`. Kita memasukkannya ke `.gitignore` agar repository tidak dipenuhi file hasil generate dan menghindari risiko perbedaan antara file generated dengan kode sumber model yang sebenarnya. CI tetap bisa menggunakannya karena file tersebut dibuat ulang melalui `dart run build_runner build --delete-conflicting-outputs` sebelum proses analisis dan build.