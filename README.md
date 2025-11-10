Pertanyaan Tugas 7 :

1. Jelaskan perbedaan antara Navigator.push() dan Navigator.pushReplacement() pada Flutter. Dalam kasus apa sebaiknya masing-masing digunakan pada aplikasi Football Shop kamu?

Navigator.push() menambahkan halaman baru di atas stack, sehingga user bisa kembali ke halaman sebelumnya dengan tombol back. Sedangkan Navigator.pushReplacement() mengganti halaman saat ini dengan halaman baru, jadi user tidak bisa kembali ke halaman sebelumnya

Di Football Shop :
Navigator.push() digunakan saat menekan tombol "Create Product" dari home page, karena user perlu bisa kembali ke home
Navigator.pushReplacement() digunakan di drawer saat navigasi ke Home atau Add Product, agar tidak menumpuk banyak halaman di stack

2. Bagaimana kamu memanfaatkan hierarchy widget seperti Scaffold, AppBar, dan Drawer untuk membangun struktur halaman yang konsisten di seluruh aplikasi?

Saya menggunakan struktur konsisten yang dimana Scaffold sebagai kerangka dasar setiap halaman, AppBar di bagian atas dengan judul dan warna primary yang sama, dan LeftDrawer yang dapat diakses dari semua halaman untuk navigasi global. Jadi setiap halaman akan memiliki tampilan dan cara navigasi yang sama

3. Dalam konteks desain antarmuka, apa kelebihan menggunakan layout widget seperti Padding, SingleChildScrollView, dan ListView saat menampilkan elemen-elemen form? Berikan contoh penggunaannya dari aplikasi kamu.

- Padding : Memberikan jarak konsisten di sekitar form field agar tidak menempel di tepi layar (contoh: padding: const EdgeInsets.all(8.0))
- SingleChildScrollView : Memungkinkan form dapat discroll ketika keyboard muncul atau layar kecil, mencegah overflow (contoh: di productlist_form.dart membungkus Column yang berisi semua field form)
- Column : Menyusun elemen form secara vertikal dengan rapi dari atas ke bawah (contoh: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [TextFormField(...), TextFormField(...), DropdownButton(...)]))

4. Bagaimana kamu menyesuaikan warna tema agar aplikasi Football Shop memiliki identitas visual yang konsisten dengan brand toko?

Saya menggunakan Theme.of(context) di main.dart dengan ColorScheme.fromSwatch(primarySwatch: Colors.blue) untuk warna utama biru yang konsisten. Lalu, saya custom warna tombol di home page, biru untuk "All Products", hijau untuk "My Products", dan merah untuk "Create Product" agar setiap tombol mudah dibedakan. AppBar juga menggunakan warna primary dari tema untuk menjaga konsistensi visual.



Pertanyaan Tugas 6 :

1. Jelaskan apa itu widget tree pada Flutter dan bagaimana hubungan parent-child (induk-anak) bekerja antar widget.
Widget tree adalah struktur hierarki dari semua widget dalam aplikasi Flutter. Setiap widget bisa berisi widget lain di dalamnya dimana widget yang di dalam disebut sebagai child dan yang membungkus disebut parent

2. Sebutkan semua widget yang kamu gunakan dalam proyek ini dan jelaskan fungsinya.
Scaffold : Struktur dasar halaman (punya AppBar, body, dll)
AppBar : Bagian atas halaman untuk judul
Padding : Memberi jarak di sekeliling widget
Column : Menyusun widget secara vertikal
Row : Menyusun widget secara horizontal
Card : Kotak dengan bayangan (untuk InfoCard)
Container : Pembungkus untuk styling seperti padding, width, height, dan warna
Text : Menampilkan teks
Icon : Menampilkan ikon
GridView.count : Membuat tampilan grid
Center : Menempatkan widget di tengah
SizedBox : Memberi jarak antar elemen
Material : Memberi efek visual material design (warna, bayangan, radius)
InkWell : Memberi efek klik (ripple) pada elemen
SnackBar : Munculkan notifikasi kecil di bawah layar

3. Apa fungsi dari widget MaterialApp? Jelaskan mengapa widget ini sering digunakan sebagai widget root.
MaterialApp adalah widget pembungkus utama yang menyediakan konfigurasi global seperti tema, navigasi antar halaman, dan pengaturan teks. Biasanya dijadikan root karena hampir semua widget Flutter modern mengandalkan konteks MaterialApp untuk warna, font, dan navigasi, biasanya tanpa ini, banyak widget seperti Scaffold atau AppBar tidak akan bisa tampil dengan benar

4. Jelaskan perbedaan antara StatelessWidget dan StatefulWidget. Kapan kamu memilih salah satunya?
StatelessWidget : Tidak punya state (data) yang bisa berubah. Dipilih untuk tampilan statis

StatefulWidget : Punya state yang bisa berubah seiring interaksi pengguna (misalnya input, counter, form). Dipilih untuk UI yang bisa diperbarui tanpa rebuild seluruh aplikasi

5. Apa itu BuildContext dan mengapa penting di Flutter? Bagaimana penggunaannya di metode build?
BuildContext adalah objek yang menyimpan informasi posisi widget dalam widget tree. Flutter pakai BuildContext untuk tahu dimana sebuah widget berada dan bagaimana bisa mengakses parent widget, theme, atau navigator. Dalam metode build, perlu context untuk memanggil fungsi seperti Theme.of(context) atau ScaffoldMessenger.of(context)

6. Jelaskan konsep "hot reload" di Flutter dan bagaimana bedanya dengan "hot restart".
Hot reload : Menyuntikkan perubahan kode ke aplikasi yang sedang berjalan tanpa kehilangan state (data tidak direset)

Hot restart : Menjalankan ulang seluruh aplikasi dari awal (semua state hilang)
















# football_shop

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
