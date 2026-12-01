// class Produk {
//   final String kode;
//   String nama;
//   String kategori;
//   double harga;
//   int stok;
//   bool tersedia;
//
//   // --- CONSTRUCTOR (Pertemuan 2) ---
//
//   // Constructor utama (tersedia dihitung otomatis via initializer list)
//   Produk(this.kode, this.nama, this.kategori, this.harga, this.stok)
//       : tersedia = stok > 0;
//
//   // Named constructor: untuk produk baru yang stoknya belum diisi (stok = 0)
//   Produk.baru(String kode, String nama, String kategori, double harga)
//       : this(kode, nama, kategori, harga, 0);
//
//   // Named constructor: untuk produk yang langsung didaftarkan dengan stok awal
//   Produk.restok(
//       String kode,
//       String nama,
//       String kategori,
//       double harga,
//       int stokAwal,
//       ) : this(kode, nama, kategori, harga, stokAwal);
//
//
//   // --- METHOD FLEKSIBEL (Pertemuan 3) ---
//
//   // 1. Positional biasa: parameter wajib, urutan penting
//   String tampilkanInfo(String prefix) =>
//       '$prefix$nama Rp${harga.toStringAsFixed(0)}';
//
//   // 2. Optional positional: catatan boleh diisi, boleh tidak (diapit [])
//   void tambahStok(int jumlah, [String? catatan]) {
//     stok += jumlah;
//     tersedia = stok > 0;
//     if (catatan != null) print('Catatan restok: $catatan');
//   }
//
//   // 3. Named wajib: persen HARUS diisi lewat nama parameternya, alasan opsional
//   void aturDiskon({required double persen, String? alasan}) {
//     final potongan = harga * persen / 100;
//     harga -= potongan;
//     print('Diskon $persen% diterapkan${alasan != null ? ' ($alasan)' : ''}');
//   }
//
//   // 4. Optional named dengan default value: includeDiskon boleh diabaikan
//   String cetakStruk({bool includeDiskon = false}) {
//     final buffer = StringBuffer()
//       ..writeln('$nama ($kategori)')
//       ..writeln('Harga: Rp${harga.toStringAsFixed(0)}')
//       ..writeln('Stok tersisa: $stok');
//     return buffer.toString();
//   }
// }

// abstract class Produk {
//   final String kode;
//   String nama;
//   String kategori;
//   double _harga; // Private: tidak bisa diakses langsung (misal: produk.harga = -5000) dari luar
//   int _stok; // Private
//   bool tersedia;
//
//   // Constructor utama
//   Produk(this.kode, this.nama, this.kategori, this._harga, this._stok)
//       : tersedia = _stok > 0;
//
//   // Named constructor: Produk baru dengan stok 0
//   Produk.baru(String kode, String nama, String kategori, double harga)
//       : this(kode, nama, kategori, harga, 0);
//
//   // Named constructor: Produk dengan stok awal
//   Produk.restok(
//       String kode,
//       String nama,
//       String kategori,
//       double harga,
//       int stokAwal,
//       ) : this(kode, nama, kategori, harga, stokAwal);
//
//   // --- GETTER & SETTER (Enkapsulasi) ---
//
//   // Getter: cara BACA harga dari luar class
//   double get harga => _harga;
//
//   // Setter: cara UBAH harga dari luar class, sekaligus tempat validasi
//   set harga(double nilai) {
//     if (nilai < 0) throw ArgumentError('Harga tidak boleh negatif');
//     _harga = nilai;
//   }
//
//   // Getter & Setter Stok
//   int get stok => _stok;
//   set stok(int nilai) {
//     if (nilai < 0) throw ArgumentError('Stok tidak boleh negatif');
//     _stok = nilai;
//     tersedia = _stok > 0;
//   }
//
//   // --- METHOD DARI PERTEMUAN 3 ---
//   // (Pastikan referensi ke 'harga' atau 'stok' di dalam method ini menggunakan getter _harga/stok jika diperlukan)
//
//   String tampilkanInfo(String prefix) =>
//       '$prefix$nama Rp${_harga.toStringAsFixed(0)}';
//
//   void tambahStok(int jumlah, [String? catatan]) {
//     _stok += jumlah;
//     tersedia = _stok > 0;
//     if (catatan != null) print('Catatan restok: $catatan');
//   }
//
//   void aturDiskon({required double persen, String? alasan}) {
//     final potongan = _harga * persen / 100;
//     _harga -= potongan;
//     print('Diskon $persen% diterapkan${alasan != null ? ' ($alasan)' : ''}');
//   }
//
//   String cetakStruk({bool includeDiskon = false}) {
//     final buffer = StringBuffer()
//       ..writeln('$nama ($kategori)')
//       ..writeln('Harga: Rp${_harga.toStringAsFixed(0)}')
//       ..writeln('Stok tersisa: $_stok');
//     return buffer.toString();
//   }
//   // Tidak ada isi/body — setiap subclass WAJIB menyediakan implementasinya
//   x sendiri.
//   double hitungPajak();
// }

// class Produk {
//   final String kode;
//   String nama;
//   String kategori;
//   double harga;
//   int stok;
//   bool tersedia;
//
// // Constructor utama. "tersedia" dihitung otomatis dari stok
// // lewat initializer list (bagian setelah tanda ':'), bukan di dalam body.
//   Produk(this.kode, this.nama, this.kategori, this.harga, this.stok)
//       : tersedia = stok > 0;
//
// // Named constructor: untuk produk baru yang stoknya belum diisi (stok =0).
//   Produk.baru(String kode, String nama, String kategori, double harga)
//       : this(kode, nama, kategori, harga, 0);
//
// // Named constructor: untuk produk yang langsung didaftarkan dengan stok awal.
//   Produk.restok(String kode,
//       String nama,
//       String kategori,
//       double harga,
//       int stokAwal,) : this(kode, nama, kategori, harga, stokAwal);
//
//




abstract class Produk {
  final String kode;
  String nama;
  String kategori;
  double _harga; // private: tidak bisa diakses produk.harga = -5000 dariluar
  int _stok;
  bool tersedia;

  Produk(this.kode, this.nama, this.kategori, this._harga, this._stok)
      : tersedia = _stok > 0;

  Produk.baru(String kode, String nama, String kategori, double harga)
      : this(kode, nama, kategori, harga, 0);
  Produk.restok(String kode, String nama, String kategori, double harga, int stokAwal)
      : this(kode, nama, kategori, harga, stokAwal);

// Getter: cara BACA _harga dari luar class.
  double get harga => _harga;
// Setter: cara UBAH _harga dari luar class, sekaligus tempat validasi.
  set harga(double nilai) {
    if (nilai < 0) throw ArgumentError('Harga tidak boleh negatif');
    _harga = nilai;
  }

  int get stok => _stok;

  // // Positional biasa: parameter wajib, urutan penting.
  String tampilkanInfo(String prefix) => '$prefix$nama -Rp${harga.toStringAsFixed(0)}';

// Optional positional: catatan boleh diisi, boleh tidak (diapit [ ]).

  // Ini adalah kode tambah stok sebelum perubahan
  void tambahStok(int jumlah, [String? catatan]) {
    _stok += jumlah;
    tersedia = _stok > 0;
    if (catatan != null) ('Catatan restok: $catatan');
  }

  // tambah stok after (pertemuan 10)
  // void tambahStok(int jumlah, [String? catatan]) {
  //   _stok += jumlah;
  //   tersedia = _stok > 0;
  // }

// Named wajib: persen HARUS diisi lewat nama parameternya, alasan opsional.
//   void aturDiskon({required double persen, String? alasan}) {
//     final potongan = harga * persen / 100;
//     harga -= potongan;
//     ('Diskon $persen% diterapkan${alasan != null ? ' ($alasan)' : ''}');
//   }

// Optional named dengan default value: includeDiskon boleh diabaikan.
//   String cetakStruk({bool includeDiskon = false}) {
//     final buffer = StringBuffer()
//       ..writeln('$nama ($kategori)')..writeln(
//           'Harga: Rp${harga.toStringAsFixed(0)}')..writeln(
//           'Stok tersisa: $stok');
//     return buffer.toString();
//   }
// ... method tampilkanInfo, tambahStok, aturDiskon, cetakStruk dari Pertemuan 3
// tetap ada di sini, sesuaikan referensi 'harga'/'stok' jadi getter datas.

  // Tidak ada isi/body — setiap subclass WAJIB menyediakan implementasinyasendiri.
  double hitungPajak();

}

// pertemuan 10
import 'exceptions.dart';

void kurangiStok(int jumlah) {
  if (jumlah > _stok) {
    throw StokTidakCukupException(
      'Stok $nama tidak cukup (tersedia: $_stok, diminta: $jumlah)',
    );
  }
  _stok -= jumlah;
  tersedia = _stok > 0;
}

String? catatan; // tidak semua produk punya catatan
DateTime? waktuRestockTerakhir; // null sampai produk pernah direstok

void tambahStok(int jumlah, [String? catatan]) {
  _stok += jumlah;
  tersedia = _stok > 0;
  waktuRestockTerakhir = DateTime.now();
  if (catatan != null) this.catatan = catatan;
}