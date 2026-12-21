<%@page import="classes.JDBC, java.sql.ResultSet"%>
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
        <title>Daftar Barang</title>
    </head>
    <body>
        <h2>Daftar Barang</h2>
        <p>
            <a href="tambahbarang.jsp">+ Tambah Barang</a>
            &nbsp;|&nbsp;
            <a href="session.jsp">Uji Session (14.3)</a>
        </p>
        <table border="1" cellpadding="6" cellspacing="0">
            <tr>
                <th>ID</th>
                <th>Nama</th>
                <th>Aksi</th>
            </tr>
            <%
                JDBC db = new JDBC();
                if (db.isConnected) {
                    ResultSet rs = db.getData("select * from barang");
                    if (rs != null) {
                        while (rs.next()) {
                            int idBarang = rs.getInt("id_barang");
                            out.print("<tr>");
                            out.print("<td>" + idBarang + "</td>");
                            out.print("<td>" + escHtml(rs.getString("nama")) + "</td>");
                            out.print("<td>"
                                    + "<a href='BarangServlet?m=del&id=" + idBarang + "'>Delete</a>"
                                    + " &nbsp; "
                                    + "<a href='editbarang.jsp?id=" + idBarang + "'>Update</a>"
                                    + "</td>");
                            out.print("</tr>");
                        }
                        rs.close();
                    } else {
                        out.print("<tr><td colspan='3'>" + escHtml(db.message) + "</td></tr>");
                    }
                    db.disconnect();
                } else {
                    out.print("<tr><td colspan='3'>" + escHtml(db.message) + "</td></tr>");
                }
            %>
        </table>
    </body>
</html>
