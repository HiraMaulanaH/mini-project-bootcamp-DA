# Mini Project SQL -- TheLook E-commerce
 
## Deskripsi Proyek

Mini project ini menggunakan **Google BigQuery** dan dataset publik
**TheLook E-commerce** untuk melakukan eksplorasi data produk,
pelanggan, pesanan, serta penjualan berdasarkan kategori.

Tujuan proyek: - Mengenal struktur data pada dataset e-commerce. -
Mengidentifikasi produk berdasarkan harga. - Menghitung jumlah produk
per kategori. - Menggabungkan data pesanan dengan data pelanggan. -
Menghitung nilai penjualan berdasarkan kategori produk.

## Tools dan Dataset

-   **Tools:** Google BigQuery
-   **Dataset:** `bigquery-public-data.thelook_ecommerce`

Tabel yang digunakan:

  -----------------------------------------------------------------------
  Tabel                               Kegunaan dalam analisis
  ----------------------------------- -----------------------------------
  `products`                          Informasi produk, kategori,
                                      departemen, merek, dan harga retail

  `orders`                            Informasi pesanan dan waktu
                                      pemesanan

  `users`                             Informasi pelanggan

  `order_items`                       Informasi item pesanan dan harga
                                      jual per item
  -----------------------------------------------------------------------

## Analisis dan Query

### 1. Analisis Produk

Menampilkan informasi dasar dari 20 produk, meliputi nama, kategori,
departemen, merek, dan harga retail.

``` sql
SELECT
    name,
    category,
    department,
    brand,
    retail_price
FROM `bigquery-public-data.thelook_ecommerce.products`
LIMIT 20;
```

**Konsep SQL:** `SELECT`, `FROM`, `LIMIT`

### 2. Identifikasi Produk Premium

Menampilkan produk dengan `retail_price` lebih dari 100, kemudian
mengurutkannya dari harga tertinggi ke terendah.

``` sql
SELECT
    name,
    category,
    brand,
    retail_price
FROM `bigquery-public-data.thelook_ecommerce.products`
WHERE retail_price > 100
ORDER BY retail_price DESC;
```

**Konsep SQL:** `WHERE`, operator `>`, `ORDER BY`, `DESC`

> Catatan: Batas harga pada query ini adalah nilai `retail_price` lebih
> dari 100 sesuai satuan yang tercatat pada dataset.

### 3. Evaluasi Kategori Produk

Menghitung jumlah produk pada setiap kategori dan mengurutkan kategori
berdasarkan jumlah produk terbanyak.

``` sql
SELECT
    category,
    COUNT(*) AS total_product
FROM `bigquery-public-data.thelook_ecommerce.products`
GROUP BY category
ORDER BY total_product DESC;
```

**Konsep SQL:** `COUNT(*)`, alias (`AS`), `GROUP BY`, `ORDER BY`

### 4. Mengenal Pelanggan dan Pesanan

Menggabungkan tabel `orders` dan `users` untuk menampilkan informasi
pesanan beserta nama pelanggan.

``` sql
SELECT
    o.order_id,
    o.status,
    o.created_at,
    u.first_name,
    u.last_name
FROM `bigquery-public-data.thelook_ecommerce.orders` AS o
INNER JOIN `bigquery-public-data.thelook_ecommerce.users` AS u
    ON o.user_id = u.id;
```

**Konsep SQL:** `INNER JOIN`, `ON`, alias tabel

### 5. Analisis Penjualan per Kategori

Menggabungkan tabel `order_items` dan `products`, lalu menjumlahkan
`sale_price` untuk setiap kategori produk. Hasil diurutkan dari total
nilai penjualan terbesar.

``` sql
SELECT
    p.category,
    SUM(oi.sale_price) AS total_nilai_penjualan
FROM `bigquery-public-data.thelook_ecommerce.order_items` AS oi
INNER JOIN `bigquery-public-data.thelook_ecommerce.products` AS p
    ON oi.product_id = p.id
GROUP BY p.category
ORDER BY total_nilai_penjualan DESC;
```

**Konsep SQL:** `INNER JOIN`, `SUM()`, `GROUP BY`, `ORDER BY DESC`

## Ringkasan Materi SQL

  -----------------------------------------------------------------------
  Materi                              Fungsi
  ----------------------------------- -----------------------------------
  `SELECT`                            Memilih kolom yang ingin
                                      ditampilkan

  `FROM`                              Menentukan tabel sumber data

  `WHERE`                             Memfilter baris berdasarkan kondisi

  `ORDER BY`                          Mengurutkan hasil query

  `ASC` / `DESC`                      Mengurutkan dari kecil ke besar /
                                      besar ke kecil

  `LIMIT`                             Membatasi jumlah baris hasil

  `COUNT()`                           Menghitung jumlah baris atau nilai
                                      non-`NULL`

  `SUM()`                             Menjumlahkan nilai numerik

  `GROUP BY`                          Mengelompokkan data berdasarkan
                                      kolom tertentu

  `INNER JOIN`                        Menggabungkan baris yang memiliki
                                      pasangan pada kedua tabel

  `ON`                                Menentukan kondisi penghubung
                                      antartabel

  `AS`                                Memberikan alias pada kolom atau
                                      tabel
  -----------------------------------------------------------------------

## Catatan Pengerjaan

-   Query menggunakan nama tabel lengkap dengan format
    `project.dataset.table`.
-   Nama tabel dibungkus dengan backtick agar aman digunakan, khususnya
    karena nama project mengandung tanda minus (`-`).
-   `total_product` dan `total_nilai_penjualan` merupakan alias hasil
    perhitungan, bukan kolom asli pada tabel sumber.
-   Pada analisis penjualan, nilai transaksi per item menggunakan
    `order_items.sale_price`, sesuai instruksi analisis.
-   Query analisis penjualan menghitung jumlah `sale_price` untuk item
    yang cocok pada hasil `INNER JOIN`; query ini tidak menambahkan
    filter status pesanan.

## Kesimpulan

Melalui mini project ini, dilakukan eksplorasi dasar dataset TheLook
E-commerce menggunakan SQL di BigQuery. Analisis mencakup informasi
produk, produk dengan harga retail tertentu, jumlah produk per kategori,
hubungan antara pelanggan dan pesanan, serta total nilai penjualan
berdasarkan kategori produk.

Proyek ini menjadi latihan dasar untuk memahami pengambilan data,
filtering, agregasi, pengelompokan, pengurutan, dan penggabungan tabel
menggunakan SQL.
