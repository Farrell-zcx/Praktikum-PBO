<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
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
                    if (rs != null && rs.next()) {
                        nama = rs.getString("nama");
                    }
                    db.disconnect();
                } else {
                    out.print("<p>" + db.message + "</p>");
                }
            }
        %>
        <form method="post" action="BarangServlet?m=upd&id=<%=id%>">
            Nama Barang: <input type="text" name="nama" maxlength="20" value="<%=nama%>" required /><br /><br />
            <input type="submit" value="Edit" />
        </form>
        <p><a href="daftarbarang.jsp">Kembali ke Daftar Barang</a></p>
    </body>
</html>
