package servlets;

import classes.JDBC;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet untuk memproses penambahan dan pembaruan data eksperimen model Data Science.
 */
@WebServlet(name = "EksperimenServlet", urlPatterns = {"/EksperimenServlet"})
public class EksperimenServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private static final int MAX_NAMA_MODEL_LEN = 50;
    private static final int MAX_ALGORITMA_LEN = 30;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Mutasi data hanya dilakukan melalui POST; arahkan request GET ke halaman daftar.
        response.sendRedirect("daftareksperimen.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String menu = trimOrNull(request.getParameter("m"));
        boolean isUpdate = "upd".equals(menu);

        // Pastikan aksi selain tambah default atau m=upd tidak diproses (tanpa fitur Delete).
        if (menu != null && !menu.isEmpty() && !isUpdate) {
            response.sendRedirect("daftareksperimen.jsp");
            return;
        }

        String id = trimOrNull(request.getParameter("id"));
        if (isUpdate && (id == null || !id.matches("\\d+"))) {
            response.sendRedirect("daftareksperimen.jsp");
            return;
        }

        String namaModel = trimOrNull(request.getParameter("nama_model"));
        String algoritma = trimOrNull(request.getParameter("algoritma"));
        String akurasiRaw = trimOrNull(request.getParameter("akurasi"));

        if (!isValidText(namaModel, MAX_NAMA_MODEL_LEN)
                || !isValidText(algoritma, MAX_ALGORITMA_LEN)) {
            redirectToFormWithError(response, isUpdate, id, "input");
            return;
        }

        Double akurasi = parseValidAkurasi(akurasiRaw);
        if (akurasi == null) {
            redirectToFormWithError(response, isUpdate, id, "akurasi");
            return;
        }

        JDBC db = new JDBC();
        if (!db.isConnected) {
            redirectToFormWithError(response, isUpdate, id, "db");
            return;
        }

        String safeNama = escapeSql(namaModel);
        String safeAlgoritma = escapeSql(algoritma);
        if (isUpdate) {
            db.runQuery("UPDATE eksperimen SET nama_model = '" + safeNama
                    + "', algoritma = '" + safeAlgoritma
                    + "', akurasi = " + akurasi
                    + " WHERE id = " + id);
        } else {
            db.runQuery("INSERT INTO eksperimen (nama_model, algoritma, akurasi) VALUES ('"
                    + safeNama + "', '" + safeAlgoritma + "', " + akurasi + ")");
        }
        db.disconnect();

        response.sendRedirect("daftareksperimen.jsp");
    }

    private String trimOrNull(String value) {
        return (value == null) ? null : value.trim();
    }

    private boolean isValidText(String value, int maxLength) {
        return value != null && !value.isEmpty() && value.length() <= maxLength;
    }

    private Double parseValidAkurasi(String raw) {
        if (raw == null || raw.isEmpty()) {
            return null;
        }
        try {
            double parsed = Double.parseDouble(raw);
            if (!Double.isFinite(parsed) || parsed < 0.0 || parsed > 100.0) {
                return null;
            }
            return (parsed == 0.0) ? 0.0 : parsed;
        } catch (NumberFormatException e) {
            return null;
        }
    }

    private String escapeSql(String value) {
        return value.replace("\\", "\\\\").replace("'", "''");
    }

    private void redirectToFormWithError(HttpServletResponse response, boolean isUpdate,
            String id, String errorCode) throws IOException {
        if (isUpdate) {
            response.sendRedirect("editeksperimen.jsp?id=" + id + "&error=" + errorCode);
        } else {
            response.sendRedirect("tambaheksperimen.jsp?error=" + errorCode);
        }
    }

    @Override
    public String getServletInfo() {
        return "Servlet untuk menambah dan mengubah data eksperimen model";
    }
}
