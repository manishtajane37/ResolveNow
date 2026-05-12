<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%
    // ── Session Guard ──────────────────────────────────────────────────────────
    HttpSession s = request.getSession(false);
    if (s == null || s.getAttribute("user_Id") == null) {
        response.sendRedirect("login");
        return;
    }
    if ("admin".equalsIgnoreCase((String) s.getAttribute("role"))) {
        response.sendRedirect("adminDashboard.jsp");
        return;
    }

    String userName = (String) s.getAttribute("name");

    // ── Success / Error message from AddComplaintServlet ──────────────────────
    String success = (String) request.getAttribute("success");
    String error   = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Submit Complaint — ResolveNow</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@700;800&family=DM+Sans:opsz,wght@9..40,300;9..40,400;9..40,500;9..40,600;9..40,700&display=swap" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">

    <style>
        :root {
            --blue-deep:    #0f4c81;
            --blue-mid:     #1a6bc4;
            --blue-bright:  #2c8af8;
            --blue-light:   #dbeafe;
            --blue-glow:    rgba(44,138,248,.18);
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
            --radius:       16px;
            --radius-input: 12px;
            --shadow-sm:    0 1px 4px rgba(15,76,129,.07);
            --shadow-md:    0 6px 20px rgba(15,76,129,.10);
            --shadow-card:  0 16px 48px rgba(15,76,129,.12), 0 2px 8px rgba(15,76,129,.06);
            --transition:   .22s cubic-bezier(.4,0,.2,1);
        }

        *, *::before, *::after { margin:0; padding:0; box-sizing:border-box; }

        body {
            font-family: 'DM Sans', sans-serif;
            background: var(--bg);
            color: var(--text);
            min-height: 100vh;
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
        .logo { display: flex; align-items: center; gap: 10px; text-decoration: none; }
        .logo-mark {
            width: 38px; height: 38px;
            background: linear-gradient(135deg, var(--blue-deep), var(--blue-bright));
            border-radius: 10px; display: grid; place-items: center;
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
            transition: background var(--transition), color var(--transition), transform var(--transition);
        }
        .btn-logout:hover { background: var(--rose); color: #fff; transform: translateY(-1px); }

        /* ─── PAGE LAYOUT ────────────────── */
        main {
            max-width: 1280px; margin: 0 auto;
            padding: 36px 28px 64px;
        }

        /* Breadcrumb */
        .breadcrumb-row {
            display: flex; align-items: center; gap: 8px;
            font-size: .82rem; color: var(--muted);
            margin-bottom: 24px;
        }
        .breadcrumb-row a { color: var(--blue-mid); text-decoration: none; }
        .breadcrumb-row a:hover { text-decoration: underline; }
        .breadcrumb-row i { font-size: .7rem; }

        .page-title {
            font-family: 'Syne', sans-serif;
            font-size: 2rem; font-weight: 800; letter-spacing: -.02em;
        }
        .page-subtitle { color: var(--muted); font-size: .9rem; margin-top: 4px; margin-bottom: 28px; }

        /* ─── TWO-COLUMN LAYOUT ──────────── */
        .layout {
            display: grid;
            grid-template-columns: 1fr 340px;
            gap: 24px;
            align-items: start;
        }

        /* ─── FORM CARD ──────────────────── */
        .form-card {
            background: var(--surface);
            border-radius: var(--radius);
            border: 1px solid var(--border);
            box-shadow: var(--shadow-card);
            overflow: hidden;
        }
        .form-card-header {
            padding: 24px 28px;
            border-bottom: 1px solid var(--border);
            display: flex; align-items: center; gap: 14px;
            background: linear-gradient(135deg, #f8faff 0%, #fff 100%);
        }
        .form-card-icon {
            width: 46px; height: 46px; border-radius: 13px;
            background: var(--blue-light); color: var(--blue-mid);
            display: grid; place-items: center; font-size: 1.3rem; flex-shrink: 0;
        }
        .form-card-title {
            font-family: 'Syne', sans-serif;
            font-size: 1.1rem; font-weight: 800;
        }
        .form-card-subtitle { font-size: .82rem; color: var(--muted); margin-top: 2px; }
        .form-card-body { padding: 28px; }

        /* ─── ALERTS ─────────────────────── */
        .alert {
            display: flex; align-items: flex-start; gap: 10px;
            padding: 14px 16px; border-radius: 12px;
            font-size: .875rem; margin-bottom: 22px;
        }
        .alert i { font-size: 1.1rem; flex-shrink: 0; margin-top: 1px; }
        .alert-success {
            background: var(--green-light); color: #15803d;
            border: 1px solid #86efac;
            animation: slideDown .4s ease both;
        }
        .alert-error {
            background: var(--rose-light); color: #be123c;
            border: 1px solid #fda4af;
            animation: shakeX .4s ease both;
        }

        /* ─── FORM ELEMENTS ──────────────── */
        .form-group { margin-bottom: 20px; }
        .form-label {
            display: block;
            font-size: .82rem; font-weight: 600;
            color: var(--text); margin-bottom: 7px; letter-spacing: .01em;
        }
        .form-label span { color: var(--rose); margin-left: 2px; }

        .input-wrap { position: relative; }
        .input-icon {
            position: absolute; left: 13px; top: 50%;
            transform: translateY(-50%);
            font-size: 1rem; color: var(--muted);
            pointer-events: none;
            transition: color var(--transition);
        }
        .input-icon-top { top: 16px; transform: none; }

        .form-input, .form-select, .form-textarea {
            width: 100%;
            font-family: 'DM Sans', sans-serif;
            font-size: .93rem; color: var(--text);
            background: #f6f9ff;
            border: 1.5px solid var(--border);
            border-radius: var(--radius-input);
            outline: none;
            transition: border-color var(--transition), box-shadow var(--transition), background var(--transition);
        }
        .form-input, .form-select { padding: 12px 16px 12px 40px; }
        .form-textarea { padding: 13px 16px 13px 40px; resize: vertical; min-height: 110px; }
        .form-select { appearance: none; cursor: pointer; }
        .form-input::placeholder, .form-textarea::placeholder { color: #a8b9d4; }

        .form-input:focus, .form-select:focus, .form-textarea:focus {
            border-color: var(--blue-bright);
            background: #fff;
            box-shadow: 0 0 0 4px var(--blue-glow);
        }
        .form-input:focus ~ .input-icon,
        .form-select:focus ~ .input-icon,
        .form-textarea:focus ~ .input-icon { color: var(--blue-bright); }

        /* Select arrow */
        .select-wrap { position: relative; }
        .select-arrow {
            position: absolute; right: 14px; top: 50%;
            transform: translateY(-50%);
            pointer-events: none; color: var(--muted); font-size: .85rem;
        }

        /* Two-col grid for selects */
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }

        /* Character counter */
        .char-hint {
            font-size: .75rem; color: var(--muted);
            text-align: right; margin-top: 5px;
        }

        /* ─── SUBMIT BUTTON ───────────────── */
        .btn-submit {
            width: 100%;
            padding: 14px 20px;
            font-family: 'Syne', sans-serif;
            font-size: 1rem; font-weight: 700; letter-spacing: .02em;
            color: #fff;
            background: linear-gradient(135deg, var(--blue-deep), var(--blue-bright));
            border: none; border-radius: var(--radius-input);
            cursor: pointer;
            box-shadow: 0 6px 24px rgba(44,138,248,.38);
            transition: transform var(--transition), box-shadow var(--transition), filter var(--transition);
            display: flex; align-items: center; justify-content: center; gap: 8px;
            position: relative; overflow: hidden;
        }
        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 32px rgba(44,138,248,.48);
            filter: brightness(1.06);
        }
        .btn-submit:active { transform: translateY(0); }
        .btn-submit .spinner {
            display: none; width: 18px; height: 18px;
            border: 2.5px solid rgba(255,255,255,.4);
            border-top-color: #fff; border-radius: 50%;
            animation: spin .7s linear infinite;
            position: absolute;
        }
        .btn-submit.loading .spinner { display: block; }
        .btn-submit.loading .btn-label { opacity: 0; }

        .btn-back {
            display: inline-flex; align-items: center; gap: 6px;
            padding: 10px 18px; border-radius: 10px;
            font-family: inherit; font-size: .875rem; font-weight: 600;
            color: var(--blue-mid); text-decoration: none;
            background: var(--blue-light); border: none;
            transition: background var(--transition), transform var(--transition);
            margin-bottom: 16px; width: 100%; justify-content: center;
        }
        .btn-back:hover { background: #bfdbfe; transform: translateY(-1px); }

        /* ─── SIDEBAR CARDS ──────────────── */
        .side-card {
            background: var(--surface);
            border-radius: var(--radius);
            border: 1px solid var(--border);
            box-shadow: var(--shadow-sm);
            padding: 22px;
            margin-bottom: 18px;
        }
        .side-card-title {
            font-family: 'Syne', sans-serif;
            font-size: .95rem; font-weight: 800;
            margin-bottom: 14px;
            display: flex; align-items: center; gap: 8px;
        }
        .side-card-title i { color: var(--blue-mid); }

        /* Tips list */
        .tip-list { list-style: none; }
        .tip-list li {
            display: flex; align-items: flex-start; gap: 9px;
            font-size: .84rem; color: var(--muted);
            padding: 8px 0;
            border-bottom: 1px solid #f1f5f9;
            line-height: 1.45;
        }
        .tip-list li:last-child { border-bottom: none; }
        .tip-list i { color: var(--blue-mid); margin-top: 2px; flex-shrink: 0; }

        /* Priority guide */
        .priority-guide { display: flex; flex-direction: column; gap: 10px; }
        .pguide-item { display: flex; align-items: center; gap: 10px; font-size: .84rem; }
        .pdot {
            width: 10px; height: 10px; border-radius: 50%; flex-shrink: 0;
        }
        .pdot-high   { background: var(--rose); }
        .pdot-medium { background: var(--amber); }
        .pdot-low    { background: var(--green); }
        .pguide-label { font-weight: 600; min-width: 56px; }
        .pguide-desc  { color: var(--muted); }

        /* ─── FOOTER ─────────────────────── */
        footer {
            background: var(--text); color: #94a3b8;
            text-align: center; padding: 20px;
            font-size: .8rem;
        }

        /* ─── KEYFRAMES ──────────────────── */
        @keyframes slideDown {
            from { opacity:0; transform: translateY(-12px); }
            to   { opacity:1; transform: translateY(0); }
        }
        @keyframes shakeX {
            0%,100%{ transform:translateX(0); }
            20%    { transform:translateX(-6px); }
            40%    { transform:translateX(6px); }
            60%    { transform:translateX(-4px); }
            80%    { transform:translateX(4px); }
        }
        @keyframes spin { to { transform: rotate(360deg); } }

        /* ─── RESPONSIVE ─────────────────── */
        @media (max-width: 900px) {
            .layout { grid-template-columns: 1fr; }
        }
        @media (max-width: 600px) {
            .form-row { grid-template-columns: 1fr; }
            .page-title { font-size: 1.5rem; }
            .welcome-chip { display: none; }
            main { padding: 22px 14px 48px; }
            .header-inner { padding: 0 16px; }
            .form-card-body { padding: 20px; }
        }
    </style>
</head>
<body>

<!-- ═══ HEADER ════════════════════════════════════════════ -->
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
            <a href="logout" class="btn-logout">
                <i class="bi bi-box-arrow-right"></i> Logout
            </a>
        </div>
    </div>
</header>

<!-- ═══ MAIN ══════════════════════════════════════════════ -->
<main>

    <!-- Breadcrumb -->
    <div class="breadcrumb-row">
        <a href="dashboard.jsp"><i class="bi bi-house-fill"></i> Dashboard</a>
        <i class="bi bi-chevron-right"></i>
        <span>Submit Complaint</span>
    </div>

    <h1 class="page-title">Submit a Complaint</h1>
    <p class="page-subtitle">Fill in the details below and we'll route it to the right team</p>

    <div class="layout">

        <!-- ── Left: Form ──────────────────────────────── -->
        <div class="form-card">
            <div class="form-card-header">
                <div class="form-card-icon">
                    <i class="bi bi-megaphone-fill"></i>
                </div>
                <div>
                    <div class="form-card-title">New Complaint</div>
                    <div class="form-card-subtitle">All fields marked <span style="color:var(--rose)">*</span> are required</div>
                </div>
            </div>

            <div class="form-card-body">

                <!-- Success Alert -->
                <% if (success != null && !success.isEmpty()) { %>
                <div class="alert alert-success">
                    <i class="bi bi-check-circle-fill"></i>
                    <div>
                        <strong>Complaint submitted!</strong><br>
                        <%= success %> &nbsp;
                        <a href="dashboard.jsp" style="color:inherit;font-weight:700;">Go to Dashboard →</a>
                    </div>
                </div>
                <% } %>

                <!-- Error Alert -->
                <% if (error != null && !error.isEmpty()) { %>
                <div class="alert alert-error">
                    <i class="bi bi-exclamation-circle-fill"></i>
                    <div><strong>Something went wrong.</strong><br><%= error %></div>
                </div>
                <% } %>

                <form action="addComplaint" method="post" id="complaintForm" novalidate>

                    <!-- Title -->
                    <div class="form-group">
                        <label class="form-label" for="title">
                            Complaint Title <span>*</span>
                        </label>
                        <div class="input-wrap">
                            <input
                                type="text" id="title" name="title"
                                class="form-input"
                                placeholder="e.g. Projector not working in Lab 3"
                                maxlength="100" required
                            >
                            <i class="bi bi-pencil input-icon"></i>
                        </div>
                    </div>

                    <!-- Description -->
                    <div class="form-group">
                        <label class="form-label" for="description">
                            Description <span>*</span>
                        </label>
                        <div class="input-wrap">
                            <textarea
                                id="description" name="description"
                                class="form-textarea"
                              
                                maxlength="500" required
                            ></textarea>
                            <i class="bi bi-card-text input-icon input-icon-top"></i>
                        </div>
                        <div class="char-hint"><span id="charCount">0</span> / 500</div>
                    </div>

                    <!-- Category + Priority -->
                    <div class="form-row">
                        <div class="form-group" style="margin-bottom:0;">
                            <label class="form-label" for="category">
                                Category <span>*</span>
                            </label>
                            <div class="input-wrap select-wrap">
                                <select id="category" name="category" class="form-select" required>
                                    <option value="" disabled selected>Select category</option>
                                    <option value="Technical">Technical</option>
                                    <option value="Hostel">Hostel</option>
                                    <option value="Electricity">Electricity</option>
                                    <option value="Faculty">Sport</option>
                                    <option value="Classrooms/Labs">Classrooms / Labs</option>
                                    
                                    <option value="Other">Other</option>
                                </select>
                                <i class="bi bi-tag input-icon"></i>
                                <i class="bi bi-chevron-down select-arrow"></i>
                            </div>
                        </div>

                        <div class="form-group" style="margin-bottom:0;">
                            <label class="form-label" for="priority">
                                Priority <span>*</span>
                            </label>
                            <div class="input-wrap select-wrap">
                                <select id="priority" name="priority" class="form-select" required>
                                    <option value="" disabled selected>Select priority</option>
                                    <option value="Low">Low</option>
                                    <option value="Medium">Medium</option>
                                    <option value="High">High</option>
                                </select>
                                <i class="bi bi-bar-chart input-icon"></i>
                                <i class="bi bi-chevron-down select-arrow"></i>
                            </div>
                        </div>
                    </div>

                    <!-- Spacing between rows -->
                    <div style="margin-bottom:20px;"></div>

                    <!-- Location -->
                    <div class="form-group">
                        <label class="form-label" for="location">
                            Location / Department <span>*</span>
                        </label>
                        <div class="input-wrap select-wrap">
                            <select id="location" name="location" class="form-select" required>
                                <option value="" disabled selected>Select location</option>
                                <optgroup label="Departments">
                                    <option value="MCA Department">MCA Department</option>
                                    <option value="CSE Department">CSE Department</option>
                                    <option value="Mechanical Department">Mechanical Department</option>
                                </optgroup>
                                <optgroup label="Hostel">
                                    <option value="Hostel Block A">Hostel Block A</option>
                                    <option value="Hostel Block B">Hostel Block B</option>
                                </optgroup>
                                <optgroup label="Common Areas">
                                    <option value="Library">Library</option>
                                    <option value="Canteen">Canteen</option>
                                    <option value="Sports Ground">Sports Ground</option>
                                </optgroup>
                            </select>
                            <i class="bi bi-geo-alt input-icon"></i>
                            <i class="bi bi-chevron-down select-arrow"></i>
                        </div>
                    </div>

                    <!-- Submit -->
                    <button type="submit" class="btn-submit" id="submitBtn">
                        <div class="spinner"></div>
                        <span class="btn-label">
                            <i class="bi bi-send-fill"></i>&nbsp; Submit Complaint
                        </span>
                    </button>

                </form>
            </div>
        </div>

        <!-- ── Right: Sidebar ──────────────────────────── -->
        <div>

            
            
            <!-- Tips -->
            
                
            </div>

        
   
</main>

<!-- ═══ FOOTER ════════════════════════════════════════════ -->
<footer>
    <p>© 2026 ResolveNow &nbsp;·&nbsp; Complaint Management System — MCA Department</p>
</footer>

<script>
    // ── Character counter ──────────────────────────────────
    const desc      = document.getElementById('description');
    const charCount = document.getElementById('charCount');
    desc.addEventListener('input', () => {
        charCount.textContent = desc.value.length;
        charCount.style.color = desc.value.length > 450 ? '#e11d48' : '#64748b';
    });

    // ── Loading state on submit ────────────────────────────
    document.getElementById('complaintForm').addEventListener('submit', function(e) {
        // Basic validation
        const title    = document.getElementById('title').value.trim();
        const descVal  = desc.value.trim();
        const category = document.getElementById('category').value;
        const priority = document.getElementById('priority').value;
        const location = document.getElementById('location').value;

        if (!title || !descVal || !category || !priority || !location) return;

        const btn = document.getElementById('submitBtn');
        btn.classList.add('loading');
        btn.disabled = true;

        // Safety re-enable after 8s
        setTimeout(() => {
            btn.classList.remove('loading');
            btn.disabled = false;
        }, 8000);
    });

    // ── Input focus colour retain on blur ──────────────────
    document.querySelectorAll('.form-input, .form-select, .form-textarea').forEach(el => {
        el.addEventListener('blur', () => {
            if (el.value) el.style.borderColor = 'var(--blue-mid)';
            else          el.style.borderColor = '';
        });
        el.addEventListener('focus', () => el.style.borderColor = '');
    });

    // ── Auto-scroll to success alert if present ────────────
    window.addEventListener('load', () => {
        const alert = document.querySelector('.alert-success');
        if (alert) alert.scrollIntoView({ behavior: 'smooth', block: 'center' });
    });
</script>

</body>
</html>
