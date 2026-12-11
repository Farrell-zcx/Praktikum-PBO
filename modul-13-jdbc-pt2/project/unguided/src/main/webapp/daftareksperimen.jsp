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
        <title>Daftar Eksperimen Model</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 24px; color: #222; }
            .stats { display: flex; gap: 16px; margin-bottom: 16px; flex-wrap: wrap; }
            .stat-card { border: 1px solid #ccc; border-radius: 6px; padding: 12px 16px; min-width: 170px; background: #f9f9f9; }
            .stat-label { font-size: 13px; color: #555; margin-bottom: 4px; }
            .stat-value { font-size: 20px; font-weight: bold; }
            table { border-collapse: collapse; margin-top: 12px; width: 100%; max-width: 820px; }
            th, td { border: 1px solid #bbb; padding: 8px 12px; text-align: left; }
            th { background: #f0f0f0; }
            .status-baik { color: #146c2e; font-weight: bold; }
            .status-kurang { color: #b45309; font-weight: bold; }
        </style>
    </head>
    <body>
        <h2>Daftar Eksperimen Model</h2>
        <%
            int totalEksperimen = 0;
            double rataRata = 0.0;
            double tertinggi = 0.0;
            String dbError = null;

            DecimalFormat rowFormat = new DecimalFormat("0.######", DecimalFormatSymbols.getInstance(Locale.US));

            JDBC db = new JDBC();
            if (db.isConnected) {
                // Baca dan tutup ResultSet statistik dahulu karena JDBC memakai satu Statement aktif.
                ResultSet rsStats = db.getData(
                        "SELECT COUNT(*) AS total_eksperimen, "
                        + "COALESCE(AVG(akurasi), 0) AS rata_rata_akurasi, "
                        + "COALESCE(MAX(akurasi), 0) AS akurasi_tertinggi "
                        + "FROM eksperimen");
                if (rsStats != null) {
                    if (rsStats.next()) {
                        totalEksperimen = rsStats.getInt("total_eksperimen");
                        rataRata = rsStats.getDouble("rata_rata_akurasi");
                        tertinggi = rsStats.getDouble("akurasi_tertinggi");
                    }
                    rsStats.close();
                } else {
                    dbError = db.message;
                }
            } else {
                dbError = db.message;
            }
        %>

        <div class="stats">
            <div class="stat-card">
                <div class="stat-label">Total Eksperimen</div>
                <div class="stat-value"><%= totalEksperimen %></div>
            </div>
            <div class="stat-card">
                <div class="stat-label">Rata-rata Akurasi</div>
                <div class="stat-value"><%= String.format(Locale.US, "%.2f", rataRata) %>%</div>
            </div>
            <div class="stat-card">
                <div class="stat-label">Akurasi Tertinggi</div>
                <div class="stat-value"><%= String.format(Locale.US, "%.2f", tertinggi) %>%</div>
            </div>
        </div>

        <p><a href="tambaheksperimen.jsp">Tambah Eksperimen</a></p>

        <table>
            <tr>
                <th>ID</th>
                <th>Nama Model</th>
                <th>Algoritma</th>
                <th>Akurasi (%)</th>
                <th>Status</th>
                <th>Aksi</th>
            </tr>
            <%
                if (db.isConnected && dbError == null) {
                    ResultSet rs = db.getData("SELECT id, nama_model, algoritma, akurasi FROM eksperimen ORDER BY id ASC");
                    if (rs != null) {
                        boolean hasRows = false;
                        while (rs.next()) {
                            hasRows = true;
                            int id = rs.getInt("id");
                            String namaModel = rs.getString("nama_model");
                            String algoritma = rs.getString("algoritma");
                            double akurasi = rs.getDouble("akurasi");
                            boolean isBaik = (akurasi >= 80.0);
                            String statusText = isBaik ? "Baik" : "Perlu Ditingkatkan";
                            String statusClass = isBaik ? "status-baik" : "status-kurang";
            %>
            <tr>
                <td><%= id %></td>
                <td><%= escHtml(namaModel) %></td>
                <td><%= escHtml(algoritma) %></td>
                <td><%= rowFormat.format(akurasi) %></td>
                <td class="<%= statusClass %>"><%= statusText %></td>
                <td><a href="editeksperimen.jsp?id=<%= id %>">Update</a></td>
            </tr>
            <%
                        }
                        rs.close();
                        if (!hasRows) {
            %>
            <tr><td colspan="6">Belum ada data eksperimen.</td></tr>
            <%
                        }
                    } else {
            %>
            <tr><td colspan="6"><%= escHtml(db.message) %></td></tr>
            <%
                    }
                    db.disconnect();
                } else {
            %>
            <tr><td colspan="6"><%= escHtml(dbError) %></td></tr>
            <%
                    if (db.isConnected) {
                        db.disconnect();
                    }
                }
            %>
        </table>
    </body>
</html>
