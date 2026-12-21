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
        <title>Edit Barang</title>
    </head>
    <body>
        <h2>Form Edit Barang</h2>
        <%
            String id = "";
            String nama = "";
            String idParam = request.getParameter("id");

            if (idParam != null && idParam.trim().matches("\\d+")) {
                id = idParam.trim();
                JDBC db = new JDBC();
                if (db.isConnected) {
                    ResultSet rs = db.getData("select * from barang where id_barang = '" + id + "'");
                    if (rs != null) {
                        if (rs.next()) {
                            nama = rs.getString("nama");
                        }
                        rs.close();
                    }
                    db.disconnect();
                } else {
                    out.print("<p>" + escHtml(db.message) + "</p>");
                }
            }
        %>
        <form method="post" action="BarangServlet?m=upd&id=<%=id%>">
            Nama Barang: <input type="text" name="nama" maxlength="20" value="<%=escHtml(nama)%>" required /><br /><br />
            <input type="submit" value="Edit" />
        </form>
        <p><a href="daftarbarang.jsp">Kembali ke Daftar Barang</a></p>
    </body>
</html>
