<%@page import="classes.JDBC, java.sql.ResultSet, java.text.DecimalFormat, java.text.DecimalFormatSymbols, java.util.Locale"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%!
    private String escHtml(String value) {
        if (value == null) {
            return "";
        }
        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Eksperimen</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 24px; color: #222; }
            .error { background: #fee2e2; color: #991b1b; border: 1px solid #fca5a5; padding: 10px 14px; border-radius: 4px; margin-bottom: 14px; max-width: 460px; }
            label { display: block; margin-top: 10px; font-weight: bold; }
            input[type="text"], input[type="number"] { width: 320px; padding: 6px 8px; margin-top: 4px; }
            input[type="submit"] { margin-top: 14px; padding: 8px 16px; cursor: pointer; }
        </style>
    </head>
    <body>
        <h2>Form Edit Eksperimen</h2>
        <%
            String id = "";
            String namaModel = "";
            String algoritma = "";
            String akurasiVal = "";
            boolean found = false;
            String dbError = null;

            String idParam = request.getParameter("id");
            if (idParam != null && idParam.trim().matches("\\d+")) {
                id = idParam.trim();
                JDBC db = new JDBC();
                if (db.isConnected) {
                    ResultSet rs = db.getData("SELECT id, nama_model, algoritma, akurasi FROM eksperimen WHERE id = " + id);
                    if (rs != null) {
                        if (rs.next()) {
                            found = true;
                            namaModel = rs.getString("nama_model");
                            algoritma = rs.getString("algoritma");
                            DecimalFormat df = new DecimalFormat("0.######", DecimalFormatSymbols.getInstance(Locale.US));
                            akurasiVal = df.format(rs.getDouble("akurasi"));
                        }
                        rs.close();
                    } else {
                        dbError = db.message;
                    }
                    db.disconnect();
                } else {
                    dbError = db.message;
                }
            }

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

            if (dbError != null) {
        %>
        <div class="error"><%= escHtml(dbError) %></div>
        <%
            } else if (!found) {
        %>
        <div class="error">Data eksperimen dengan ID tersebut tidak ditemukan.</div>
        <%
            } else {
        %>
        <form method="post" action="EksperimenServlet?m=upd&id=<%= id %>">
            <label for="nama_model">Nama Model:</label>
            <input type="text" id="nama_model" name="nama_model" maxlength="50" value="<%= escHtml(namaModel) %>" required />

            <label for="algoritma">Algoritma:</label>
            <input type="text" id="algoritma" name="algoritma" maxlength="30" value="<%= escHtml(algoritma) %>" required />

            <label for="akurasi">Akurasi (%):</label>
            <input type="number" id="akurasi" name="akurasi" step="any" value="<%= akurasiVal %>" required />

            <br />
            <input type="submit" value="Update Eksperimen" />
        </form>
        <%
            }
        %>
        <p><a href="daftareksperimen.jsp">Kembali ke Daftar Eksperimen</a></p>
    </body>
</html>
