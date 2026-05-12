<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="db.DBConnection" %>
<%@ page session="true" %>
<%
    HttpSession s = request.getSession(false);
    if (s == null || s.getAttribute("user_Id") == null) {
        response.sendRedirect("login");
        return;
    }
    if ("admin".equalsIgnoreCase((String) s.getAttribute("role"))) {
        response.sendRedirect("adminDashboard.jsp");
        return;
    }

    String  userName  = (String)  s.getAttribute("name");
    Integer userIdObj = (Integer) s.getAttribute("user_Id");

    if (userName == null || userIdObj == null) {
        response.sendRedirect("login");
        return;
    }
    int userId = userIdObj;

    ResultSet         rs5 = null;
    PreparedStatement ps5 = null;
    Connection        con = null;
    boolean           hasRows = false;

    try {
        con = DBConnection.getConnection();

        ps5 = con.prepareStatement(
            "SELECT complaint_id, title, category, priority, status, created_at, location " +
            "FROM complaints WHERE user_id = ? " +
            "ORDER BY created_at DESC LIMIT 5");
        ps5.setInt(1, userId);
        rs5 = ps5.executeQuery();
        hasRows = rs5.next();

    } catch (Exception e) {
        e.printStackTrace();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Complaints — ResolveNow</title>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:opsz,wght@9..40,300;9..40,400;9..40,500;9..40,600;9..40,700&family=Syne:wght@700;800&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">

    <style>
        :root {
            --blue-deep:    #0f4c81;
            --blue-mid:     #1a6bc4;
            --blue-bright:  #2c8af8;
            --blue-light:   #dbeafe;
            --green:        #16a34a;
            --green-light:  #dcfce7;
            --amber:        #d97706;
            --amber-light:  #fef3c7;
            --purple:       #7c3aed;
            --purple-light: #ede9fe;
            --rose:         #e11d48;
            --rose-light:   #ffe4e6;
            --bg:           #f0f4fa;
            --surface:      #ffffff;
            --border:       #e2e8f0;
            --text:         #0d1b2e;
            --muted:        #64748b;
            --shadow-sm:    0 1px 4px rgba(15,76,129,.07);
            --shadow-md:    0 6px 20px rgba(15,76,129,.10);
            --radius:       16px;
        }

        *, *::before, *::after { margin:0; padding:0; box-sizing:border-box; }

        body {
            font-family: 'DM Sans', sans-serif;
            background: var(--bg);
            color: var(--text);
            min-height: 100vh;
            display: flex; flex-direction: column;
        }

        /* ─── HEADER ─────────────────────── */
        header {
            background: var(--surface);
            border-bottom: 1px solid var(--border);
            position: sticky; top: 0; z-index: 100;
            box-shadow: 0 1px 8px rgba(15,76,129,.06);
        }
        .header-inner {
            max-width: 1280px; margin: 0 auto;
            padding: 0 28px; height: 66px;
            display: flex; align-items: center; justify-content: space-between;
        }
        .logo {
            display: flex; align-items: center; gap: 10px;
            text-decoration: none;
        }
        .logo-mark {
            width: 38px; height: 38px;
            background: linear-gradient(135deg, var(--blue-deep), var(--blue-bright));
            border-radius: 10px;
            display: grid; place-items: center;
        }
        .logo-name {
            font-family: 'Syne', sans-serif;
            font-size: 1.15rem; font-weight: 800;
            color: var(--text); letter-spacing: -.01em;
        }
        .header-right { display: flex; align-items: center; gap: 12px; }
        .welcome-chip {
            background: #e0f2fe; color: var(--blue-mid);
            font-size: .8rem; font-weight: 600;
            padding: 5px 14px; border-radius: 20px;
        }
        .btn-logout {
            display: inline-flex; align-items: center; gap: 6px;
            padding: 7px 16px;
            background: var(--rose-light); color: var(--rose);
            border: none; border-radius: 10px;
            font-family: inherit; font-size: .85rem; font-weight: 600;
            text-decoration: none; cursor: pointer;
            transition: background .2s, color .2s, transform .2s;
        }
        .btn-logout:hover { background: var(--rose); color: #fff; transform: translateY(-1px); }

        /* ─── MAIN ───────────────────────── */
        main { max-width: 1280px; margin: 0 auto; padding: 36px 28px 64px; flex: 1; width: 100%; }

        .page-header {
            display: flex; align-items: flex-start; justify-content: space-between;
            margin-bottom: 8px; flex-wrap: wrap; gap: 12px;
        }
        .page-title {
            font-family: 'Syne', sans-serif;
            font-size: 2rem; font-weight: 800; letter-spacing: -.02em;
        }
        .page-subtitle { color: var(--muted); font-size: .9rem; margin-top: 4px; }

        .btn-back {
            display: inline-flex; align-items: center; gap: 6px;
            padding: 9px 18px;
            background: var(--surface); color: var(--blue-mid);
            border: 1px solid var(--border); border-radius: 10px;
            font-family: inherit; font-size: .875rem; font-weight: 600;
            text-decoration: none;
            transition: background .2s, box-shadow .2s, transform .2s;
            box-shadow: var(--shadow-sm);
        }
        .btn-back:hover { background: var(--blue-light); transform: translateY(-1px); box-shadow: var(--shadow-md); }

        .section-label {
            font-size: .72rem; font-weight: 700;
            letter-spacing: .12em; text-transform: uppercase;
            color: var(--muted); margin: 28px 0 14px;
        }

        /* ─── TABLE CARD ─────────────────── */
        .table-card {
            background: var(--surface);
            border-radius: var(--radius);
            border: 1px solid var(--border);
            box-shadow: var(--shadow-sm);
            overflow: hidden;
        }
        .table-card-header {
            padding: 22px 26px;
            border-bottom: 1px solid var(--border);
            display: flex; align-items: center; justify-content: space-between;
        }
        .table-card-title {
            font-family: 'Syne', sans-serif;
            font-size: 1.1rem; font-weight: 800;
        }
        .btn-view-all {
            font-size: .8rem; font-weight: 600;
            color: var(--blue-mid); text-decoration: none;
            display: inline-flex; align-items: center; gap: 4px;
        }
        .btn-view-all:hover { color: var(--blue-deep); text-decoration: underline; }

        .table-wrap { overflow-x: auto; }
        table { width: 100%; border-collapse: collapse; }
        thead th {
            background: #f8fafc;
            padding: 11px 18px;
            text-align: left;
            font-size: .72rem; font-weight: 700;
            letter-spacing: .07em; text-transform: uppercase;
            color: var(--muted);
            border-bottom: 1px solid var(--border);
        }
        tbody td {
            padding: 14px 18px;
            border-bottom: 1px solid #f1f5f9;
            font-size: .875rem;
        }
        tbody tr:last-child td { border-bottom: none; }
        tbody tr:hover td { background: #f8fafc; }

        /* Badges */
        .badge {
            display: inline-flex; align-items: center; gap: 4px;
            padding: 3px 11px; border-radius: 20px;
            font-size: .75rem; font-weight: 700; letter-spacing: .02em;
        }
        .badge-pending    { background: var(--amber-light);  color: var(--amber); }
        .badge-resolved   { background: var(--green-light);  color: var(--green); }
        .badge-inprogress { background: var(--blue-light);   color: var(--blue-mid); }
        .badge-rejected   { background: var(--rose-light);   color: var(--rose); }

        /* Priority dots */
        .priority {
            display: inline-flex; align-items: center; gap: 5px;
            font-size: .82rem; font-weight: 500;
        }
        .dot { width: 8px; height: 8px; border-radius: 50%; flex-shrink: 0; }
        .dot-high   { background: var(--rose); }
        .dot-medium { background: var(--amber); }
        .dot-low    { background: var(--green); }

        /* Empty state */
        .empty-state {
            text-align: center; padding: 52px 20px;
            color: var(--muted);
        }
        .empty-state i { font-size: 2.5rem; opacity: .35; display: block; margin-bottom: 12px; }
        .empty-state p { font-size: .9rem; }

        /* ─── FOOTER ─────────────────────── */
        footer {
            background: var(--text); color: #94a3b8;
            text-align: center; padding: 20px;
            font-size: .8rem;
        }

        @media (max-width: 640px) {
            .page-title   { font-size: 1.5rem; }
            .welcome-chip { display: none; }
            main          { padding: 22px 14px 48px; }
            .header-inner { padding: 0 16px; }
        }
    </style>
</head>
<body>

<!-- ═══ HEADER ═══════════════════════════════════════════ -->
<header>
    <div class="header-inner">
        <a href="dashboard.jsp" class="logo">
            <div class="logo-mark">
                <i class="bi bi-shield-check-fill" style="color:#fff;font-size:1.1rem;"></i>
            </div>
            <span class="logo-name">ResolveNow</span>
        </a>
        <div class="header-right">
            <span class="welcome-chip">
                <i class="bi bi-person-circle"></i>&nbsp; <%= userName %>
            </span>
            <a href="logout.jsp" class="btn-logout">
                <i class="bi bi-box-arrow-right"></i> Logout
            </a>
        </div>
    </div>
</header>

<!-- ═══ MAIN ═════════════════════════════════════════════ -->
<main>

    <div class="page-header">
        <div>
            <h1 class="page-title">My Complaints</h1>
            <p class="page-subtitle">Track and manage all your submitted complaints</p>
        </div>
        <a href="dashboard.jsp" class="btn-back">
            <i class="bi bi-arrow-left"></i> Back to Dashboard
        </a>
    </div>

    <p class="section-label">Recent Activity</p>
    <div class="table-card">
        <div class="table-card-header">
            <span class="table-card-title">Recent Complaints</span>
            <a href="viewComplaints.jsp" class="btn-view-all">
                View all <i class="bi bi-arrow-right"></i>
            </a>
        </div>

        <% if (hasRows) { %>
        <div class="table-wrap">
            <table>
                <thead>
                    <tr>
                        <th>#ID</th>
                        <th>Title</th>
                        <th>Category</th>
                        <th>Priority</th>
                        <th>Status</th>
                        <th>Date</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    do {
                        int    cId      = rs5.getInt("complaint_id");
                        String title    = rs5.getString("title");
                        String category = rs5.getString("category");
                        String priority = rs5.getString("priority");
                        String status   = rs5.getString("status");
                        String created  = rs5.getString("created_at");
                        if (created != null && created.length() > 10)
                            created = created.substring(0, 10);

                        String badgeClass = "badge-pending";
                        String badgeIcon  = "bi-hourglass-split";
                        if      ("Resolved".equalsIgnoreCase(status))    { badgeClass = "badge-resolved";   badgeIcon = "bi-check2-circle"; }
                        else if ("In Progress".equalsIgnoreCase(status)) { badgeClass = "badge-inprogress"; badgeIcon = "bi-arrow-repeat"; }
                        else if ("Rejected".equalsIgnoreCase(status))    { badgeClass = "badge-rejected";   badgeIcon = "bi-x-circle"; }

                        String dotClass = "dot-medium";
                        if      ("High".equalsIgnoreCase(priority)) dotClass = "dot-high";
                        else if ("Low".equalsIgnoreCase(priority))  dotClass = "dot-low";
                    %>
                    <tr>
                        <td style="color:var(--muted);font-size:.8rem;">#<%= cId %></td>
                        <td><strong><%= title != null ? title : "—" %></strong></td>
                        <td><%= category != null ? category : "—" %></td>
                        <td>
                            <span class="priority">
                                <span class="dot <%= dotClass %>"></span>
                                <%= priority != null ? priority : "—" %>
                            </span>
                        </td>
                        <td>
                            <span class="badge <%= badgeClass %>">
                                <i class="bi <%= badgeIcon %>"></i>
                                <%= status %>
                            </span>
                        </td>
                        <td style="color:var(--muted);"><%= created != null ? created : "—" %></td>
                    </tr>
                    <% } while (rs5.next()); %>
                </tbody>
            </table>
        </div>
        <% } else { %>
        <div class="empty-state">
            <i class="bi bi-inbox"></i>
            <p>No complaints submitted yet.</p>
            <a href="addComplaint.jsp" style="display:inline-flex;align-items:center;gap:6px;margin-top:16px;padding:11px 18px;background:var(--blue-mid);color:#fff;border-radius:10px;font-weight:600;text-decoration:none;">
                Submit your first complaint <i class="bi bi-arrow-right"></i>
            </a>
        </div>
        <% } %>
    </div>

</main>

<!-- ═══ FOOTER ════════════════════════════════════════════ -->
<footer>
    <p>© 2026 ResolveNow &nbsp;·&nbsp; Complaint Management System — MCA Department</p>
</footer>

<%
try { if (rs5 != null) rs5.close(); } catch (Exception ignored) {}
try { if (ps5 != null) ps5.close(); } catch (Exception ignored) {}
try { if (con != null) con.close(); } catch (Exception ignored) {}
%>

</body>
</html>
