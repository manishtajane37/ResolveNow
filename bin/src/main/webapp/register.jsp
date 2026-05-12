<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register — ResolveNow</title>

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        * { box-sizing: border-box; }

        body {
            font-family: 'Inter', sans-serif;
            min-height: 100vh;
            background: linear-gradient(135deg, #f0f4ff 0%, #fafbff 50%, #f0faf4 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem 1rem;
            position: relative;
            overflow-x: hidden;
        }

        body::before, body::after {
            content: '';
            position: fixed;
            border-radius: 50%;
            pointer-events: none;
            z-index: 0;
        }
        body::before {
            width: 380px; height: 380px;
            background: rgba(37, 99, 235, 0.09);
            top: -90px; right: -80px;
        }
        body::after {
            width: 260px; height: 260px;
            background: rgba(22, 163, 74, 0.09);
            bottom: -60px; left: -60px;
        }

        /* ── Card ── */
        .register-card {
            background: #ffffff;
            border-radius: 20px;
            border: 0.5px solid #e2e8f0;
            padding: 2.4rem 2.25rem;
            width: 100%;
            max-width: 440px;
            box-shadow: 0 8px 40px rgba(37,99,235,0.10), 0 2px 8px rgba(0,0,0,0.06);
            position: relative;
            z-index: 2;
            animation: slideUp 0.45s cubic-bezier(.22,.68,0,1.2) both;
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(28px) scale(0.97); }
            to   { opacity: 1; transform: translateY(0) scale(1); }
        }

        /* ── Brand ── */
        .brand-wrap {
            display: flex; align-items: center;
            justify-content: center; gap: 10px;
            margin-bottom: 1.5rem;
        }
        .brand-logo {
            width: 40px; height: 40px; border-radius: 10px;
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            display: flex; align-items: center; justify-content: center;
        }
        .brand-logo svg { width: 22px; height: 22px; stroke: #fff; fill: none; stroke-width: 2.2; }
        .brand-name { font-size: 1.35rem; font-weight: 700; color: #1e293b; letter-spacing: -0.02em; }
        .brand-name span { color: #2563eb; }

        .page-title { font-size: 1.12rem; font-weight: 600; color: #1e293b; text-align: center; }
        .page-sub   { font-size: 0.81rem; color: #64748b; text-align: center; margin-top: 0.3rem; margin-bottom: 1.5rem; }

        /* ── Step Indicator ── */
        .steps {
            display: flex; align-items: center;
            justify-content: center; gap: 0;
            margin-bottom: 1.5rem;
        }
        .step-dot {
            width: 28px; height: 28px; border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            font-size: 0.72rem; font-weight: 700;
            border: 2px solid #2563eb;
            transition: background 0.3s, border-color 0.3s, color 0.3s;
        }
        .step-dot.active   { background: #2563eb; color: #fff; }
        .step-dot.inactive { background: #fff; color: #94a3b8; border-color: #e2e8f0; }
        .step-line {
            flex: 1; max-width: 44px; height: 2px; background: #e2e8f0;
            transition: background 0.3s;
        }

        .rn-divider { border: none; border-top: 0.5px solid #e2e8f0; margin: 0 0 1.4rem; }

        /* ── Labels & Inputs ── */
        .rn-label { font-size: 0.8rem; font-weight: 500; color: #374151; margin-bottom: 6px; display: block; }

        .input-wrap { position: relative; margin-bottom: 1rem; }

        .input-icon {
            position: absolute; left: 13px; top: 50%; transform: translateY(-50%);
            color: #94a3b8; display: flex; align-items: center; pointer-events: none;
        }
        .input-icon svg {
            width: 15px; height: 15px; stroke: currentColor; fill: none;
            stroke-width: 2; stroke-linecap: round; stroke-linejoin: round;
        }

        .rn-input {
            width: 100%;
            padding: 0.65rem 2.8rem 0.65rem 2.5rem;
            border: 1.5px solid #e2e8f0; border-radius: 10px;
            font-size: 0.87rem; color: #1e293b; background: #f8fafc;
            outline: none; font-family: 'Inter', sans-serif;
            transition: border-color .18s, box-shadow .18s, background .18s;
        }
        .rn-input::placeholder { color: #94a3b8; }
        .rn-input:focus {
            border-color: #2563eb; background: #fff;
            box-shadow: 0 0 0 3px rgba(37,99,235,0.11);
        }
        .rn-input:hover:not(:focus) { border-color: #cbd5e1; }

        /* ── Eye Toggle ── */
        .eye-btn {
            position: absolute; right: 12px; top: 50%; transform: translateY(-50%);
            background: none; border: none; cursor: pointer; color: #94a3b8;
            display: flex; align-items: center; padding: 3px; transition: color .15s;
        }
        .eye-btn:hover { color: #2563eb; }
        .eye-btn svg {
            width: 15px; height: 15px; stroke: currentColor; fill: none;
            stroke-width: 2; stroke-linecap: round; stroke-linejoin: round;
        }

        /* ── Password Strength ── */
        .strength-bar { display: flex; gap: 4px; margin-top: 6px; }
        .sb { flex: 1; height: 4px; border-radius: 4px; background: #e2e8f0; transition: background .3s; }
        .strength-label { font-size: 0.72rem; margin-top: 4px; color: #94a3b8; transition: color .3s; }
        .match-hint { font-size: 0.73rem; margin-top: 4px; min-height: 1rem; }

        /* ── Buttons ── */
        .btn-register {
            width: 100%; padding: 0.72rem;
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            color: #fff; border: none; border-radius: 10px;
            font-size: 0.9rem; font-weight: 600; cursor: pointer;
            font-family: 'Inter', sans-serif; letter-spacing: 0.01em;
            transition: transform .14s, box-shadow .14s, filter .14s;
            box-shadow: 0 4px 14px rgba(37,99,235,0.32);
            margin-top: 0.4rem;
        }
        .btn-register:hover {
            filter: brightness(1.07); transform: translateY(-1px);
            box-shadow: 0 6px 20px rgba(37,99,235,0.40);
        }
        .btn-register:active { transform: scale(0.98); }

        .or-sep { display: flex; align-items: center; gap: 10px; margin: 1.1rem 0; }
        .or-line { flex: 1; height: 0.5px; background: #e2e8f0; }
        .or-text  { font-size: 0.75rem; color: #94a3b8; }

        .btn-home {
            width: 100%; padding: 0.65rem;
            background: #f8fafc; color: #374151;
            border: 1.5px solid #e2e8f0; border-radius: 10px;
            font-size: 0.84rem; font-weight: 500; font-family: 'Inter', sans-serif;
            cursor: pointer; display: flex; align-items: center;
            justify-content: center; gap: 8px;
            transition: background .15s, border-color .15s;
            text-decoration: none;
        }
        .btn-home:hover { background: #f1f5f9; border-color: #cbd5e1; color: #1e293b; }
        .btn-home svg {
            width: 14px; height: 14px; stroke: currentColor; fill: none;
            stroke-width: 2; stroke-linecap: round; stroke-linejoin: round;
        }

        /* ── Footer ── */
        .rn-footer { text-align: center; margin-top: 1.3rem; font-size: 0.8rem; color: #64748b; }
        .rn-footer a { color: #2563eb; font-weight: 600; text-decoration: none; }
        .rn-footer a:hover { text-decoration: underline; }

        .ssl-badge {
            text-align: center; font-size: 0.72rem; color: #94a3b8;
            margin-top: 1rem; display: flex; align-items: center;
            justify-content: center; gap: 5px;
        }
        .ssl-dot { width: 6px; height: 6px; background: #16a34a; border-radius: 50%; animation: pulse 2s infinite; }
        @keyframes pulse { 0%,100%{opacity:1} 50%{opacity:0.4} }

        /* ── Error ── */
        .rn-error {
            background: #fef2f2; border: 1px solid #fecaca; color: #b91c1c;
            border-radius: 8px; padding: 0.6rem 0.9rem;
            font-size: 0.8rem; margin-bottom: 1rem; display: none;
        }

        /* ── Success ── */
        .rn-success {
            background: #f0fdf4; border: 1px solid #bbf7d0; color: #15803d;
            border-radius: 8px; padding: 0.6rem 0.9rem;
            font-size: 0.8rem; margin-bottom: 1rem; display: none;
        }
    </style>
</head>
<body>

<div class="register-card">

    <!-- Brand -->
    <div class="brand-wrap">
        <div class="brand-logo">
            <svg viewBox="0 0 24 24" stroke-linecap="round" stroke-linejoin="round">
                <circle cx="12" cy="12" r="9"/>
                <path d="M9 12l2 2 4-4"/>
            </svg>
        </div>
        <div class="brand-name">Resolve<span>Now</span></div>
    </div>

    <div class="page-title">Create your account</div>
   

    <!-- Step Indicator -->
    <div class="steps">
        <div class="step-dot active" id="step1">1</div>
        <div class="step-line" id="line1"></div>
        <div class="step-dot inactive" id="step2">2</div>
        <div class="step-line" id="line2"></div>
        <div class="step-dot inactive" id="step3">&#10003;</div>
    </div>

    <hr class="rn-divider">

    <!-- JSP error / success messages -->
    <%
        String error   = (String) request.getAttribute("error");
        String success = (String) request.getAttribute("success");
        if (error != null) {
    %>
    <div class="rn-error" style="display:block;"><%= error %></div>
    <% } %>
    <% if (success != null) { %>
    <div class="rn-success" style="display:block;"><%= success %></div>
    <% } %>

    <!-- Registration Form -->
    <form action="register" method="post" onsubmit="return validateForm()">

        <!-- Full Name -->
        <label class="rn-label" for="name">Full Name</label>
        <div class="input-wrap">
            <span class="input-icon">
                <svg viewBox="0 0 24 24"><circle cx="12" cy="8" r="4"/><path d="M4 20c0-4 3.6-7 8-7s8 3 8 7"/></svg>
            </span>
            <input class="rn-input" type="text" id="name" name="name"
                   placeholder="Enter your name" required autocomplete="name"
                   oninput="checkSteps()">
        </div>

        <!-- Email -->
        <label class="rn-label" for="email">Email Address</label>
        <div class="input-wrap">
            <span class="input-icon">
                <svg viewBox="0 0 24 24"><rect x="2" y="4" width="20" height="16" rx="2"/><path d="M2 7l10 7 10-7"/></svg>
            </span>
            <input class="rn-input" type="email" id="email" name="email"
                   placeholder="you@example.com" required autocomplete="email"
                   oninput="checkSteps()">
        </div>

        <!-- Password -->
        <label class="rn-label" for="password">Password</label>
        <div class="input-wrap">
            <span class="input-icon">
                <svg viewBox="0 0 24 24"><rect x="3" y="11" width="18" height="11" rx="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/></svg>
            </span>
            <input class="rn-input" type="password" id="password" name="password"
                   placeholder="Create a strong password" required
                   oninput="checkStrength(); checkMatch();">
            <button type="button" class="eye-btn" onclick="togglePwd('password','eyeIcon1')" title="Toggle">
                <svg id="eyeIcon1" viewBox="0 0 24 24">
                    <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
                    <circle cx="12" cy="12" r="3"/>
                </svg>
            </button>
        </div>
        <div class="strength-bar">
            <div class="sb" id="sb0"></div>
            <div class="sb" id="sb1"></div>
            <div class="sb" id="sb2"></div>
            <div class="sb" id="sb3"></div>
        </div>
        <div class="strength-label" id="strengthLabel"></div>

        <!-- Confirm Password -->
        <label class="rn-label" for="confirmPassword" style="margin-top: 0.9rem;">Confirm Password</label>
        <div class="input-wrap">
            <span class="input-icon">
                <svg viewBox="0 0 24 24"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>
            </span>
            <input class="rn-input" type="password" id="confirmPassword" name="confirmPassword"
                   placeholder="Re-enter your password" required
                   oninput="checkMatch()">
            <button type="button" class="eye-btn" onclick="togglePwd('confirmPassword','eyeIcon2')" title="Toggle">
                <svg id="eyeIcon2" viewBox="0 0 24 24">
                    <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
                    <circle cx="12" cy="12" r="3"/>
                </svg>
            </button>
        </div>
        <div class="match-hint" id="matchHint"></div>

        <button type="submit" class="btn-register">Create Account</button>

    </form>

    <div class="or-sep">
        <div class="or-line"></div>
        <span class="or-text">or</span>
        <div class="or-line"></div>
    </div>

    
    <div class="rn-footer">
        Already have an account? <a href="login.jsp">Sign in</a>
    </div>



</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script>
    const strengthColors = ['#e2e8f0','#ef4444','#f59e0b','#2563eb','#16a34a'];
    const strengthLabels = ['', 'Weak — try adding numbers or symbols',
                               'Fair — add uppercase or special chars',
                               'Good — almost there!',
                               'Strong password ✓'];

    function checkStrength() {
        const v = document.getElementById('password').value;
        let score = 0;
        if (v.length >= 8)            score++;
        if (/[A-Z]/.test(v))          score++;
        if (/[0-9]/.test(v))          score++;
        if (/[^A-Za-z0-9]/.test(v))   score++;

        for (let i = 0; i < 4; i++) {
            document.getElementById('sb' + i).style.background =
                i < score ? strengthColors[score] : '#e2e8f0';
        }
        const lbl = document.getElementById('strengthLabel');
        lbl.textContent = v.length ? strengthLabels[score] : '';
        lbl.style.color  = strengthColors[score] || '#94a3b8';

        checkSteps();
    }

    function checkMatch() {
        const p = document.getElementById('password').value;
        const c = document.getElementById('confirmPassword').value;
        const h = document.getElementById('matchHint');
        const s3 = document.getElementById('step3');
        const l2 = document.getElementById('line2');

        if (!c) { h.textContent = ''; return; }

        if (p === c) {
            h.textContent = '✓ Passwords match';
            h.style.color  = '#16a34a';
            s3.style.cssText = 'background:#16a34a;border-color:#16a34a;color:#fff;';
            l2.style.background = '#16a34a';
        } else {
            h.textContent = '✗ Passwords do not match';
            h.style.color  = '#ef4444';
            s3.style.cssText = 'background:#fff;border-color:#e2e8f0;color:#94a3b8;';
            l2.style.background = '#e2e8f0';
        }
    }

    function checkSteps() {
        const name  = document.getElementById('name').value.trim();
        const email = document.getElementById('email').value.trim();
        const s1 = document.getElementById('step1');
        const s2 = document.getElementById('step2');
        const l1 = document.getElementById('line1');

        if (name && email) {
            s1.innerHTML    = '&#10003;';
            s1.style.cssText = 'background:#16a34a;border-color:#16a34a;color:#fff;';
            l1.style.background = '#2563eb';
            s2.style.cssText = 'background:#2563eb;border-color:#2563eb;color:#fff;';
        } else {
            s1.innerHTML    = '1';
            s1.style.cssText = 'background:#2563eb;border-color:#2563eb;color:#fff;';
            l1.style.background = '#e2e8f0';
            s2.style.cssText = 'background:#fff;border-color:#e2e8f0;color:#94a3b8;';
        }
    }

    function togglePwd(inputId, iconId) {
        const inp  = document.getElementById(inputId);
        const icon = document.getElementById(iconId);
        if (inp.type === 'password') {
            inp.type = 'text';
            icon.innerHTML = `<path d="M17.94 17.94A10.07 10.07 0 0 1 12 20
                c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94
                M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8
                a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24"/>
                <line x1="1" y1="1" x2="23" y2="23" stroke-linecap="round"/>`;
        } else {
            inp.type = 'password';
            icon.innerHTML = `<path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
                              <circle cx="12" cy="12" r="3"/>`;
        }
    }

    function validateForm() {
        const p = document.getElementById('password').value;
        const c = document.getElementById('confirmPassword').value;
        if (p !== c) {
            document.getElementById('matchHint').textContent = '✗ Passwords do not match';
            document.getElementById('matchHint').style.color = '#ef4444';
            return false;
        }
        if (p.length < 8) {
            alert('Password must be at least 8 characters.');
            return false;
        }
        return true;
    }
</script>

</body>
</html>