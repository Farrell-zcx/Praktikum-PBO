// =====================================================
// 11.3 JavaScript - Guided Modul 11
// =====================================================

// 11.3.2.2 Variabel & Dynamic Typing
console.log("=== 1. Variabel & Dynamic Typing ===");
var a;
var nama = "Budi";
console.log("Nilai awal a:", a);
console.log("Nilai awal nama:", nama);

nama = "Anton";
console.log("Nama diubah ke string:", nama);
nama = 1;
console.log("Nama diubah ke angka:", nama);

// 11.3.2.3 Array (1D, 2D, Akses Indeks, push, pop, length)
console.log("\n=== 2. Array ===");
var data = ["satu", 2, true];
var arr2 = [[1, 2], ["satu", "dua"]];

console.log("data[2]:", data[2]);
console.log("arr2[1][0]:", arr2[1][0]);
console.log("data[10] (di luar batas):", data[10]);

data.push("d");
console.log("Setelah push('d'):", data, "| length:", data.length);
var elemenPop = data.pop();
console.log("Elemen yang di-pop:", elemenPop, "| data sekarang:", data, "| length:", data.length);

// 11.3.2.4 Pengendalian Struktur (Percabangan === & Perulangan)
console.log("\n=== 3. Pengendalian Struktur ===");
var gelar;
var pendidikan = "S2";
if (pendidikan === "S1") {
    gelar = "Sarjana";
} else if (pendidikan === "S2") {
    gelar = "Master";
} else if (pendidikan === "S3") {
    gelar = "Doktor";
} else {
    gelar = "Tidak Diketahui";
}
console.log("Pendidikan:", pendidikan, "-> Gelar:", gelar);

var hitungan = [];
for (var i = 0; i < 5; i++) {
    hitungan.push(i + 1);
}
console.log("Hasil perulangan for (5 kali):", hitungan);

var percobaan = 0;
do {
    percobaan++;
} while (percobaan < 3);
console.log("Hasil perulangan do-while selesai pada percobaan ke:", percobaan);

// 11.3.3.1 & 11.3.3.2 Object Literal, Nested Object, & Akses/Ubah Property
console.log("\n=== 4. Object Literal & Akses Property ===");
var objek_kosong = {};
var mobil = {
    "warna-badan": "merah",
    "nomor-polisi": "BK1234AB"
};

var jadwalSederhana = {
    platform: 34,
    telah_berangkat: false,
    tujuan: "Medan",
    asal: "Jakarta"
};

var jadwal = {
    platform: 34,
    telah_berangkat: false,
    asal: {
        kode_kota: "MDN",
        nama_kota: "Medan",
        waktu: "2013-12-29 14:00"
    },
    tujuan: {
        kode_kota: "JKT",
        nama_kota: "Jakarta",
        waktu: "2013-12-29 17:30"
    }
};

console.log("objek_kosong:", objek_kosong);
console.log("jadwalSederhana:", jadwalSederhana);
console.log("mobil['warna-badan']:", mobil["warna-badan"]);
console.log("jadwal.platform:", jadwal.platform);
console.log("jadwal.asal.nama_kota:", jadwal.asal.nama_kota);
console.log("Properti belum ada (jadwal.nomor_kursi):", jadwal.nomor_kursi);

mobil["warna-badan"] = "pink";
mobil["jumlah-roda"] = 4;
mobil.bahan_bakar = "Bensin";
console.log("mobil setelah diubah & ditambah properti:", mobil);

// 11.3.3.3 Prototype pada JavaScript (Object.create)
console.log("\n=== 5. Prototype (Object.create) ===");
var mobilDasar = { nama: "Mobil", jumlahBan: 4 };
var truk = Object.create(mobilDasar);
console.log("truk.nama:", truk.nama, "| truk.jumlahBan:", truk.jumlahBan);

// 11.3.4 Function (Function Declaration, Function Expression, & Return)
console.log("\n=== 6. Function ===");
function tambahDeklarasi(x, y) {
    var hasil = x + y;
    return hasil;
}

var tambah = function (x, y) {
    return x + y;
};

var naikkan = function (n) {
    return n + 10;
};

var simpan = tambah(3, 5);
console.log("tambahDeklarasi(3, 5):", tambahDeklarasi(3, 5));
console.log("simpan = tambah(3, 5):", simpan);
console.log("tambah(simpan, 2):", tambah(simpan, 2));
console.log("tambah(tambah(2, 3), 4):", tambah(tambah(2, 3), 4));
console.log("naikkan(10):", naikkan(10));
console.log("naikkan(25):", naikkan(25));
console.log("tambah(naikkan(5), 7):", tambah(naikkan(5), 7));
