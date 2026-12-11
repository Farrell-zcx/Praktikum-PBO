<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Tambah Eksperimen</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 24px; color: #222; }
            .error { background: #fee2e2; color: #991b1b; border: 1px solid #fca5a5; padding: 10px 14px; border-radius: 4px; margin-bottom: 14px; max-width: 460px; }
            label { display: block; margin-top: 10px; font-weight: bold; }
            input[type="text"], input[type="number"] { width: 320px; padding: 6px 8px; margin-top: 4px; }
            input[type="submit"] { margin-top: 14px; padding: 8px 16px; cursor: pointer; }
        </style>
    </head>
    <body>
        <h2>Form Tambah Eksperimen</h2>
        <%
            String error = request.getParameter("error");
            if ("akurasi".equals(error)) {
        %>
        <div class="error">Nilai akurasi tidak valid! Harus berupa angka antara 0 sampai 100.</div>
        <%
            } else if ("input".equals(error)) {
        %>
        <div class="error">Nama Model (maks. 50 karakter) dan Algoritma (maks. 30 karakter) wajib diisi.</div>
        <%
            } else if ("db".equals(error)) {
        %>
        <div class="error">Gagal terhubung ke database. Pastikan MySQL aktif.</div>
        <%
            }
        %>
        <form method="post" action="EksperimenServlet">
            <label for="nama_model">Nama Model:</label>
            <input type="text" id="nama_model" name="nama_model" maxlength="50" required />

            <label for="algoritma">Algoritma:</label>
            <input type="text" id="algoritma" name="algoritma" maxlength="30" required />

            <label for="akurasi">Akurasi (%):</label>
            <input type="number" id="akurasi" name="akurasi" step="any" required />

            <br />
            <input type="submit" value="Simpan Eksperimen" />
        </form>
        <p><a href="daftareksperimen.jsp">Kembali ke Daftar Eksperimen</a></p>
    </body>
</html>
