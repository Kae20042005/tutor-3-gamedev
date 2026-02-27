# Tutorial 3 - Intro to game programming

## Double jump
Dalam program ini double jump diimplementasikan dengan menambahkan variabel baru, yaitu `allow_jump`. Jadi apabila karakter menyentuh tanah, `allow_jump` akan bernilai `true` dan apabila player menekan movement key atas (untuk lompat) ketika di udara maka `allow_jump` akan bernilai `false` sehingga pemain hanya dapat lompat sekali saja di udara.

## Dashing
Dalam program ini dashing diimplementasikan dengan menambah fungsi baru, yaitu `start_dash`. fungsi ini akan mengatur status dash, kecepatan dash, dan waktu dash. Untuk membbaca input double tap movement key, dilakukan dengan pembacaan selisih waktu tap pertama dengan tap kedua, apabila selisihnya masuk di variabel `dash_time`, makafungsi `start_dash` akan dieksekusi.

## Crouching
Dalam program ini crouching diimplementasikan dengan menambah line of code baru, yaitu ketika movement key bawah dipencet, karakter akan melakukan crouching. Ketika karakter sedang crouching movement speed berkurang sebanyak 0.5 dan karakter tidak dapat lompat

## Animation
Untuk animasi dalam program ini menggunakan `Sprite2DAnimated` pada karakter. Lalu, setiap animasi akan di assign sesuai dengan action in game pada fungsi `animate`.
