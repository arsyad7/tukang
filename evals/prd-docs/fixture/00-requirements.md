# Kasir UMKM — Requirements

- Status: **Locked** (2026-12-01)

## Summary
- **Problem:** Warung/kedai kecil mencatat penjualan di buku; stok sering selisih dan omzet harian nggak jelas.
- **Users & roles:** Owner (semua akses, lihat laporan, kelola produk & kasir), Kasir (transaksi penjualan saja).
- **Goal:** Owner tahu omzet & stok harian tanpa hitung manual. KPI: 80% transaksi tercatat di app dalam 1 bulan pilot.
- **MVP scope:** produk & stok, transaksi penjualan (tunai & QRIS statis — kasir konfirmasi manual), laporan harian, multi-kasir 1 outlet. **Out of scope:** multi-outlet, integrasi payment gateway, akuntansi, printer struk bluetooth (phase 2).
- **Platform:** web app responsif (tablet di kasir, HP untuk owner).
- **Constraints:** 1 developer fullstack, 6 minggu, budget hosting < Rp300rb/bulan.

## Business rules
- BR-01 Penjualan mengurangi stok per item saat transaksi selesai; stok boleh minus tapi ditandai merah dan muncul di laporan.
- BR-02 Transaksi selesai tidak bisa diedit; pembatalan hanya oleh Owner dengan alasan, dan mengembalikan stok.
- BR-03 Harga di transaksi disimpan sebagai snapshot (perubahan harga produk tidak mengubah transaksi lama).
- BR-04 Laporan harian = 00:00–23:59 WIB.
- BR-05 Kasir tidak bisa melihat laporan omzet maupun harga modal.

## User stories
| ID | As a | I want | So that | Priority |
|---|---|---|---|---|
| US-01 | Owner | kelola produk (nama, harga jual, harga modal, stok) | data produk akurat | Must |
| US-02 | Kasir | buat transaksi dengan beberapa item dan pilih metode bayar | penjualan tercatat | Must |
| US-03 | Owner | batalkan transaksi dengan alasan | kesalahan bisa dikoreksi | Must |
| US-04 | Owner | lihat laporan harian (omzet, jumlah transaksi, item terlaris, stok minus) | tahu kondisi toko | Must |
| US-05 | Owner | tambah/nonaktifkan akun kasir | kontrol akses | Should |

## Non-functional
- NFR-01 Halaman transaksi siap dipakai < 2 detik di tablet low-end.
- NFR-02 Data dibackup harian.
