package classes;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

public class JDBC {

    // Atribut (field) untuk menyimpan state koneksi dan status pesan
    Connection con;
    Statement stmt;
    public boolean isConnected;
    public String message;

    // Konstruktor: otomatis dijalankan saat objek 'new JDBC()' dibuat
    public JDBC() {
        try {
            // Memuat kelas driver MySQL/MariaDB versi modern (Connector/J 8.x)
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Alamat koneksi menuju database 'test' di server lokal port 3306
            String url = "jdbc:mysql://localhost:3306/test?useSSL=false&serverTimezone=Asia/Jakarta";

            // Membuka koneksi menggunakan username 'root' dan password yang telah diatur
            con = DriverManager.getConnection(url, "root", "PASSWORD_ROOT_KAMU");

            // Menyiapkan objek Statement untuk mengeksekusi perintah SQL
            stmt = con.createStatement();

            isConnected = true;
            message = "DB connected";
        } catch (Exception e) {
            // Blok catch menangkap error jika koneksi gagal agar aplikasi tidak crash
            isConnected = false;
            message = e.getMessage();
        }
    }

    // Method untuk menjalankan query perubahan data (INSERT, UPDATE, DELETE)
    public void runQuery(String query) {
        try {
            if (stmt == null) {
                message = "Statement belum siap (koneksi gagal)";
                return;
            }
            // executeUpdate mengembalikan jumlah baris yang terpengaruh oleh query
            int result = stmt.executeUpdate(query);
            message = "info: " + result + " rows affected";
        } catch (Exception e) {
            message = e.getMessage();
        }
    }

    // Method untuk mengambil data dari database (SELECT)
    public ResultSet getData(String query) {
        ResultSet rs = null;
        try {
            if (stmt == null) {
                message = "Statement belum siap (koneksi gagal)";
                return null;
            }
            rs = stmt.executeQuery(query);
        } catch (Exception e) {
            message = e.getMessage();
        }
        return rs;
    }

    // Method untuk menutup Statement dan Connection setelah selesai digunakan
    public void disconnect() {
        try {
            // Pengecekan null mencegah NullPointerException jika koneksi sejak awal gagal
            if (stmt != null) {
                stmt.close();
            }
            if (con != null) {
                con.close();
            }
            message = "DB disconnected";
        } catch (Exception e) {
            message = e.getMessage();
        }
    }
}
