<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Uji Session</title>
    </head>
    <body>
        <h2>Pengujian HttpSession</h2>
        <form method="post" action="LoginServlet">
            <input type="radio" name="sess" value="on" checked />
            Create Session <br />
            <input type="radio" name="sess" value="off" />
            Destroy Session <br /><br />
            <input type="submit" value="OK" />
        </form>
        <hr />
        <%
            session = request.getSession();
            Object jspSession = session.getAttribute("JSP session");
            if (jspSession == null) {
                out.print("session belum dibuat");
            } else {
                out.print("session telah dibuat, isi session: " + jspSession);
            }
        %>
        <p><a href="daftarbarang.jsp">Kembali ke Daftar Barang</a></p>
    </body>
</html>
