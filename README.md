![CI](https://github.com/fahiraryhanabila/myportofolio_mobile/actions/workflows/main.yaml/badge.svg)

# myportofolio_mobile

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Tentang Aplikasi
**MyPortofolio Mobile** merupakan sebuah aplikasi portofolio personal berbasis Flutter, guna memenuhi tugas individu (*Individual Assignment*) mata kuliah Pemrograman Berbasis Platform (PBP). Aplikasi ini dikembangkan sebagai versi *mobile* dari proyek portofolio berbasis Django dan terhubung ke backend tersebut melalui Django REST Framework (DRF).

**Identitas**
- **Nama    :** Fahira Ryhanabila
- **NPM     :** 2506623660
- **Kelas   :** PBP E

### Fitur Halaman Utama
- **Halaman utama:** InfoCard (NPM, Name, Class) dan ItemCard (Lihat Skills, Lihat Experience, Lihat Education, Tambah Experience, Tambah Education, Login, Logout).
- **Experience dan Education:** daftar (publik, tanpa login) dengan *pull-to-refresh*, state loading, error (tombol Retry), dan kosong, serta halaman detail.
- **Autentikasi token:** Login ke Django (`/api/v1/auth/token/`), token disimpan di memori (`AuthState`), dan Logout mencabut token di server.
- **Route guard:** Tambah Experience/Education memerlukan login lewat `ensureLoggedIn(context)`. Operasi baca bersifat publik, operasi tulis memerlukan token.
- **Penanganan sesi habis:** jika token ditolak server, sesi dihapus dan pengguna diminta login ulang.
- **CI/CD:** GitHub Actions (`very_good_workflows`) dan unggah APK release sebagai artefak `app-release-apk`.

> Catatan: kartu "Lihat Skills" belum terhubung ke API (hanya menampilkan SnackBar).

### Backend
- **Repositori backend Django:** https://github.com/fahiraryhanabila/myportofolio

| Method | Path | Autentikasi | Tujuan |
|---|---|---|---|
| GET | `/api/v1/experiences/` | Publik | Daftar experience |
| POST | `/api/v1/experiences/` | `Authorization: Token <key>` (superuser) | Tambah experience |
| GET | `/api/v1/education/` | Publik | Daftar education |
| POST | `/api/v1/education/` | `Authorization: Token <key>` (superuser) | Tambah education |
| POST | `/api/v1/auth/token/` | Publik | Tukar username + password dengan token |
| POST | `/api/v1/auth/logout/` | `Authorization: Token <key>` | Cabut token |

### Framework, Assets & Credits
- **Framework & Bahasa Pemograman:** Flutter dan Dart.
- **Paket:** `http`, `provider`, `json_annotation`, `json_serializable`, `build_runner`, `material_ui`.
- **Roboto** (font bawaan Material) dan **Material Icons** (ikon bawaan Flutter).

### Cara Menjalankan

1. Pasang [Flutter SDK](https://docs.flutter.dev/get-started/install) dan pastikan `flutter doctor` tidak menunjukkan masalah.
2. Jalankan backend Django (dari repositori backend):
   ```bash
   pip install -r requirements.txt
   python manage.py migrate
   python manage.py runserver
   ```
   Buat akun superuser untuk login: `python manage.py createsuperuser`.
3. Clone repositori ini dan unduh dependensi:
   ```bash
   git clone https://github.com/fahiraryhanabila/myportofolio_mobile.git
   cd myportofolio_mobile
   flutter pub get
   ```
4. Hasilkan berkas `*.g.dart` (model JSON). Berkas ini diabaikan Git, jadi wajib dijalankan setelah clone dan setiap model berubah:
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
5. Jalankan aplikasi dengan URL API yang sesuai:
   ```bash
   # Chrome / Web (backend lokal)
   flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000

   # Emulator Android (default: http://10.0.2.2:8000)
   flutter run

   # Backend yang sudah di-deploy
   flutter run -d chrome --dart-define=API_BASE_URL=https://<url-deploy>
   ```
6. Cek kualitas kode:
   ```bash
   dart format .
   flutter analyze lib test
   ```

**Build APK release:**
```bash
flutter build apk --release --dart-define=API_BASE_URL=https://<url-deploy>
```

### Struktur Kode

File utama aplikasi berada di dalam folder `lib/` dengan pembagian sebagai berikut:

```
lib/
├── main.dart                         
├── config.dart                       
├── models/
│   ├── experience.dart               
│   └── education.dart              
├── services/
│   ├── api_client.dart              
│   └── auth_state.dart               
├── screens/
│   ├── menu.dart                     
│   ├── login_screen.dart             
│   ├── experience_list_screen.dart   
│   ├── experience_detail_screen.dart 
│   ├── experience_form.dart          
│   ├── education_list_screen.dart   
│   ├── education_detail_screen.dart  
│   └── education_form.dart           
└── widgets/
    ├── item_card.dart              
    ├── left_drawer.dart             
    └── auth_guard.dart              
```

## Tugas 7
1. Widget tree pada flutter merupakan sebuah struktur hierarkis yang menggambarkan bagaimana widget disusun dalam aplikasi Flutter. Setiap widget dapat memiliki widget lain sebagai anak (*child*), sehingga membentuk struktur seperti pohon (*tree*). Hubungan *parent-child* menentukan bagaimana tampilan aplikasi disusun. *Parent widget* berfungsi sebagai wadah atau pengatur bagi *child widget* yang berada di dalamnya.
Sebagai contoh pada proyek ini:
- `MaterialApp` menjadi *parent* yang membungkus aplikasi.
- `Scaffold` menjadi child dari `MaterialApp` sekaligus *parent* bagi `Column`.
- `Column` merupakan *parent* dari `Text` dan `InfoCard`.

2. Widget yang digunakan pada proyek ini terdiri atas widget bawaan Flutter dan widget yang dibuat sendiri.
### Built-in Widget

| Widget | Fungsi |
|---|---|
| `MaterialApp` | Mengatur konfigurasi utama aplikasi dan tema. |
| `Scaffold` | Menyediakan struktur dasar halaman. |
| `AppBar` | Menampilkan judul pada bagian atas halaman. |
| `Text` | Menampilkan teks pada aplikasi. |
| `SingleChildScrollView` | Memungkinkan halaman di-scroll. |
| `Padding` | Mengatur jarak di sekitar widget. |
| `Column` | Menyusun widget secara vertikal. |
| `Row` | Menyusun widget secara horizontal. |
| `Center` | Menempatkan widget di tengah. |
| `SizedBox` | Memberikan jarak antar-widget. |
| `GridView.count` | Menampilkan widget dalam bentuk grid. |
| `Card` | Menampilkan informasi dalam bentuk kartu. |
| `Container` | Mengatur ukuran, padding, dan tampilan konten. |
| `Material` | Mengatur tampilan Material Design pada tombol menu. |
| `InkWell` | Menangani interaksi ketika tombol ditekan. |
| `Icon` | Menampilkan ikon menu. |
| `SnackBar` | Menampilkan pesan sementara setelah tombol ditekan. |

### Custom Widget

| Widget | Fungsi |
|---|---|
| `MyApp` | Mengatur tema dan halaman awal aplikasi. |
| `MyHomePage` | Menampilkan halaman utama aplikasi. |
| `InfoCard` | Menampilkan informasi NPM, nama, dan kelas. |
| `ItemCard` | Menampilkan tombol menu beserta ikon dan warnanya. |

3. Fungsi dari `MaterialApp` adalah sebagai widget utama yang mengatur konfigurasi aplikasi Flutter dengan Material Design. Widget ini menyediakan berbagai pengaturan, sepeti tema (`theme`), judul aplikasi (`title`), dan halaman awal (`home`).
Umumnya, `MaterialApp` digunakan sebagai *root widget* karena menjadi titik awal struktur *widget tree* aplikasi. Dengan meletakkannya di bagian paling atas, konfigurasi seperti tema dan navigasi dapat digunakan oleh widget-widget lain yang berada di bawahnya. Pada proyek ini, `MaterialApp` digunakan pada class `MyApp` untuk mengatur tema aplikasi dan menentukan  `MyHomePage()` sebagai halaman awal melalui properti `home`.

4. Perbedaan antara `StatelessWidget` dan `StatefulWidget` terletak pada apakah widget perlu menyimpan dan mengelola `state` selama aplikasi berjalan. 
* `StatelessWidget` merupakan widget yang tidak memiliki *state* yang dapat berubah dan tampilannya bergantung pada konfigurasi yang diberikan saat widget dibuat. Widget ini cocok digunakan saat tampilannya tidak perlu berubah akibat interaksi pengguna.
Contoh pada proyek ini: `MyApp`, `MyHomePage`, `InfoCard`, dan `ItemCard`.
* `StatefulWidget` merupakan widget yang memiliki *state* yang dapat berubah selama aplikasi berjalan. Saat nilai *state* berubah, widget dapat membangun ulang tampilannya menggunakan `setState()`. Widget ini cocok digunakan saat tampilannya perlu diperbarui akibat interaksi pengguna.
Contoh: fitur *counter* (angka terus bertambah setiap kali pengguna menekan tombol).

Dengan demikian, gunakan `StatelessWidget` jika tampilan hanya bergantung pada data yang diterima, sedangkan gunakan `StatefulWidget` jika widget perlu mengelola perubahan *state* dan memperbarui tampilannya selama aplikasi berjalan. 

5. `BuildContext` merubakan objek yang menyimpan informasi mengenai posisi sebuah widget dalam *widget tree*. Dengan `BuildContext`, suatu widget dapat mengakses informasi atau layanan yang disediakan oleh widget lain yang berada di atasnya (*ancestor*). Penggunaan `BuildContext` penting karena berguna dalam mengakses berbagai fitur Flutter, seperti tema aplikasi, navigasi, ukuran layar, dan menampilkan `SnackBar`.
Dalam penerapannya, method `build` menggunakan `BuildContext` sebagai parameter untuk mengakses informasi yang terkandung di dalamnya. Contoh pada proyek ini:
```
   Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      backgroundColor: Theme.of(context).colorScheme.primary,
    ),
  );
}
```
Sehingga dapat dikatakan `BuildContext` membantu widget berinteraksi dengan lingkungan dan widget lain di dalam *widget tree*. 

6. *Hot reload* merupakan fitur Flutter yang memungkinkan developer melihat perubahan kode secara langsung tanpa harus menjalankan ulang aplikasi dari awal. Fitur ini mempertahankan *state* aplikasi yang sedang berjalan sehingga proses pengembangan dan pengujian menjadi lebih cepat. 
Berbeda dengan *hot reload*, *hot restart* akan menjalankan ulang aplikasi dari awal dengan memuat kembali kode yang telah diperbarui. Selain itu, *hot reload* akan menghilangkan *state* aplikasi yang sedang berjalan. 
Sementara itu, *full restart* merupakan proses menghentikan dan menjalankan kembali aplikasi secara keseluruhan, termasuk melakukan proses kompilasi dan build ulang jika diperlukan. Misal jika terdapat perubahan yang memengaruhi konfigurasi atau kode pada native aplikasi.

Developer tidak bisa hanya mengandalkan *hot reload* , pada beberapa kasus diperlukan penggunaan *hot restart* dan *full restart*:
- **Perubahan struktur atau inisialisasi `State`:** Menambahkan variabel baru pada `StatefulWidget` yang membutuhkan inisialisasi ulang.
- **Perubahan pada fungsi `main()`atau `initState()`:** Perubahan pada bagian yang hanya dijalankan saat aplikasi pertama kali dimulai tidak akan dijalankan ulang melalui *hot reload*.
- **Perubahan *native code*:** Misalnya mengubah konfigurasi Android atau menambahkan plugin yang membutuhkan perubahan pada kode ntaive. Kondisi ini memerlukan *full restart*.

### **AI Disclosure Tugas 7**
AI digunakan dalam proyek ini sebagai sarana pendukung dalam memahami konsep dasar Flutter, menyesuaikan rancangan tampilan dengan *requirement* tugas, serta memahami cara pewarnaan tombol dan penggunaan `hot reload` / `hot restart`. Keputusan dan implementasi akhir tetap dilakukan oleh saya berdasarkan *requirement* tugas dan kondisi proyek.

### **1. Alat AI yang Digunakan**
* **ChatGPT** (Model Bahasa / AI Assistant)

### **2. Ruang Lingkup Bantuan AI**
* **Rancangan Tampilan:** Membantu memberi gambaran terkait tampilan dashboard, halaman menu, dan letak card pada proyek *mobile*. (berdasarkan role admin/editor/guest) sebagai bahan pertimbangan.
* **Penyesuaian dengan Requirement:** Membantu memastikan bahwa target Tugas 7 hanya mencakup perubahan identitas, penambahan tombol, dan pewarnaan, tanpa implementasi CRUD dan *role*.
* **Pewarnaan Tombol:** Membantu memahami maksud "tanpa percabangan if-else" dengan menambahkan atribut ``Color color`` pada class ``ItemHomepage``.
* **Hot Reload dan Hot Restart:** Membantu menentukan kapan cukup memakai `hot reload` dan kapan lebih aman memakai `hot restart` setelah mengubah struktur class.
* **Konsep Widget:** Membantu memahami apa itu widget, state, serta perbedaan ``StatelessWidget`` dan ``StatefulWidget``, termasuk alasan ``MyHomePage`` dibuat ``StatelessWidget``.
* **Ikon Flutter:** Membantu mengenal ikon bawaan Flutter (``Icons.*``) dan cara mencarinya.

### **3. Strategi *Prompting***
* **Context-Providing Prompting:** Mengirimkan *requirement* tugas agar jawaban AI sesuai dengan kebutuhan tugas.
* **Confirmation Prompting:** Menyampaikan pemahaman sendiri, yaitu bahwa tugas hanya perlu mengubah warna dan menambah tombol, untuk memastikan pemahaman tersebut sudah benar.
* **Conceptual Questioning:** Menanyakan fungsi dan alasan penggunaan ``StatelessWidget`` pada ``MyHomePage``.
* **Clarification Follow-up:** Menanyakan maksud kalimat "tanpa hardcoding banyak percabangan if-else" pada petunjuk tugas.
* **Decision-Based Questioning:** Menanyakan apakah setelah menambah atribut baru sebaiknya memakai `hot reload` atau `hot restart`.
* **Resource Seeking:** Menanyakan daftar ikon yang tersedia di Flutter.

### **4. Log *Prompting* AI**
Penggunaan AI dalam Tugas 7 didokumentasikan untuk menunjukkan bagian-bagian proses pengembangan yang mendapatkan bantuan AI.

**Format Log:** `[ID] / [Tugas] - [Deskripsi Penggunaan AI]: [Link ke Chat]`

Keterangan:
- **ID** = nomor urut interaksi AI.
- **Tugas** = nomor tugas yang dikerjakan.
- **Deskripsi Penggunaan AI** = ringkasan tujuan atau topik bantuan AI.
- **Link ke Chat** = tautan menuju percakapan AI yang digunakan

**001 / Tugas 7 - Meminta saran rancangan tampilan aplikasi mobile**: https://chatgpt.com/share/6af55f6b-8f00-83ec-8eaa-9c4943daee90
Membantu memberi gambaran terkait tampilan dashboard, halaman menu, dan letak card pada proyek *mobile*.

**002 / Tugas 7 - Menyesuaikan rancangan dengan requirement tugas**: https://chatgpt.com/share/6af55f6b-8f00-83ec-8eaa-9c4943daee90
Mengirimkan *requirement* tugas untuk memastikan cakupan pengerjaan tugas.

**003 / Tugas 7 - Memahami maksud pewarnaan tanpa percabangan if-else**: https://chatgpt.com/share/6af55f6b-8f00-83ec-8eaa-9c4943daee90
Membantu memahami bahwa warna dapat disimpan sebagai atribut ``Color color`` pada ``ItemHomepage`` sehingga widget cukup membaca ``item.color``, tanpa mengecek nama tombol satu per satu.

**004 / Tugas 7 - Memberi penjelasan penerapan antara hot reload dan hot restart**: https://chatgpt.com/share/6af55f6b-8f00-83ec-8eaa-9c4943daee90
Membantu memahami bahwa perubahan warna, teks, atau ikon cukup dengan hot reload, sedangkan penambahan atribut pada model atau perubahan struktur class lebih aman dengan hot restart.

**005 / Tugas 7 - Memahami ``StatelessWidget`` dan alasan penggunaannya**: https://chatgpt.com/share/6af55f6b-8f00-83ec-8eaa-9c4943daee90
Membantu memahami konsep widget dan state, perbedaan ``StatelessWidget`` dan ``StatefulWidget``, serta alasan ``MyHomePage`` cukup berupa ``StatelessWidget`` karena hanya menampilkan informasi dan menu, sedangkan ``SnackBar`` ditampilkan lewat ``ScaffoldMessenger`` tanpa mengubah state widget.

**006 / Tugas 7 - Mengenal ikon bawaan Flutter**: https://chatgpt.com/share/6af55f6b-8f00-83ec-8eaa-9c4943daee90
Membantu mengenal ikon Material bawaan Flutter, kategori ikon yang relevan untuk portofolio, dan cara mencari nama konstanta ``Icons`` yang tepat.

### **5. Evaluasi Kritis terhadap Penggunaan AI**
AI digunakan untuk membantu memahami konsep Flutter dan menyesuaikan pendekatan pengerjaan dengan *requirement* tugas. Saran awal AI berupa rancangan dashboard dengan CRUD dan role ternyata melebihi cakupan Tugas 7, sehingga saya memeriksanya kembali terhadap requirement dan hanya menerapkan bagian yang dibutuhkan. Setiap saran saya periksa dan sesuaikan dengan kondisi proyek. Implementasi, pengujian dengan ``flutter analyze``, dan keputusan akhir tetap dilakukan oleh saya, sehingga AI hanya berperan sebagai pendukung proses belajar.

## Tugas 8
1. Perbedaan antara `Navigator.push()`, `pushReplacement()`, dan `pop()`, antara lain:

| Method | Cara kerja pada stack route | Dipakai untuk |
|---|---|---|
| `Navigator.push()` | Menambahkan route baru **di atas** halaman yang sedang dibuka. Halaman sebelumnya tetap tersimpan. | Membuka halaman baru yang memungkinkan pengguna kembali ke halaman sebelumnya.|
| `Navigator.pushReplacement()` | **Mengganti** halaman yang sedang dibuka dengan halaman baru. Halaman sebelumnya dihapus dari *stack*, sedangkan halaman di bawahnya tidak berubah. | Berpindah halaman tanpa menyimpan halaman sebelumnya. |
| `Navigator.pop()` | **Menghapus** halaman paling atas dari *stack* dan menampilkan halaman sebelumnya. | Kembali ke halaman sebelumnya atau menutup dialog. |

* **Membuka formulir dari kartu aksi**: Pada `ItemCard`, tombol "Tambah Experience" dan "Tambah Education" menggunakan `Navigator.push()` untuk membuka halaman formulir melalui `MaterialPageRoute`. Dengan cara ini, halaman menu utama tetap tersimpan di *stack* tepat di bawah halaman formulir. Karena itu, pengguna dapat kembali ke menu utama dengan tombol Back bawaan perangkat atau *gesture swipe*, yang menjalankan `Navigator.pop()` dan menghapus *route* formulir dari *stack*.

* **Opsi Home di drawer**: Opsi Home menggunakan `Navigator.pushReplacement()` dengan `MaterialPageRoute(builder: (context) => MyHomePage())`. *Route* yang sedang tampil (halaman formulir) diganti oleh halaman utama, sedangkan *route* di bawahnya pada *stack* tidak diubah. Akibatnya, formulir tidak tertinggal di *stack* dan pengguna langsung sampai di halaman utama. Berbeda dengan `push`, *route* yang digantikan tidak dapat dikembalikan dengan tombol Back. Opsi "Add Experience" dan "Add Education" di drawer memakai `push`, sehingga formulir ditumpuk di atas halaman sebelumnya.

2. Mekanisme susunan `Scaffold`, `AppBar`, dan `Drawer` membantu menjaga struktur halaman tetap konsisten:
`Scaffold` adalah kerangka standar halaman dengan slot `appBar`, `drawer`, dan `body`. Semua halaman (`MyHomePage`, `ExperienceFormPage`, `EducationFormPage`) memakai kerangka yang sama sehingga letak judul, ikon menu, dan area isi selalu konsisten. `Drawer` dibuat sekali sebagai widget terpisah (`LeftDrawer` di `lib/widgets/`) lalu dipasang lewat `drawer: const LeftDrawer()` di setiap halaman. Perubahan menu navigasi cukup dilakukan di satu file dan langsung berlaku di semua halaman. `AppBar` juga memberi tombol menu otomatis yang membuka drawer itu.

* **Contoh warna tema yang diterapkan pada lebih dari satu halaman:** warna utama marun (`#6D2932`) didefinisikan sekali di `ThemeData` pada `main.dart`, lalu dipakai lewat `Theme.of(context).colorScheme.primary` pada:
- `backgroundColor` `AppBar` halaman utama,
- `backgroundColor` `AppBar` halaman Tambah Experience dan Tambah Education,
- `decoration` `DrawerHeader` pada `LeftDrawer`.
Karena semuanya membaca satu sumber tema, mengganti seed color di `main.dart` otomatis mengubah warna seluruh halaman. Tombol simpan memakai `colorScheme.secondary` (cokelat `#3C2A21`) dengan cara yang sama.

3. Formulir disusun sebagai `Form` yang membungkus `SingleChildScrollView` berisi `Column`. Setiap field diberi label tebal di atasnya, lalu dikelompokkan dengan `Padding`. Tata letak vertikal dipilih karena cocok untuk layar ponsel yang sempit dan memudahkan pembacaan field satu per satu, seperti urutan pada form web.

- **Widget pengatur jarak** (`Padding`, `EdgeInsets`, `SizedBox`) memberi ruang antar-field dan di tepi layar sehingga field, label, dan pesan error tidak menempel dan tetap mudah disentuh.
- **Widget penggulir** (`SingleChildScrollView`) membuat seluruh isi formulir tetap dapat dijangkau ketika ruang layar terbatas. Form Education punya banyak field dan bisa lebih tinggi daripada layar. Saat papan ketik tampil, tinggi area yang terlihat makin kecil. Tanpa penggulir, isi akan terpotong dan Flutter menampilkan error overflow, sehingga tombol Simpan tidak bisa dijangkau.

4. Fungsi dari `GlobalKey<FormState>`, `validator`, dan `validate()` yaitu:
- **`GlobalKey<FormState>`** (`_formKey`) dipasang pada widget `Form`. Kunci ini memberi akses ke `FormState` dari luar widget field, termasuk dari `onPressed` tombol Simpan.
- **`validator`** adalah fungsi pada tiap `TextFormField` atau `DropdownButtonFormField`. Fungsi ini mengembalikan teks pesan kesalahan jika input tidak memenuhi aturan, atau `null` jika input valid.
- **`validate()`** (`_formKey.currentState!.validate()`) dipanggil saat tombol Simpan ditekan. Method ini menjalankan semua `validator` sekaligus, menampilkan pesan merah pada field yang gagal, dan mengembalikan `true` hanya jika semua lolos. Dialog ringkasan hanya ditampilkan di dalam `if (validate())`.

* **Contoh nilai yang ditolak**:
- Nama institusi hanya berisi spasi (`" "`), `value.trim().isEmpty` akan dijalankan sehingga muncul "Nama institusi tidak boleh kosong!".
- Validator memeriksa urutan tahun dan apabila tahun selesai sebelum tahun mulai (misal tahun mulai 2024, tahun selesai 2020), ia akan menolak dengan "Tahun selesai tidak boleh sebelum tahun mulai".
- URL gambar `abc`. Validator menolaknya karena bukan URL thumbnail Google Drive (`https://drive.google.com/thumbnail?id=...`) menyesuaikan dengan model proyek pada django.

**Mengapa memilih jenis input atau papan ketik saja belum cukup:** `keyboardType: TextInputType.number` hanya mengubah tampilan papan ketik. Papan ketik tidak menjamin isi field. Pengguna tetap bisa menempel (*paste*) teks, mengetik angka yang tidak masuk akal seperti `0001`, `9999`, atau `123`, atau mengosongkannya. Papan ketik juga tidak bisa memeriksa aturan antar-field seperti urutan tahun mulai dan selesai, atau format spesifik seperti URL Google Drive. Selain itu, tidak ada papan ketik khusus yang membatasi spasi saja atau batas panjang teks. Jadi validasi tetap diperlukan sebagai pemeriksaan sebenarnya, sedangkan pilihan jenis input hanya membantu kenyamanan pengguna.

### **AI Disclosure Tugas 8**
AI digunakan dalam proyek ini sebagai sarana pendukung dalam memahami konsep navigasi dan form pada flutter, menyusun halaman form Education, serta menyelesaikan masalah Git dan error saat pengerjaan. Keputusan dan implementasi akhir tetap dilakukan oleh saya berdasarkan *requirement* tugas dan kondisi proyek.

### **1. Alat AI yang Digunakan**
* **ChatGPT** (Model Bahasa / AI Assistant)

### **2. Ruang Lingkup Bantuan AI**
* **Konsep Flutter:** Memahami perbedaan `material.dart` dan `material_ui.dart` 
* **Struktur form:** Memahami langkah tutorial (Form, `GlobalKey<FormState>`, `TextFormField`, `validator`, dialog) dan menyesuaikannya dengan model Education.
* **Validasi:** Menyusun aturan validasi (isian kosong atau spasi, batas panjang, urutan tahun, format URL thumbnail Google Drive).
* **Navigasi:** Memahami `push`, `pushReplacement`, dan `pop` serta perilaku stack route.
* **Git dan Debugging:** Memperbaiki kondisi setelah pindah branch dan stash, file ganda, serta error `MaterialLocalizations` akibat import yang tercampur.

### **3. Strategi *Prompting***
* **Clarification Follow-up:** Menanyakan perbedaan `material_ui` dan `material.dart`.
* **Context-Providing Prompting:** Mengirim teks tutorial, screenshot form web, dan hasil `flutter analyze` atau `git status`.
* **Requirement-Based Prompting:** Menjelaskan model Django dan aturan yang saya inginkan (batas panjang, *dropdown*, *checkbox*, validasi antar-tahun, batas skill) lalu menanyakan *field* dan validasi apa saja yang dibutuhkan di Flutter.
* **Code Explanation Prompting:** Mengirim potongan kode validator URL gambar untuk menanyakan apakah validasinya sudah tepat dan bagaimana cara kerjanya.
* **Problem-Based Questioning:** Mengirim pesan error dan log Git untuk mencari penyebab error.

### **4. Log *Prompting* AI**
**Format Log:** `[ID] / [Tugas] - [Deskripsi Penggunaan AI]: [Link ke Chat]`
**001 / Tugas 8 - Memahami perbedaan `material_ui` dan `material.dart`**: https://chatgpt.com/share/6b025f02-4f98-83ec-8690-55bce34905e8
Menanyakan perbedaan kedua import. Jawaban AI awal kurang tepat karena menyamakan `material_ui` dengan Material UI untuk React, sehingga saya mencocokkannya dengan catatan Tutorial 09 bahwa pustaka Material dipindah ke paket `material_ui` mulai Flutter 3.50.
**002 / Tugas 8 - Menelusuri error `flutter analyze` (182 isu)**: https://chatgpt.com/share/6b025f02-4f98-83ec-8690-55bce34905e8
Mengirim hasil `flutter analyze` yang masih error. AI menduga penyebabnya adalah import `material_ui` yang tidak ditemukan dan menyarankan mengganti ke `package:flutter/material.dart`.
**003 / Tugas 8 - Memulihkan `experience_form.dart` yang hilang di branch `tugas-8`**: https://chatgpt.com/share/6b025f2d-5470-83ec-a79d-57adda74875c
Menanyakan penyebab file Experience hilang padahal ada di `main`. AI menyarankan memeriksa file di `main` dengan `git ls-tree` lalu memulihkannya dengan `git restore --source=main`, tanpa `reset --hard` atau `git clean`.
**004 / Tugas 8 - Menyesuaikan field dan validasi form Education dengan model Django**: https://chatgpt.com/share/6b025f02-4f98-83ec-8690-55bce34905e8
Menjelaskan model Education di Django dan menanyakan field serta validasi yang perlu dibuat di Flutter.
**005 / Tugas 8 - Memeriksa validator URL gambar Google Drive**: https://chatgpt.com/share/6b025f02-4f98-83ec-8690-55bce34905e8
Mengirim potongan kode `isDriveThumbnail` untuk memastikan validasi URL sudah benar.

### **5. Evaluasi Kritis terhadap Penggunaan AI**
AI membantu dalam mempermudah pemahaman dan penyelesaian masalah, tetapi tiap sarannya tetap perlu diverifikasi lebih lanjut. Saya mencocokkan penjelasan `material_ui` dengan catatan Tutorial 09, menelusuri error `flutter analyze` hingga menemukan masalah sinkronisasi branch, serta menyesuaikan validasi Education dengan model Django. Dengan demikian, AI berperan sebagai alat bantu, sedangkan verifikasi dan keputusan akhir tetap saya lakukan sendiri.

## Tugas 9
1. Alasan mengapa `@JsonSerializable(fieldRename: FieldRename.snake)` dan `@JsonKey(includeToJson: false)` digunakan adalah untuk membuat serialisasi JSON lebih terstruktur dan mengurangi kesalahan dibadingkan dengan mengirim `Map<String, dynamic>` mentah dari *widget*.

- `JsonSerializable(fieldRename: FieldRename.snake)` : Menghasilkan kode serialisasi otomatis dan mengubah nama field Dart (*camelCase*) menjadi format *snake_case* sesuai kebutuhan Django REST Framework (DRF).
- `@JsonKey(includeToJson: false)`: Mengecualikan field tertentu seperti `id` dan `starCount`, agar tidak ikut dikirim ke dalam body POST karena nilainya dikelola oleh server.

Adapun contoh *bug* yang dicegah adalah pada model Education, penggunaan key `startYear` alih-alih `start_year` dapat menyebabkan Django menganggap field wajib belum diisi dan mengembalikan respon 400. Selain itu, anotasi `@JsonKey` mencegah field yang seharusnya dikelola oleh server ikut terkirim oleh klien.

2. Alasan mengapa `Future` yang diteruskan ke `FutureBuilder` harus diinisialisasi di dalam `initState()` adalah karena `build()` dapat dipanggil berkali-kali, sehingga inisialisasi `Future` di dalamnya dapat memicu request HTTP berulang kali setiap terjadi *rebuild*. Sementara itu, `initState()` hanya berjalan sekali sehingga request cukup dilakukan satu kali. Request berikutnya dapat dijalankan melalui mekanisme `_reload()` ketika diperlukan.

Sedangkan alasan mengapa `ApiClient` sebaiknya melempar `ApiException` daripada mengembalikan `null` pada respons HTTP non-2xx adalah karena `ApiException` memberikan informasi kegagalan berupa `statusCode` dan `message`, sehingga aplikasi dapat menangani error sesuai penyebabnya, seperti 401 (sesi berakhir) atau 403 (akses ditolak). Sebaliknya, `null` tidak menjelaskan penyebab kegagalan dan berisiko menyebabkan *null-pointer error*.

3. `SessionAuthentication` menggunakan cookie sesi dan mekanisme CSRF, sehingga lebih cocok untuk aplikasi web berbasis browser. Sementara itu, `TokenAuthentication` menggunakan token yang dikirim melalui header `Authorization`, sehingga lebih sesuai untuk aplikasi mobile seperti Flutter yang tidak bergantung pada cookie browser.

`myportofolio_mobile` menggunakan `TokenAuthentication` karena lebih praktis untuk autentikasi mobile, yaitu dengan menyimpan token setelah login dan mengirimkannya pada setiap request API. Sementara itu, `SessionAuthentication` tetap diaktifkan pada backend karena Django juga melayani aplikasi web, seperti halaman login, Django Admin, dan Browsable API yang masih membutuhkan autentikasi berbasis sesi. 

4. Pipeline CI/CD pada proyek ini digunakan untuk memastikan kualitas kode sekaligus menghasilkan aplikasi yang siap didistribusikan. Prosesnya dibagi dalam 2 job utama:

* **Job `build` (CI):** Mengunakan `very_good_workflows/flutter_package.yml@v2` untuk memeriksa kualitas kode melalui:
- `build_runner`: Menghasilkan file `*.g.dart`.
- `dart format`: Memeriksa format kode.
- `flutter analyze`: Memeriksa kesalahan kode.
- `flutter test`: Menjalankan pengujian dan *coverage*.
- `min_coverage`: Memeriksa cakupan pengujian (diatur 0 sehingga tidak menggagalkan pipeline).

* **Job `build_apk` (CD):** Dijalankan setelah job `build` berhasil (`needs: build`). Job ini menjalankan `build_runner` dan `flutter build apk --release`, kemudian mengunggah hasil APK sebagai artefak yang dapat diunduh melalui GitHub Actions.

Adapun alasan `*.g.dart` dimasukkan ke `.gitignore` adalah karena file `*.g.dart` merupakan hasil *generate* otomatis sehingga tidak perlu di-*commit* untuk menghindari konflik dan perubahan kode yang tidak diperlukan. CI tetap dapat menggunakannya karena file tersebut akan dibuat secara otomatis oleh `build_runner` saat pipeline dijalankan.

### **AI Disclosure Tugas 9**
AI digunakan dalam proyek ini sebagai sarana pendukung dalam memahami dan menerapkan pola integrasi *backend*, autentikasi token, dan CI/CD pada aplikasi Flutter saat pengerjaan. Keputusan dan implementasi akhir tetap dilakukan oleh saya berdasarkan *requirement* tugas dan kondisi dari proyek.

### **1. Alat AI yang Digunakan**
* **ChatGPT** (OpenAI)

### **2. Ruang Lingkup Bantuan AI**
* **List Screen:** Memahami penanganan kondisi kosong dan daftar data (`RefreshIndicator`, `ListView.builder`, `Card`, `ListTile`) pada `EducationListScreen`.
* **Navigasi dan alur data:** Memahami cara `Navigator.push` mengirim objek dari daftar ke Detail Screen tanpa `GET` ulang.
* **Detail Screen:** Memahami struktur `ExperienceDetailScreen`, termasuk *conditional rendering* thumbnail, `errorBuilder`, `_formatDate`, dan status `isOngoing`.

### **3. Strategi *Prompting***
* **Code Explanation Prompting:** Mengirim potongan kode lalu meminta penjelasan fungsi tiap bagian.
* **Clarification Follow-up:** Menanyakan perbedaan bagian yang menangani kondisi kosong dengan bagian yang menampilkan daftar.

### **4. Log *Prompting* AI**
**Format Log:** `[ID] / [Tugas] - [Deskripsi Penggunaan AI]: [Link ke Chat]`
**001 / Tugas 9 - Memahami pemisahan kondisi kosong dan daftar pada List Screen**: https://chatgpt.com/share/6b0c55ab-4e5c-83ec-91b5-e5128c09300a
Menanyakan fungsi bagian `educations.isEmpty` dan bagian `ListView.builder`. 
**002 / Tugas 9 - Memahami pull-to-refresh pada daftar kosong**: https://chatgpt.com/share/6b0c55ab-4e5c-83ec-91b5-e5128c09300a
Memahami alasan pesan "No education found." tetap dibungkus `SingleChildScrollView` dengan `AlwaysScrollableScrollPhysics`.
**003 / Tugas 9 - Memahami `ListView.builder`, `Card`, dan `ListTile`**: https://chatgpt.com/share/6b0c55ab-4e5c-83ec-91b5-e5128c09300a
Memahami peran `itemCount`, `itemBuilder`, dan tiap komponen kartu (`leading`, `title`, `subtitle`).
**004 / Tugas 9 - Memahami pengiriman objek ke Detail Screen**: https://chatgpt.com/share/6b0c55ab-4e5c-83ec-91b5-e5128c09300a
Memahami `Navigator.push` dengan `EducationDetailScreen(education: education)`, sehingga halaman detail menerima objek dari daftar dan tidak perlu `GET` ulang.
**005 / Tugas 9 - Memahami penampilan thumbnail dan penanganan gambar gagal**: https://chatgpt.com/share/6b0c55ab-4e5c-83ec-91b5-e5128c09300a
Memahami *conditional rendering* dengan `if (...) ...[]`, `ClipRRect`, `AspectRatio`, `BoxFit.cover`, dan `errorBuilder`.
**006 / Tugas 9 - Memahami `_formatDate` dan status `isOngoing`**: https://chatgpt.com/share/6b0c55ab-4e5c-83ec-91b5-e5128c09300a
Memahami fungsi `_formatDate` (parameter nullable, `toLocal`, `split`) dan operator ternary untuk menampilkan "Ongoing" atau tanggal selesai.

### **5. Evaluasi Kritis terhadap Penggunaan AI**
Penggunaan AI cukup membantu dalam memahami kode, terutama pada syntax yang masih asing. Namun, setiap penjelasan tetap perlu diverifikasi dengan kode proyek. Misalnya, penjelasan mengenai Detail Screen menyebut kategori `Organization`, padahal kategori yang tersedia pada Django adalah `internship`, `research`, `volunteer`, `part-time`, `full-time`, dan `freelance`. Oleh karena itu, saya mencocokkan setiap penjelasan dengan model dan serializer Django untuk memastikan kesesuaiannya. Dengan demikian, AI menjadi alat bantu pemahaman, sementara verifikasi dan keputusan akhir tetap dilakukan secara mandiri.