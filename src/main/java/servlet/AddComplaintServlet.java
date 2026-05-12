package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import db.DBConnection;

@WebServlet("/addComplaint")
public class AddComplaintServlet extends HttpServlet {

    // GET → show form (with session check)
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_Id") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        request.getRequestDispatcher("addComplaint.jsp").forward(request, response);
    }

    // POST → handle form submit
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ── Session check ─────────────────────────────
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_Id") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        int userId = (Integer) session.getAttribute("user_Id");

        // ── Get form data ─────────────────────────────
        String title       = request.getParameter("title");
        String description = request.getParameter("description");
        String category    = request.getParameter("category");
        String priority    = request.getParameter("priority");
        String location    = request.getParameter("location");

        // ── Validation ────────────────────────────────
        if (title == null || title.trim().isEmpty() ||
            description == null || description.trim().isEmpty() ||
            category == null || category.trim().isEmpty() ||
            priority == null || priority.trim().isEmpty() ||
            location == null || location.trim().isEmpty()) {

            request.setAttribute("error", "All fields are required.");
            request.getRequestDispatcher("addComplaint.jsp").forward(request, response);
            return;
        }

        // ── Insert into DB ────────────────────────────
        String sql = "INSERT INTO complaints (user_id, title, description, category, priority, status, created_at, location) " +
                     "VALUES (?, ?, ?, ?, ?, 'Pending', NOW(), ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setString(2, title.trim());
            ps.setString(3, description.trim());
            ps.setString(4, category.trim());
            ps.setString(5, priority.trim());
            ps.setString(6, location.trim());

            int rows = ps.executeUpdate();

            if (rows > 0) {
                request.setAttribute("success", "Complaint submitted successfully.");
            } else {
                request.setAttribute("error", "Failed to submit complaint.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Server error: " + e.getMessage());
        }

        // ── Always return to same page ─────────────────
        request.getRequestDispatcher("addComplaint.jsp").forward(request, response);
    }
}