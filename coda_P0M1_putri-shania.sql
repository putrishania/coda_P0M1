/*
P0M1
Nama  :Putri Shania Noor
Batch : CODA-024-RMT

Program ini dibuat sebagai notebook milestone 1 dari phase 0 pembelajaran data analytics meliputi  pengambilan data dari halaman website retail, transform, analysis data dan penyimpanan database ke PostgreSQL.
*/

--===================================
-- 1. Membuat tabel menggunakan key/column yang sudah disesuaikan type data nya
--===================================
DROP TABLE IF EXISTS games;
CREATE TABLE games(
	nama_produk VARCHAR,
	deskripsi VARCHAR,
	harga NUMERIC(10, 2), --berdasarkan referensi google, dikarenakan type data berupa decimal. 10 menandakan total digit angka+decimal. sedangkan 2 menandakan total decimal
	status VARCHAR,
	category VARCHAR
);

--===================================
-- 2. Import data .csv
--===================================
COPY games(nama_produk, deskripsi, harga, status, category)
FROM '/Users/Shared/P0M1/coda_P0M1_putri-shania.csv'
DELIMITER ','
CSV HEADER;

--===================================
--3. Cek hasil import
--===================================
--Menhitung jumlah baris table setelah import
SELECT 'games' AS tabel, COUNT(*) AS jumlah_baris FROM games;
-- Hasil 128

--Cek \N sudah jadi NULL karena pada status ada value Null untuk out of stock
SELECT COUNT(*) AS masih_teks_backslash_n FROM games WHERE status = '\N';
-- Hasil 0

--Cek Keseluruhan tabel
SELECT*FROM games;

--Tidak dilakukan normalisasi, akrena category menunjukkan values yang lebih dari 1, sehingga hanya dilakukan explorasi data menggunakan pandas mengecek 2 values dari category