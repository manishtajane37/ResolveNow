<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="db.DBConnection" %>
<%@ page session="true" %>
<%
    // ── Session Guard ──────────────────────────────────────────────────────────
    HttpSession s = request.getSession(false);
    if (s == null || s.getAttribute("user_Id") == null) {
        response.sendRedirect("login");
        return;
    }
    if (!"admin".equalsIgnoreCase((String) s.getAttribute("role"))) {
        response.sendRedirect("dashboard.jsp");
        return;
    }

    String adminName = (String) s.getAttribute("name");
    if (adminName == null) adminName = "Admin";

    // ── DB Queries ─────────────────────────────────────────────────────────────
    int total    = 0;
    int pending  = 0;
    int progress = 0;
    int resolved = 0;

    Connection        con = null;
    PreparedStatement ps1 = null, ps2 = null, ps3 = null, ps4 = null;

    try {
        con = DBConnection.getConnection();

        ps1 = con.prepareStatement("SELECT COUNT(*) FROM complaints");
        ResultSet rs1 = ps1.executeQuery(); if (rs1.next()) total = rs1.getInt(1); rs1.close();

        ps2 = con.prepareStatement("SELECT COUNT(*) FROM complaints WHERE status='Pending'");
        ResultSet rs2 = ps2.executeQuery(); if (rs2.next()) pending = rs2.getInt(1); rs2.close();

        ps3 = con.prepareStatement("SELECT COUNT(*) FROM complaints WHERE status='In Progress'");
        ResultSet rs3 = ps3.executeQuery(); if (rs3.next()) progress = rs3.getInt(1); rs3.close();

        ps4 = con.prepareStatement("SELECT COUNT(*) FROM complaints WHERE status='Resolved'");
        ResultSet rs4 = ps4.executeQuery(); if (rs4.next()) resolved = rs4.getInt(1); rs4.close();

    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try { if (ps1 != null) ps1.close(); } catch (Exception ignored) {}
        try { if (ps2 != null) ps2.close(); } catch (Exception ignored) {}
        try { if (ps3 != null) ps3.close(); } catch (Exception ignored) {}
        try { if (ps4 != null) ps4.close(); } catch (Exception ignored) {}
        try { if (con != null) con.close();  } catch (Exception ignored) {}
    }

    int pctPending  = total > 0 ? (pending  * 100 / total) : 0;
    int pctProgress = total > 0 ? (progress * 100 / total) : 0;
    int pctResolved = total > 0 ? (resolved * 100 / total) : 0;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard — ResolveNow</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary:        #2563eb;
            --primary-light:  #3b82f6;
            --primary-dark:   #1d4ed8;
            --success:        #16a34a;
            --success-light:  #22c55e;
            --danger:         #dc2626;
            --danger-light:   #ef4444;
            --warning:        #d97706;
            --warning-light:  #f59e0b;
            --bg-start:       #eef2ff;
            --bg-end:         #f0fdf4;
            --card-bg:        #ffffff;
            --text-primary:   #0f172a;
            --text-secondary: #64748b;
            --border:         #e2e8f0;
            --shadow-sm:      0 1px 3px rgba(0,0,0,.06), 0 1px 2px rgba(0,0,0,.04);
            --shadow-md:      0 4px 16px rgba(0,0,0,.08), 0 2px 6px rgba(0,0,0,.04);
            --shadow-lg:      0 10px 40px rgba(0,0,0,.10), 0 4px 12px rgba(0,0,0,.05);
            --radius:         18px;
            --radius-sm:      12px;
        }

        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: 'Plus Jakarta Sans', sans-serif;
            background: linear-gradient(135deg, var(--bg-start) 0%, var(--bg-end) 100%);
            min-height: 100vh;
            color: var(--text-primary);
            padding-bottom: 60px;
        }

        /* ─── NAVBAR ─── */
        .navbar-resolvenow {
            background: rgba(255,255,255,0.92);
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            border-bottom: 1px solid var(--border);
            padding: 14px 0;
            position: sticky;
            top: 0;
            z-index: 1000;
            box-shadow: var(--shadow-sm);
        }

        .navbar-brand-custom {
            font-size: 1.45rem;
            font-weight: 800;
            color: var(--primary);
            letter-spacing: -0.5px;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .brand-dot {
            width: 8px; height: 8px;
            background: var(--primary);
            border-radius: 50%;
            animation: pulse-dot 2s infinite;
        }

        @keyframes pulse-dot {
            0%, 100% { opacity: 1; transform: scale(1); }
            50%       { opacity: 0.5; transform: scale(0.7); }
        }

        .nav-admin-badge {
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            color: #fff;
            font-size: .68rem;
            font-weight: 700;
            padding: 3px 10px;
            border-radius: 50px;
            letter-spacing: .5px;
            text-transform: uppercase;
        }

        .nav-user-pill {
            display: flex;
            align-items: center;
            gap: 8px;
            background: var(--bg-start);
            border: 1px solid var(--border);
            border-radius: 50px;
            padding: 6px 14px 6px 8px;
            font-size: .85rem;
            font-weight: 600;
            color: var(--text-primary);
            text-decoration: none;
            transition: all .2s;
        }

        .nav-user-pill:hover { background: var(--border); color: var(--text-primary); }

        .nav-avatar {
            width: 28px; height: 28px;
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            color: #fff;
            border-radius: 50%;
            display: grid;
            place-items: center;
            font-size: .75rem;
            font-weight: 700;
            flex-shrink: 0;
        }

        .btn-logout {
            background: transparent;
            border: 1.5px solid var(--danger);
            color: var(--danger);
            border-radius: 50px;
            padding: 6px 16px;
            font-size: .82rem;
            font-weight: 600;
            transition: all .25s;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 5px;
            white-space: nowrap;
        }

        .btn-logout:hover { background: var(--danger); color: #fff; }

        /* ─── PAGE HEADER ─── */
        .page-header { padding: 40px 0 10px; }

        .page-title {
            font-size: 1.9rem;
            font-weight: 800;
            color: var(--text-primary);
            letter-spacing: -0.5px;
        }

        .page-subtitle {
            font-size: .9rem;
            color: var(--text-secondary);
            margin-top: 4px;
        }

        .live-badge {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            background: #dcfce7;
            color: var(--success);
            font-size: .72rem;
            font-weight: 700;
            padding: 4px 10px;
            border-radius: 50px;
            letter-spacing: .4px;
            white-space: nowrap;
        }

        .live-dot {
            width: 6px; height: 6px;
            background: var(--success);
            border-radius: 50%;
            animation: pulse-dot 1.5s infinite;
            flex-shrink: 0;
        }

        /* ─── STAT CARDS ─── */
        .stat-card {
            background: var(--card-bg);
            border-radius: var(--radius);
            padding: 24px 20px;
            box-shadow: var(--shadow-md);
            border: 1px solid var(--border);
            position: relative;
            overflow: hidden;
            transition: transform .25s ease, box-shadow .25s ease;
            height: 100%;
        }

        .stat-card:hover {
            transform: translateY(-4px);
            box-shadow: var(--shadow-lg);
        }

        .stat-card::before {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0;
            height: 4px;
            border-radius: var(--radius) var(--radius) 0 0;
        }

        .stat-card.s-total::before    { background: linear-gradient(90deg, var(--primary), var(--primary-light)); }
        .stat-card.s-pending::before  { background: linear-gradient(90deg, var(--danger), var(--danger-light)); }
        .stat-card.s-progress::before { background: linear-gradient(90deg, var(--warning), var(--warning-light)); }
        .stat-card.s-resolved::before { background: linear-gradient(90deg, var(--success), var(--success-light)); }

        .stat-icon-wrap {
            width: 48px; height: 48px;
            border-radius: var(--radius-sm);
            display: grid;
            place-items: center;
            font-size: 1.3rem;
            margin-bottom: 14px;
            flex-shrink: 0;
        }

        .s-total    .stat-icon-wrap { background: #eff6ff; color: var(--primary); }
        .s-pending  .stat-icon-wrap { background: #fef2f2; color: var(--danger); }
        .s-progress .stat-icon-wrap { background: #fffbeb; color: var(--warning); }
        .s-resolved .stat-icon-wrap { background: #f0fdf4; color: var(--success); }

        .stat-number {
            font-size: 2.4rem;
            font-weight: 800;
            letter-spacing: -1px;
            line-height: 1;
            margin-bottom: 4px;
        }

        .s-total    .stat-number { color: var(--primary); }
        .s-pending  .stat-number { color: var(--danger); }
        .s-progress .stat-number { color: var(--warning); }
        .s-resolved .stat-number { color: var(--success); }

        .stat-label {
            font-size: .78rem;
            font-weight: 700;
            color: var(--text-secondary);
            text-transform: uppercase;
            letter-spacing: .6px;
        }

        .stat-trend {
            display: inline-flex;
            align-items: center;
            gap: 3px;
            font-size: .72rem;
            font-weight: 600;
            margin-top: 8px;
        }

        .stat-trend.up      { color: var(--success); }
        .stat-trend.down    { color: var(--danger); }
        .stat-trend.neutral { color: var(--text-secondary); }

        /* ─── PROGRESS CARD ─── */
        .progress-card {
            background: var(--card-bg);
            border-radius: var(--radius);
            padding: 28px;
            box-shadow: var(--shadow-md);
            border: 1px solid var(--border);
            height: 100%;
        }

        .section-title {
            font-size: 1rem;
            font-weight: 700;
            color: var(--text-primary);
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .section-title i { color: var(--primary); }

        .progress-item { margin-bottom: 18px; }
        .progress-item:last-child { margin-bottom: 0; }

        .progress-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 6px;
        }

        .progress-meta-label {
            font-size: .83rem;
            font-weight: 600;
            color: var(--text-primary);
        }

        .progress-meta-val {
            font-size: .8rem;
            font-weight: 700;
            color: var(--text-secondary);
        }

        .progress-bar-track {
            background: #f1f5f9;
            border-radius: 50px;
            height: 8px;
            overflow: hidden;
        }

        .progress-bar-fill {
            height: 100%;
            border-radius: 50px;
            transition: width 1s ease;
        }

        .fill-primary { background: linear-gradient(90deg, var(--primary), var(--primary-light)); }
        .fill-danger  { background: linear-gradient(90deg, var(--danger),  var(--danger-light)); }
        .fill-warning { background: linear-gradient(90deg, var(--warning), var(--warning-light)); }
        .fill-success { background: linear-gradient(90deg, var(--success), var(--success-light)); }

        /* ─── ACTIONS CARD ─── */
        .actions-card {
            background: var(--card-bg);
            border-radius: var(--radius);
            padding: 28px;
            box-shadow: var(--shadow-md);
            border: 1px solid var(--border);
            height: 100%;
        }

        .btn-action {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 14px 18px;
            border-radius: var(--radius-sm);
            font-weight: 600;
            font-size: .88rem;
            text-decoration: none;
            transition: all .25s;
            border: 1.5px solid transparent;
            width: 100%;
            margin-bottom: 10px;
            cursor: pointer;
        }

        .btn-action:last-child { margin-bottom: 0; }

        .btn-action-primary {
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            color: #fff;
            box-shadow: 0 4px 14px rgba(37,99,235,.3);
        }

        .btn-action-primary:hover {
            box-shadow: 0 6px 20px rgba(37,99,235,.45);
            transform: translateY(-1px);
            color: #fff;
        }

        .btn-action-danger {
            background: transparent;
            border-color: #fecaca;
            color: var(--danger);
        }

        .btn-action-danger:hover {
            background: #fef2f2;
            border-color: var(--danger);
            color: var(--danger);
        }

        .btn-icon-wrap {
            width: 34px; height: 34px;
            border-radius: 8px;
            background: rgba(255,255,255,.25);
            display: grid;
            place-items: center;
            font-size: 1rem;
            flex-shrink: 0;
        }

        .btn-action-danger .btn-icon-wrap { background: #fef2f2; }
        .btn-action-danger:hover .btn-icon-wrap { background: #fee2e2; }

        /* ─── FOOTER ─── */
        .footer {
            text-align: center;
            padding: 28px 0;
            font-size: .8rem;
            color: var(--text-secondary);
        }

        /* ─── ANIMATIONS ─── */
        @keyframes fadeUp {
            from { opacity: 0; transform: translateY(20px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        .fade-up   { animation: fadeUp .5s ease both; }
        .delay-1   { animation-delay: .05s; }
        .delay-2   { animation-delay: .12s; }
        .delay-3   { animation-delay: .19s; }
        .delay-4   { animation-delay: .26s; }
        .delay-5   { animation-delay: .33s; }
        .delay-6   { animation-delay: .40s; }

        /* ─── RESPONSIVE ─── */
        @media (max-width: 768px) {
            .page-title  { font-size: 1.5rem; }
            .stat-number { font-size: 2rem; }
        }
    </style>
</head>
<body>

<!-- ─── NAVBAR ─── -->
<nav class="navbar-resolvenow">
    <div class="container">
        <div class="d-flex align-items-center justify-content-between gap-2">

            <div class="d-flex align-items-center gap-3">
                <a href="adminDashboard.jsp" class="navbar-brand-custom">
                    <div class="brand-dot"></div>
                    ResolveNow
                </a>
                <span class="nav-admin-badge">Admin</span>
            </div>

            <div class="d-flex align-items-center gap-2">
                <span class="nav-user-pill">
                    <div class="nav-avatar"><%= adminName.substring(0,1).toUpperCase() %></div>
                    <%= adminName %>
                </span>
                <a href="logout.jsp" class="btn-logout">
                    <i class="bi bi-box-arrow-right"></i> Logout
                </a>
            </div>

        </div>
    </div>
</nav>

<!-- ─── MAIN CONTENT ─── -->
<div class="container">

    <!-- Page Header -->
    <div class="page-header fade-up delay-1">
        <div class="d-flex align-items-center justify-content-between flex-wrap gap-2">
            <div>
                <h1 class="page-title">Admin Dashboard</h1>
                <p class="page-subtitle">Overview of all complaints and system activity</p>
            </div>
            <span class="live-badge">
                <span class="live-dot"></span>
                Live Data
            </span>
        </div>
    </div>

    <!-- ─── STAT CARDS ─── -->
    <div class="row g-3 mt-1">

        <div class="col-6 col-lg-3 fade-up delay-2">
            <div class="stat-card s-total">
                <div class="stat-icon-wrap">
                    <i class="bi bi-collection-fill"></i>
                </div>
                <div class="stat-number"><%= total %></div>
                <div class="stat-label">Total Complaints</div>
                <div class="stat-trend up">
                    <i class="bi bi-arrow-up-right"></i> All time
                </div>
            </div>
        </div>

        <div class="col-6 col-lg-3 fade-up delay-3">
            <div class="stat-card s-pending">
                <div class="stat-icon-wrap">
                    <i class="bi bi-hourglass-split"></i>
                </div>
                <div class="stat-number"><%= pending %></div>
                <div class="stat-label">Pending</div>
                <div class="stat-trend down">
                    <i class="bi bi-dot"></i> Awaiting action
                </div>
            </div>
        </div>

        <div class="col-6 col-lg-3 fade-up delay-4">
            <div class="stat-card s-progress">
                <div class="stat-icon-wrap">
                    <i class="bi bi-arrow-repeat"></i>
                </div>
                <div class="stat-number"><%= progress %></div>
                <div class="stat-label">In Progress</div>
                <div class="stat-trend neutral">
                    <i class="bi bi-dot"></i> Being handled
                </div>
            </div>
        </div>

        <div class="col-6 col-lg-3 fade-up delay-5">
            <div class="stat-card s-resolved">
                <div class="stat-icon-wrap">
                    <i class="bi bi-check-circle-fill"></i>
                </div>
                <div class="stat-number"><%= resolved %></div>
                <div class="stat-label">Resolved</div>
                <div class="stat-trend up">
                    <i class="bi bi-arrow-up-right"></i> Closed
                </div>
            </div>
        </div>

    </div>
    <!-- end stat cards -->

    <!-- ─── PROGRESS + ACTIONS ROW ─── -->
    <div class="row g-3 mt-1 fade-up delay-6">

        <!-- Breakdown Progress -->
        <div class="col-12 col-md-7">
            <div class="progress-card">
                <div class="section-title">
                    <i class="bi bi-bar-chart-fill"></i>
                    Complaint Breakdown
                </div>

                <div class="progress-item">
                    <div class="progress-meta">
                        <span class="progress-meta-label">
                            <i class="bi bi-hourglass-split text-danger me-1"></i>Pending
                        </span>
                        <span class="progress-meta-val"><%= pending %> &nbsp;(<%= pctPending %>%)</span>
                    </div>
                    <div class="progress-bar-track">
                        <div class="progress-bar-fill fill-danger" style="width:<%= pctPending %>%"></div>
                    </div>
                </div>

                <div class="progress-item">
                    <div class="progress-meta">
                        <span class="progress-meta-label">
                            <i class="bi bi-arrow-repeat text-warning me-1"></i>In Progress
                        </span>
                        <span class="progress-meta-val"><%= progress %> &nbsp;(<%= pctProgress %>%)</span>
                    </div>
                    <div class="progress-bar-track">
                        <div class="progress-bar-fill fill-warning" style="width:<%= pctProgress %>%"></div>
                    </div>
                </div>

                <div class="progress-item">
                    <div class="progress-meta">
                        <span class="progress-meta-label">
                            <i class="bi bi-check-circle-fill text-success me-1"></i>Resolved
                        </span>
                        <span class="progress-meta-val"><%= resolved %> &nbsp;(<%= pctResolved %>%)</span>
                    </div>
                    <div class="progress-bar-track">
                        <div class="progress-bar-fill fill-success" style="width:<%= pctResolved %>%"></div>
                    </div>
                </div>

                <!-- Resolution Rate -->
                <div class="mt-4 p-3 rounded-3" style="background:#f0fdf4; border:1px dashed #bbf7d0;">
                    <div class="d-flex align-items-center justify-content-between">
                        <div>
                            <div style="font-size:.78rem;font-weight:700;color:var(--success);text-transform:uppercase;letter-spacing:.5px;">
                                Resolution Rate
                            </div>
                            <div style="font-size:1.6rem;font-weight:800;color:var(--success);letter-spacing:-0.5px;">
                                <%= pctResolved %>%
                            </div>
                        </div>
                        <i class="bi bi-graph-up-arrow" style="font-size:2.2rem;color:#bbf7d0;"></i>
                    </div>
                </div>

            </div>
        </div>

        <!-- Quick Actions -->
        <div class="col-12 col-md-5">
            <div class="actions-card">
                <div class="section-title">
                    <i class="bi bi-lightning-charge-fill"></i>
                    Quick Actions
                </div>

                <a href="adminManageComplaint.jsp" class="btn-action btn-action-primary">
                    <div class="btn-icon-wrap"><i class="bi bi-sliders2"></i></div>
                    <div style="flex:1;">
                        <div>Manage Complaints</div>
                        <div style="font-size:.75rem;opacity:.8;font-weight:400;margin-top:1px;">Review, filter &amp; update status</div>
                    </div>
                    <i class="bi bi-arrow-right ms-auto"></i>
                </a>

                <a href="logout.jsp" class="btn-action btn-action-danger">
                    <div class="btn-icon-wrap"><i class="bi bi-box-arrow-right"></i></div>
                    <div style="flex:1;">
                        <div>Logout</div>
                        <div style="font-size:.75rem;opacity:.7;font-weight:400;margin-top:1px;">End your admin session</div>
                    </div>
                </a>

            </div>
        </div>

    </div>
    <!-- end progress + actions row -->

</div>
<!-- end container -->

<!-- ─── FOOTER ─── -->
<footer class="footer">
    &copy; 2026 <strong style="color:var(--primary)">ResolveNow</strong> — Complaint Management System
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
