// // // void main() {
// // //   String namaProduk = 'Nasi Goreng';
// // //   String kategori = 'Makanan Berat';
// // //   double harga = 15000;
// // //   int stok = 20;
// // //   bool tersedia = stok > 0;
// // //
// // //   print('Nama: $namaProduk');
// // //   print('Kategori: $kategori');
// // //   print('Harga: Rp$harga');
// // /   print('Stok: $stok');
// // //   print('Tersedia: $tersedia');
// // // }
// //
// // import 'models/produk.dart';
// //
// // void main() {
// //   final nasiGoreng = Produk.restok(
// //     'MKN001',
// //     'Nasi Goreng',
// //     'Makanan Berat',
// //     15000,
// //     20,
// //   );
// //
// //   final esTeh = Produk.baru(
// //     'MNM001',
// //     'Es Teh Manis',
// //     'Minuman Dingin',
// //     5000,
// //   );
// //
// //   print('${nasiGoreng.nama}: stok ${nasiGoreng.stok}, tersedia: ${nasiGoreng.tersedia}');
// //   print('${esTeh.nama}: stok ${esTeh.stok}, tersedia: ${esTeh.tersedia}');
// // }
//
// import 'models/produk.dart';
//
// void main() {
//   final nasiGoreng = Produk.restok(
//     'MKN001',
//     'Nasi Goreng',
//     'Makanan Berat',
//     15000,
//     20,
//   );
//
//   print(nasiGoreng.tampilkanInfo('Menu: '));
//   nasiGoreng.tambahStok(5, 'kiriman pagi');
//   nasiGoreng.aturDiskon(persen: 10, alasan: 'promo akhir pekan');
//   print(nasiGoreng.cetakStruk());
// }
// import 'models/produk.dart';
//
// void main() {
//   // Menggunakan Named Constructor dari Pertemuan 2
//   final nasiGoreng = Produk.restok(
//     'MKN001',
//     'Nasi Goreng',
//     'Makanan Berat',
//     15000,
//     20,
//   );
//
//   final esTeh = Produk.baru(
//     'MNM001',
//     'Es Teh Manis',
//     'Minuman Dingin',
//     5000,
//   );
//
//   // Uji Coba Method dari Pertemuan 3
//   print(nasiGoreng.tampilkanInfo('Menu: '));
//
//   // Menguji optional positional
//   nasiGoreng.tambahStok(5, 'kiriman pagi');
//
//   // Menguji named required parameter
//   nasiGoreng.aturDiskon(persen: 10, alasan: 'promo akhir pekan');
//
//   // Menguji cetak struk
//   print(nasiGoreng.cetakStruk());
//
//   print('-------------------');
//   print('${esTeh.nama}: stok ${esTeh.stok}, tersedia: ${esTeh.tersedia}');
// }
//
// void main() {
//   final kategoriUnik = <String>{};
//   kategoriUnik.add('Makanan Berat');
//   kategoriUnik.add('Minuman Dingin');
//   kategoriUnik.add('Makanan Berat'); // Duplikat, akan diabaikan
//
//   print(kategoriUnik); // Hanya menghasilkan 2 elemen unik
// }
//
// void main() {
//   final List<Produk> katalog = [
//     ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 10),
//     ProdukMinuman.restok('MNM001', 'Es Teh Manis', 5000, 20),
//   ];
// // Loop yang SAMA, method yang SAMA namanya, tapi hasil BEDA per jenis 'produk'.
//   for (final produk in katalog) {
//   print('${produk.nama}: pajak Rp${produk.hitungPajak()}');
//   }
// }


// PERTEMUAN 10

import 'models/exceptions.dart';
import 'models/keranjang.dart';
import 'models/produk_makanan.dart';

void main() {
  final produk = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 2);
  final keranjang = Keranjang()..tambah(produk, jumlah: 5); // sengaja melebihi stok

  try {
    final transaksi = keranjang.checkout();
    print('Checkout berhasil: ${transaksi.idTransaksi}');
  } on StokTidakCukupException catch (e) {
    print('Gagal: ${e.pesan}');
  } on KeranjangKosongException catch (e) {
    print('Gagal: ${e.pesan}');
  } finally {
    print('Proses checkout selesai diproses.'); // selalu jalan, berhasil atau gagal
  }
}