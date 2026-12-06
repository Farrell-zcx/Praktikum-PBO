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
        String nama = request.getParameter("nama");

        if (nama != null && !nama.trim().isEmpty()) {
            JDBC db = new JDBC();
            if (db.isConnected) {
                String safeNama = nama.trim().replace("'", "''");
                db.runQuery("insert into barang (nama) values ('" + safeNama + "')");
                db.disconnect();
            }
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
        return "Servlet untuk menambah data barang ke database lalu redirect ke daftarbarang.jsp";
    }
}
