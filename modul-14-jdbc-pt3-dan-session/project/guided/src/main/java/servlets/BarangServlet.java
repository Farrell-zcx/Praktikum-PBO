package servlets;

import classes.JDBC;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "BarangServlet", urlPatterns = {"/BarangServlet"})
public class BarangServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String menu = request.getParameter("m");

        JDBC db = new JDBC();
        if (db.isConnected) {
            if ("del".equals(menu)) {
                String id = request.getParameter("id");
                if (id != null && id.trim().matches("\\d+")) {
                    db.runQuery("delete from barang where id_barang = '" + id.trim() + "'");
                }
            } else if ("upd".equals(menu)) {
                String id = request.getParameter("id");
                String nama = request.getParameter("nama");
                if (id != null && id.trim().matches("\\d+")
                        && nama != null && !nama.trim().isEmpty()) {
                    String safeNama = nama.trim().replace("\\", "\\\\").replace("'", "''");
                    db.runQuery("update barang set nama = '" + safeNama
                            + "' where id_barang = '" + id.trim() + "'");
                }
            } else {
                String nama = request.getParameter("nama");
                if (nama != null && !nama.trim().isEmpty()) {
                    String safeNama = nama.trim().replace("\\", "\\\\").replace("'", "''");
                    db.runQuery("insert into barang (nama) values ('" + safeNama + "')");
                }
            }
            db.disconnect();
        }
        response.sendRedirect("daftarbarang.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Servlet untuk mengelola CRUD data barang (insert, update, delete) dan redirect ke daftarbarang.jsp";
    }
}
