<%@ page import="java.sql.*" %>
<%@ page import="db.DBConnection" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Complaints — ResolveNow</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        * { box-sizing: border-box; }

        body {
            font-family: 'Inter', sans-serif;
            background: #f1f5f9;
            min-height: 100vh;
        }


.btn-dashboard {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    background: #fff;
    color: #2563eb;
    padding: 10px 18px;
    border-radius: 12px;
    font-weight: 600;
    font-size: 0.9rem;
    text-decoration: none;
    border: 1px solid #e2e8f0;
    box-shadow: 0 2px 6px rgba(0,0,0,0.05);
    transition: all 0.2s ease;
}

.btn-dashboard:hover {
    background: #f8fafc;
    transform: translateY(-1px);
}

        /* ── Top Navbar ── */
        .rn-navbar {
            background: #fff;
            border-bottom: 1px solid #e2e8f0;
            padding: 0 2rem;
            height: 62px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            position: sticky;
            top: 0;
            z-index: 100;
            box-shadow: 0 1px 8px rgba(0,0,0,0.04);
        }
        .brand-wrap { display: flex; align-items: center; gap: 10px; }
        .brand-logo {
            width: 34px; height: 34px; border-radius: 9px;
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            display: flex; align-items: center; justify-content: center;
        }
        .brand-logo svg { width: 18px; height: 18px; stroke: #fff; fill: none; stroke-width: 2.2; }
        .brand-name { font-size: 1.15rem; font-weight: 700; color: #1e293b; letter-spacing: -0.02em; }
        .brand-name span { color: #2563eb; }
        .admin-pill {
            background: #eff6ff; color: #1d4ed8;
            border: 1px solid #bfdbfe;
            font-size: 0.73rem; font-weight: 600;
            padding: 5px 14px; border-radius: 20px;
            display: flex; align-items: center; gap: 6px;
        }
        .admin-pill svg { width: 12px; height: 12px; stroke: currentColor; fill: none; stroke-width: 2; }
      
        /* ── Page Wrapper ── */
        .page-wrap { max-width: 1200px; margin: 0 auto; padding: 2rem 1.5rem; }

        /* ── Stat Cards ── */
        .stat-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 14px;
            margin-bottom: 1.8rem;
        }
        .stat-card {
            background: #fff;
            border-radius: 14px;
            border: 0.5px solid #e2e8f0;
            padding: 1.1rem 1.25rem;
            animation: fadeIn 0.4s ease both;
        }
        @keyframes fadeIn { from{opacity:0;transform:translateY(10px)} to{opacity:1;transform:translateY(0)} }
        .stat-label { font-size: 0.75rem; color: #64748b; font-weight: 500; margin-bottom: 6px; display: flex; align-items: center; gap: 6px; }
        .stat-dot { width: 8px; height: 8px; border-radius: 50%; display: inline-block; }
        .stat-val { font-size: 1.75rem; font-weight: 700; color: #1e293b; }

        /* ── Toolbar ── */
        .toolbar {
            background: #fff;
            border-radius: 14px;
            border: 0.5px solid #e2e8f0;
            padding: 1rem 1.4rem;
            margin-bottom: 1.2rem;
            display: flex;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }
        .toolbar-title { font-size: 1rem; font-weight: 600; color: #1e293b; flex: 1; }
        .rn-select {
            padding: 0.48rem 0.9rem;
            border: 1.5px solid #e2e8f0;
            border-radius: 9px;
            font-size: 0.83rem;
            color: #374151;
            background: #f8fafc;
            outline: none;
            font-family: 'Inter', sans-serif;
            cursor: pointer;
            transition: border-color .18s;
        }
        .rn-select:focus { border-color: #2563eb; box-shadow: 0 0 0 3px rgba(37,99,235,0.10); }
        .btn-filter {
            padding: 0.48rem 1.1rem;
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            color: #fff; border: none; border-radius: 9px;
            font-size: 0.83rem; font-weight: 600;
            cursor: pointer; font-family: 'Inter', sans-serif;
            transition: filter .15s;
        }
        .btn-filter:hover { filter: brightness(1.08); }

        /* ── Alert messages ── */
        .rn-alert {
            border-radius: 10px; padding: 0.7rem 1rem;
            font-size: 0.83rem; font-weight: 500;
            margin-bottom: 1rem; display: flex; align-items: center; gap: 8px;
        }
        .rn-alert-success { background: #f0fdf4; border: 1px solid #bbf7d0; color: #15803d; }
        .rn-alert-error   { background: #fef2f2; border: 1px solid #fecaca; color: #b91c1c; }

        /* ── Table Card ── */
        .table-card {
            background: #fff;
            border-radius: 14px;
            border: 0.5px solid #e2e8f0;
            overflow: hidden;
        }
        .rn-table { width: 100%; border-collapse: collapse; }
        .rn-table thead tr { background: #f8fafc; border-bottom: 1px solid #e2e8f0; }
        .rn-table th {
            padding: 0.8rem 1rem;
            font-size: 0.72rem;
            font-weight: 600;
            color: #64748b;
            text-align: left;
            text-transform: uppercase;
            letter-spacing: 0.06em;
            white-space: nowrap;
        }
        .rn-table td {
            padding: 0.9rem 1rem;
            font-size: 0.83rem;
            color: #1e293b;
            border-bottom: 0.5px solid #f1f5f9;
            vertical-align: middle;
        }
        .rn-table tr:last-child td { border-bottom: none; }
        .rn-table tbody tr:hover td { background: #fafbff; }

        .id-cell { font-family: monospace; color: #94a3b8; font-size: 0.78rem; }

        .user-cell { display: flex; align-items: center; gap: 8px; }
        .avatar {
            width: 30px; height: 30px; border-radius: 50%;
            background: #eff6ff; color: #1d4ed8;
            font-size: 0.68rem; font-weight: 700;
            display: flex; align-items: center; justify-content: center;
            flex-shrink: 0;
        }

        .desc-cell {
            max-width: 200px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            color: #64748b;
            font-size: 0.8rem;
        }

        /* Status Badges */
        .s-badge { padding: 4px 11px; border-radius: 20px; font-size: 0.72rem; font-weight: 600; display: inline-block; }
        .s-pending    { background: #fef9c3; color: #854d0e; border: 1px solid #fde68a; }
        .s-inprogress { background: #eff6ff; color: #1d4ed8; border: 1px solid #bfdbfe; }
        .s-resolved   { background: #f0fdf4; color: #15803d; border: 1px solid #bbf7d0; }

        /* Inline update form */
        .update-form { display: flex; align-items: center; gap: 7px; }
        .status-select {
            padding: 0.4rem 0.75rem;
            border: 1.5px solid #e2e8f0;
            border-radius: 8px;
            font-size: 0.78rem;
            color: #374151;
            background: #f8fafc;
            outline: none;
            font-family: 'Inter', sans-serif;
            cursor: pointer;
            transition: border-color .2s, box-shadow .2s;
        }
        .status-select:focus { border-color: #2563eb; box-shadow: 0 0 0 3px rgba(37,99,235,0.09); }
        .btn-update {
            padding: 0.4rem 0.9rem;
            background: #2563eb;
            color: #fff; border: none; border-radius: 8px;
            font-size: 0.76rem; font-weight: 600;
            cursor: pointer; font-family: 'Inter', sans-serif;
            transition: filter .15s, transform .12s;
            white-space: nowrap;
        }
        .btn-update:hover { filter: brightness(1.1); }
        .btn-update:active { transform: scale(0.97); }

        /* No permission label */
        .no-perm {
            font-size: 0.75rem;
            color: #94a3b8;
            font-style: italic;
        }

        /* Empty state */
        .empty-state {
            text-align: center; padding: 3rem 1rem;
            color: #94a3b8; font-size: 0.88rem;
        }
        .empty-state svg { width: 48px; height: 48px; stroke: #cbd5e1; fill: none; stroke-width: 1.5; margin-bottom: 1rem; }

        /* Footer */
        .rn-footer { text-align: center; padding: 2rem; font-size: 0.78rem; color: #94a3b8; }

        @media (max-width: 768px) {
            .stat-grid { grid-template-columns: repeat(2, 1fr); }
            .rn-table th:nth-child(5), .rn-table td:nth-child(5) { display: none; }
        }
    </style>
</head>
<body>

<%-- ══════════════════════════════════════════
     FIX 1: Session / role guard
     — Moved BEFORE any output so sendRedirect()
       works without "headers already sent" error.
     ══════════════════════════════════════════ --%>
<%
    String sessionRole = (String) session.getAttribute("role");
    if (sessionRole == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    if (!sessionRole.equalsIgnoreCase("admin")) {
        response.sendRedirect("dashboard.jsp");
        return;
    }
%>

<%-- ══════════════════════════════════════════
     FIX 2: POST handler
     — Validates inputs strictly before any DB work.
     — Uses try/finally to guarantee connection close.
     — Redirects back to THIS file's exact name.
     ══════════════════════════════════════════ --%>
<%
    if ("POST".equalsIgnoreCase(request.getMethod())) {

        String updateId     = request.getParameter("complaint_id");
        String updateStatus = request.getParameter("new_status");

        boolean validId     = (updateId != null && updateId.matches("\\d+"));
        boolean validStatus = "Pending".equals(updateStatus)
                           || "In Progress".equals(updateStatus)
                           || "Resolved".equals(updateStatus);

        if (!validId || !validStatus) {
            session.setAttribute("flashMsg",  "Invalid request. Please try again.");
            session.setAttribute("flashType", "error");
            // FIX: redirect target matches THIS file's name exactly
            response.sendRedirect("adminManageComplaint.jsp");
            return;
        }

        Connection        updCon = null;
        PreparedStatement updPs  = null;

        try {
            updCon = DBConnection.getConnection();

            updPs = updCon.prepareStatement(
                "UPDATE complaints SET status = ? WHERE complaint_id = ?");
            updPs.setString(1, updateStatus);
            updPs.setInt(2, Integer.parseInt(updateId));

            int rows = updPs.executeUpdate();

            if (rows > 0) {
                session.setAttribute("flashMsg",
                    "Complaint #" + updateId + " status changed to \"" + updateStatus + "\".");
                session.setAttribute("flashType", "success");
            } else {
                session.setAttribute("flashMsg",
                    "No complaint found with ID #" + updateId + ". Nothing was updated.");
                session.setAttribute("flashType", "error");
            }

        } catch (SQLException e) {
            session.setAttribute("flashMsg",  "Database error: " + e.getMessage());
            session.setAttribute("flashType", "error");
            e.printStackTrace();

        } finally {
            // FIX: always close PS before connection, independently
            if (updPs  != null) try { updPs.close();  } catch (SQLException ignored) {}
            if (updCon != null) try { updCon.close(); } catch (SQLException ignored) {}
        }

        // FIX: redirect target matches THIS file's name exactly
        response.sendRedirect("adminManageComplaint.jsp");
        return;
    }
%>

<!-- ── Navbar ── -->
<nav class="rn-navbar">
    <div class="brand-wrap">
        <div class="brand-logo">
            <svg viewBox="0 0 24 24" stroke-linecap="round" stroke-linejoin="round">
                <circle cx="12" cy="12" r="9"/>
                <path d="M9 12l2 2 4-4"/>
            </svg>
        </div>
        <div class="brand-name">Resolve<span>Now</span></div>
    </div>
    <div class="admin-pill">
        <svg viewBox="0 0 24 24"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>
        Admin Panel
    </div>
</nav>

<div class="page-wrap">

    <div class="mb-3">
        <a href="dashboard.jsp" class="btn-dashboard">
            ← Back to Dashboard
        </a>
    </div>

<%-- ══════════════════════════════════════════
     Flash message display
     ══════════════════════════════════════════ --%>
<%
    String flashMsg  = (String) session.getAttribute("flashMsg");
    String flashType = (String) session.getAttribute("flashType");
    if (flashMsg != null) {
        session.removeAttribute("flashMsg");
        session.removeAttribute("flashType");
%>
    <div class="rn-alert rn-alert-<%= flashType %>">
        <% if ("success".equals(flashType)) { %>&#10003;<% } else { %>&#9888;<% } %>
        <%= flashMsg %>
    </div>
<% } %>

<%-- ══════════════════════════════════════════
     FIX 3: Stats + main query
     — Single Connection declared as null.
     — Wrapped in try/finally so it ALWAYS closes,
       even if an exception is thrown mid-page.
     ══════════════════════════════════════════ --%>
<%
    Connection        con    = null;
    PreparedStatement statPs = null;
    ResultSet         statRs = null;
    PreparedStatement ps     = null;
    ResultSet         rs     = null;

    int totalCount = 0, pendingCount = 0, progressCount = 0, resolvedCount = 0;
    String statusFilter = request.getParameter("status");

    try {
        con = DBConnection.getConnection();

        // ── Stats counts ──
        statPs = con.prepareStatement(
            "SELECT status, COUNT(*) AS cnt FROM complaints GROUP BY status");
        statRs = statPs.executeQuery();
        while (statRs.next()) {
            int c = statRs.getInt("cnt");
            totalCount += c;
            String s = statRs.getString("status");
            if ("Pending".equals(s))     pendingCount  = c;
            if ("In Progress".equals(s)) progressCount = c;
            if ("Resolved".equals(s))    resolvedCount = c;
        }
%>

    <!-- ── Stat Cards ── -->
    <div class="stat-grid">
        <div class="stat-card">
            <div class="stat-label">Total Complaints</div>
            <div class="stat-val"><%= totalCount %></div>
        </div>
        <div class="stat-card">
            <div class="stat-label">
                <span class="stat-dot" style="background:#f59e0b;"></span>Pending
            </div>
            <div class="stat-val" style="color:#b45309;"><%= pendingCount %></div>
        </div>
        <div class="stat-card">
            <div class="stat-label">
                <span class="stat-dot" style="background:#2563eb;"></span>In Progress
            </div>
            <div class="stat-val" style="color:#1d4ed8;"><%= progressCount %></div>
        </div>
        <div class="stat-card">
            <div class="stat-label">
                <span class="stat-dot" style="background:#16a34a;"></span>Resolved
            </div>
            <div class="stat-val" style="color:#15803d;"><%= resolvedCount %></div>
        </div>
    </div>

    <!-- ── Toolbar + Filter ── -->
    <div class="toolbar">
        <span class="toolbar-title">All Complaints</span>
        <%-- FIX: GET form — action matches THIS file's name exactly --%>
        <form method="get" action="adminManageComplaint.jsp" style="display:flex;gap:8px;align-items:center;">
            <select name="status" class="rn-select">
                <option value="">All Status</option>
                <option value="Pending"     <%= "Pending".equals(statusFilter)     ? "selected" : "" %>>Pending</option>
                <option value="In Progress" <%= "In Progress".equals(statusFilter) ? "selected" : "" %>>In Progress</option>
                <option value="Resolved"    <%= "Resolved".equals(statusFilter)    ? "selected" : "" %>>Resolved</option>
            </select>
            <button type="submit" class="btn-filter">Filter</button>
        </form>
    </div>

    <!-- ── Complaints Table ── -->
    <div class="table-card">

<%
        // ── Fetch filtered complaints ──
        if (statusFilter != null && !statusFilter.trim().isEmpty()) {
            ps = con.prepareStatement(
                "SELECT c.*, u.name FROM complaints c " +
                "JOIN users u ON c.user_id = u.user_id " +
                "WHERE c.status = ? ORDER BY c.complaint_id DESC");
            ps.setString(1, statusFilter);
        } else {
            ps = con.prepareStatement(
                "SELECT c.*, u.name FROM complaints c " +
                "JOIN users u ON c.user_id = u.user_id " +
                "ORDER BY c.complaint_id DESC");
        }
        rs = ps.executeQuery();
        boolean hasRows = false;
%>
        <table class="rn-table">
            <thead>
                <tr>
                    <th>#ID</th>
                    <th>User</th>
                    <th>Title</th>
                    <th>Location</th>
                    <th>Description</th>
                    <th>Current Status</th>
                    <th>Update Status</th>
                </tr>
            </thead>
            <tbody>
<%
        while (rs.next()) {
            hasRows = true;
            String cStatus  = rs.getString("status");
            String userName = rs.getString("name");
            String initials = "??";
            if (userName != null && userName.trim().length() >= 1) {
                String[] parts = userName.trim().split(" ");
                if (parts.length >= 2) {
                    initials = (parts[0].substring(0, 1) + parts[1].substring(0, 1)).toUpperCase();
                } else if (parts[0].length() >= 2) {
                    initials = parts[0].substring(0, 2).toUpperCase();
                } else {
                    initials = parts[0].substring(0, 1).toUpperCase();
                }
            }

            String badgeClass = "s-pending";
            if ("In Progress".equals(cStatus))  badgeClass = "s-inprogress";
            else if ("Resolved".equals(cStatus)) badgeClass = "s-resolved";

            String avatarStyle = "background:#eff6ff;color:#1d4ed8;";
            if ("Resolved".equals(cStatus) || "In Progress".equals(cStatus))
                avatarStyle = "background:#f0fdf4;color:#15803d;";
%>
                <tr>
                    <td class="id-cell">#<%= rs.getInt("complaint_id") %></td>
                    <td>
                        <div class="user-cell">
                            <div class="avatar" style="<%= avatarStyle %>"><%= initials %></div>
                            <%= userName %>
                        </div>
                    </td>
                    <td><%= rs.getString("title") %></td>
                    <td><%= rs.getString("location") %></td>
                    <td class="desc-cell" title="<%= rs.getString("description") %>">
                        <%= rs.getString("description") %>
                    </td>
                    <td>
                        <span class="s-badge <%= badgeClass %>"><%= cStatus %></span>
                    </td>

                    <%-- ── Update Status Column ── --%>
                    <td>
<%
            if ("admin".equalsIgnoreCase(sessionRole)) {
%>
                        <%-- FIX: action matches THIS file's name exactly --%>
                        <form method="post" action="adminManageComplaint.jsp" class="update-form">
                            <input type="hidden" name="complaint_id" value="<%= rs.getInt("complaint_id") %>">
                            <select name="new_status" class="status-select">
                                <option value="Pending"     <%= "Pending".equals(cStatus)     ? "selected" : "" %>>Pending</option>
                                <option value="In Progress" <%= "In Progress".equals(cStatus) ? "selected" : "" %>>In Progress</option>
                                <option value="Resolved"    <%= "Resolved".equals(cStatus)    ? "selected" : "" %>>Resolved</option>
                            </select>
                            <button type="submit" class="btn-update">Update</button>
                        </form>
<%
            } else {
%>
                        <span class="no-perm">No Permission</span>
<%
            }
%>
                    </td>
                </tr>
<%
        } // end while

        if (!hasRows) {
%>
                <tr>
                    <td colspan="7">
                        <div class="empty-state">
                            <svg viewBox="0 0 24 24"><path d="M9 17H5a2 2 0 0 0-2 2v0a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v0a2 2 0 0 0-2-2h-4"/><path d="M12 3v14"/><path d="M8 11l4 4 4-4"/></svg>
                            <div>No complaints found for the selected filter.</div>
                        </div>
                    </td>
                </tr>
<%
        }
%>
            </tbody>
        </table>
    </div>

<%-- ══════════════════════════════════════════
     FIX 3 (continued): finally block closes ALL
     resources in reverse-open order regardless
     of whether an exception occurred above.
     ══════════════════════════════════════════ --%>
<%
    } catch (SQLException e) {
        e.printStackTrace();
%>
    <div class="rn-alert rn-alert-error">&#9888; Database error: <%= e.getMessage() %></div>
<%
    } finally {
        if (rs     != null) try { rs.close();     } catch (SQLException ignored) {}
        if (ps     != null) try { ps.close();     } catch (SQLException ignored) {}
        if (statRs != null) try { statRs.close(); } catch (SQLException ignored) {}
        if (statPs != null) try { statPs.close(); } catch (SQLException ignored) {}
        if (con    != null) try { con.close();    } catch (SQLException ignored) {}
    }
%>

    <div class="rn-footer">© 2026 ResolveNow | Complaint Management System</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
