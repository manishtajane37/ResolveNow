<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Login — ResolveNow</title>

  <!-- Google Fonts -->
  <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;600;700;800&family=DM+Sans:ital,opsz,wght@0,9..40,300;0,9..40,400;0,9..40,500;1,9..40,300&display=swap" rel="stylesheet"/>

  <!-- Bootstrap 5 -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>

  <!-- Bootstrap Icons -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet"/>

  <style>
    /* ── Root Palette ────────────────────────────────── */
    :root {
      --blue-deep:    #0f4c81;
      --blue-mid:     #1a6bc4;
      --blue-bright:  #2c8af8;
      --blue-glow:    rgba(44,138,248,.18);
      --green-accent: #22c55e;
      --bg-page:      #f0f4fa;
      --bg-card:      #ffffff;
      --text-dark:    #0d1b2e;
      --text-muted:   #6b7ea0;
      --border:       #d4ddf0;
      --shadow-card:  0 24px 64px rgba(15,76,129,.14), 0 4px 16px rgba(15,76,129,.08);
      --shadow-btn:   0 6px 24px rgba(44,138,248,.38);
      --radius-card:  22px;
      --radius-input: 12px;
      --transition:   .22s cubic-bezier(.4,0,.2,1);
    }

    /* ── Reset & Base ───────────────────────────────── */
    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

    html, body {
      height: 100%;
      font-family: 'DM Sans', sans-serif;
      background: var(--bg-page);
      color: var(--text-dark);
      overflow-x: hidden;
    }

    /* ── Animated Background ────────────────────────── */
    body::before {
      content: '';
      position: fixed; inset: 0;
      background:
        radial-gradient(ellipse 80% 60% at 10% 0%,   rgba(44,138,248,.13) 0%, transparent 60%),
        radial-gradient(ellipse 60% 50% at 90% 100%,  rgba(34,197,94,.10)  0%, transparent 55%),
        radial-gradient(ellipse 50% 40% at 50% 50%,   rgba(15,76,129,.06)  0%, transparent 70%);
      pointer-events: none;
      z-index: 0;
    }

    /* Subtle floating blobs */
    .blob {
      position: fixed;
      border-radius: 50%;
      filter: blur(72px);
      opacity: .55;
      pointer-events: none;
      z-index: 0;
      animation: floatBlob 12s ease-in-out infinite alternate;
    }
    .blob-1 { width: 420px; height: 420px; background: rgba(44,138,248,.16); top: -140px; left: -120px; animation-delay: 0s; }
    .blob-2 { width: 300px; height: 300px; background: rgba(34,197,94,.14);  bottom: -100px; right: -80px; animation-delay: -4s; }
    .blob-3 { width: 200px; height: 200px; background: rgba(15,76,129,.12);  top: 50%; left: 50%; transform: translate(-50%,-50%); animation-delay: -8s; }

    @keyframes floatBlob {
      0%   { transform: translate(0, 0) scale(1); }
      100% { transform: translate(30px, 20px) scale(1.08); }
    }
    .blob-1 { animation-name: floatBlob; }

    /* ── Page Layout ────────────────────────────────── */
    .page-wrap {
      position: relative;
      z-index: 1;
      min-height: 100vh;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      padding: 24px 16px;
    }

    /* ── Back-to-Home ───────────────────────────────── */
    .back-link {
      position: fixed;
      top: 22px; left: 26px;
      display: flex;
      align-items: center;
      gap: 7px;
      font-family: 'DM Sans', sans-serif;
      font-size: .875rem;
      font-weight: 500;
      color: var(--blue-mid);
      text-decoration: none;
      background: rgba(255,255,255,.7);
      backdrop-filter: blur(8px);
      border: 1px solid var(--border);
      border-radius: 50px;
      padding: 7px 16px 7px 12px;
      transition: var(--transition);
      z-index: 10;
    }
    .back-link:hover {
      background: var(--blue-mid);
      color: #fff;
      border-color: var(--blue-mid);
      box-shadow: 0 4px 16px rgba(26,107,196,.28);
      transform: translateX(-2px);
    }
    .back-link i { font-size: 1rem; }

    /* ── Brand Header ───────────────────────────────── */
    .brand-header {
      text-align: center;
      margin-bottom: 28px;
      animation: slideDown .55s cubic-bezier(.4,0,.2,1) both;
    }
    .brand-icon-wrap {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      width: 62px; height: 62px;
      border-radius: 18px;
      background: linear-gradient(135deg, var(--blue-deep), var(--blue-bright));
      box-shadow: 0 8px 28px rgba(44,138,248,.35);
      margin-bottom: 14px;
      position: relative;
      overflow: hidden;
    }
    .brand-icon-wrap::after {
      content: '';
      position: absolute; top: -30%; left: -30%;
      width: 60%; height: 60%;
      background: rgba(255,255,255,.18);
      border-radius: 50%;
    }
    .brand-icon-wrap i { font-size: 1.75rem; color: #fff; position: relative; z-index: 1; }

    .brand-name {
      font-family: 'Syne', sans-serif;
      font-size: 1.85rem;
      font-weight: 800;
      letter-spacing: -.03em;
      background: linear-gradient(135deg, var(--blue-deep) 30%, var(--blue-bright));
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      background-clip: text;
      line-height: 1.1;
    }
    .brand-tagline {
      font-size: .82rem;
      color: var(--text-muted);
      margin-top: 4px;
      letter-spacing: .02em;
    }

    /* ── Card ───────────────────────────────────────── */
    .login-card {
      background: var(--bg-card);
      border-radius: var(--radius-card);
      box-shadow: var(--shadow-card);
      border: 1px solid rgba(255,255,255,.9);
      padding: 42px 40px 36px;
      width: 100%;
      max-width: 440px;
      animation: riseUp .6s cubic-bezier(.4,0,.2,1) .1s both;
      position: relative;
      overflow: hidden;
    }
    .login-card::before {
      content: '';
      position: absolute;
      top: 0; left: 0; right: 0;
      height: 4px;
      background: linear-gradient(90deg, var(--blue-deep), var(--blue-bright), var(--green-accent));
      border-radius: var(--radius-card) var(--radius-card) 0 0;
    }

    /* ── Role Badges ────────────────────────────────── */
    .role-badges {
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      margin-bottom: 24px;
    }
    .rbadge {
      display: inline-flex;
      align-items: center;
      gap: 5px;
      font-size: .75rem;
      font-weight: 600;
      padding: 4px 12px;
      border-radius: 50px;
      letter-spacing: .04em;
      text-transform: uppercase;
    }
    .rbadge-user  { background: rgba(44,138,248,.10); color: var(--blue-mid); border: 1px solid rgba(44,138,248,.22); }
    .rbadge-admin { background: rgba(239,68,68,.09);  color: #dc2626;          border: 1px solid rgba(239,68,68,.2); }
    .rbadge-sep   { font-size: .7rem; color: var(--text-muted); font-weight: 400; }

    /* ── Section Title ──────────────────────────────── */
    .card-title {
      font-family: 'Syne', sans-serif;
      font-size: 1.35rem;
      font-weight: 700;
      color: var(--text-dark);
      margin-bottom: 4px;
      letter-spacing: -.02em;
    }
    .card-subtitle {
      font-size: .855rem;
      color: var(--text-muted);
      margin-bottom: 28px;
    }

    /* ── Alert ──────────────────────────────────────── */
    .alert-error {
      display: flex;
      align-items: center;
      gap: 9px;
      background: rgba(239,68,68,.07);
      border: 1px solid rgba(239,68,68,.2);
      border-radius: 10px;
      padding: 11px 14px;
      font-size: .855rem;
      color: #b91c1c;
      margin-bottom: 20px;
      animation: shakeX .4s ease both;
    }
    .alert-error i { font-size: 1rem; flex-shrink: 0; }

    /* ── Form Label ─────────────────────────────────── */
    .form-label-custom {
      display: block;
      font-size: .82rem;
      font-weight: 600;
      color: var(--text-dark);
      margin-bottom: 7px;
      letter-spacing: .01em;
    }

    /* ── Input Group ────────────────────────────────── */
    .input-wrap {
      position: relative;
      margin-bottom: 18px;
    }
    .input-icon {
      position: absolute;
      left: 14px; top: 50%;
      transform: translateY(-50%);
      font-size: 1.05rem;
      color: var(--text-muted);
      pointer-events: none;
      transition: color var(--transition);
    }
    .form-input {
      width: 100%;
      padding: 12px 16px 12px 42px;
      font-family: 'DM Sans', sans-serif;
      font-size: .935rem;
      color: var(--text-dark);
      background: #f6f9ff;
      border: 1.5px solid var(--border);
      border-radius: var(--radius-input);
      outline: none;
      transition: border-color var(--transition), box-shadow var(--transition), background var(--transition);
      -webkit-appearance: none;
    }
    .form-input::placeholder { color: #a8b9d4; }
    .form-input:focus {
      border-color: var(--blue-bright);
      background: #fff;
      box-shadow: 0 0 0 4px var(--blue-glow);
    }
    .form-input:focus + .input-icon,
    .input-wrap:focus-within .input-icon { color: var(--blue-bright); }

    /* Eye toggle — password */
    .eye-toggle {
      position: absolute;
      right: 14px; top: 50%;
      transform: translateY(-50%);
      background: none;
      border: none;
      cursor: pointer;
      font-size: 1.05rem;
      color: var(--text-muted);
      padding: 2px;
      transition: color var(--transition);
      line-height: 1;
    }
    .eye-toggle:hover { color: var(--blue-bright); }
    .form-input.has-eye { padding-right: 42px; }

    /* ── Forgot / Meta row ──────────────────────────── */
    .meta-row {
      display: flex;
      justify-content: flex-end;
      margin-bottom: 24px;
      margin-top: -8px;
    }
    .forgot-link {
      font-size: .8rem;
      color: var(--blue-mid);
      text-decoration: none;
      transition: color var(--transition);
    }
    .forgot-link:hover { color: var(--blue-deep); text-decoration: underline; }

    /* ── Submit Button ──────────────────────────────── */
    .btn-login {
      width: 100%;
      padding: 13px 20px;
      font-family: 'Syne', sans-serif;
      font-size: 1rem;
      font-weight: 700;
      letter-spacing: .02em;
      color: #fff;
      background: linear-gradient(135deg, var(--blue-deep) 0%, var(--blue-bright) 100%);
      border: none;
      border-radius: var(--radius-input);
      cursor: pointer;
      box-shadow: var(--shadow-btn);
      transition: transform var(--transition), box-shadow var(--transition), filter var(--transition);
      position: relative;
      overflow: hidden;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
    }
    .btn-login::after {
      content: '';
      position: absolute; inset: 0;
      background: linear-gradient(135deg, rgba(255,255,255,.12), transparent);
      opacity: 0;
      transition: opacity var(--transition);
    }
    .btn-login:hover {
      transform: translateY(-2px);
      box-shadow: 0 10px 32px rgba(44,138,248,.48);
      filter: brightness(1.07);
    }
    .btn-login:hover::after { opacity: 1; }
    .btn-login:active { transform: translateY(0); box-shadow: var(--shadow-btn); }
    .btn-login i { font-size: 1.05rem; }

    /* Loading state */
    .btn-login.loading .btn-text { opacity: 0; }
    .btn-login .spinner {
      display: none;
      position: absolute;
      width: 20px; height: 20px;
      border: 2.5px solid rgba(255,255,255,.4);
      border-top-color: #fff;
      border-radius: 50%;
      animation: spin .7s linear infinite;
    }
    .btn-login.loading .spinner { display: block; }

    /* ── Register Link ──────────────────────────────── */
    .register-row {
      text-align: center;
      margin-top: 22px;
      font-size: .87rem;
      color: var(--text-muted);
    }
    .register-row a {
      color: var(--blue-mid);
      font-weight: 600;
      text-decoration: none;
      transition: color var(--transition);
    }
    .register-row a:hover { color: var(--blue-deep); text-decoration: underline; }

    /* ── Divider ────────────────────────────────────── */
    .divider {
      display: flex;
      align-items: center;
      gap: 12px;
      margin: 22px 0;
    }
    .divider-line {
      flex: 1;
      height: 1px;
      background: var(--border);
    }
    .divider-text {
      font-size: .75rem;
      color: var(--text-muted);
      white-space: nowrap;
      letter-spacing: .04em;
      text-transform: uppercase;
    }

    /* ── Footer note ────────────────────────────────── */
    .footer-note {
      text-align: center;
      margin-top: 28px;
      font-size: .78rem;
      color: var(--text-muted);
      animation: fadeIn .7s ease .4s both;
    }
    .footer-note a { color: var(--blue-mid); text-decoration: none; }
    .footer-note a:hover { text-decoration: underline; }

    /* ── Keyframes ──────────────────────────────────── */
    @keyframes slideDown {
      from { opacity: 0; transform: translateY(-24px); }
      to   { opacity: 1; transform: translateY(0); }
    }
    @keyframes riseUp {
      from { opacity: 0; transform: translateY(30px) scale(.97); }
      to   { opacity: 1; transform: translateY(0)    scale(1);   }
    }
    @keyframes fadeIn {
      from { opacity: 0; }
      to   { opacity: 1; }
    }
    @keyframes shakeX {
      0%, 100% { transform: translateX(0); }
      20%       { transform: translateX(-6px); }
      40%       { transform: translateX(6px); }
      60%       { transform: translateX(-4px); }
      80%       { transform: translateX(4px); }
    }
    @keyframes spin {
      to { transform: rotate(360deg); }
    }

    /* ── Responsive ─────────────────────────────────── */
    @media (max-width: 480px) {
      .login-card { padding: 32px 22px 28px; }
      .back-link  { top: 14px; left: 14px; font-size: .8rem; }
    }
  </style>
</head>
<body>

  <!-- Decorative blobs -->
  <div class="blob blob-1"></div>
  <div class="blob blob-2"></div>
  <div class="blob blob-3"></div>

  <!-- Back to Home -->
  <a href="register.jsp" class="back-link">
    <i class="bi bi-arrow-left"></i> Back to Home
  </a>

  <div class="page-wrap">

    <!-- Brand Header -->
    <div class="brand-header">
      <div class="brand-icon-wrap">
        <i class="bi bi-shield-check-fill"></i>
      </div>
      <div class="brand-name">ResolveNow</div>
      <div class="brand-tagline">Complaint Management Platform</div>
    </div>

    <!-- Login Card -->
    <div class="login-card">

      <!-- Role Badges -->
      <div class="role-badges">
        <span class="rbadge rbadge-user"><i class="bi bi-person-fill"></i> User</span>
        <span class="rbadge-sep">&amp;</span>
        <span class="rbadge rbadge-admin"><i class="bi bi-shield-lock-fill"></i> Admin</span>
      </div>

      <div class="card-title">Welcome back</div>
      <div class="card-subtitle">Sign in to manage and track your complaints</div>

      <!-- ── Error Message (JSP EL) ── -->
      <% String error = (String) request.getAttribute("error");
         if (error != null && !error.isEmpty()) { %>
        <div class="alert-error">
          <i class="bi bi-exclamation-circle-fill"></i>
          <%= error %>
        </div>
      <% } %>

      <!-- ── Login Form ── -->
      <form action="login" method="post" id="loginForm" novalidate>

        <!-- Email -->
        <label class="form-label-custom" for="email">Email Address</label>
        <div class="input-wrap">
          <input
            type="email"
            id="email"
            name="email"
            class="form-input"
            placeholder="you@example.com"
            autocomplete="email"
            required
          />
          <i class="bi bi-envelope input-icon"></i>
        </div>

        <!-- Password -->
        <label class="form-label-custom" for="password">Password</label>
        <div class="input-wrap">
          <input
            type="password"
            id="password"
            name="password"
            class="form-input has-eye"
            placeholder="Enter your password"
            autocomplete="current-password"
            required
          />
          <i class="bi bi-lock input-icon"></i>
          <button type="button" class="eye-toggle" id="eyeToggle" aria-label="Toggle password visibility">
            <i class="bi bi-eye" id="eyeIcon"></i>
          </button>
        </div>

       
        <!-- Submit -->
        <button type="submit" class="btn-login" id="loginBtn">
          <span class="spinner"></span>
          <span class="btn-text">
            <i class="bi bi-box-arrow-in-right"></i>
            Sign In
          </span>
        </button>

      </form>

      <!-- Divider -->
      <div class="divider">
        <div class="divider-line"></div>
        <span class="divider-text">New here?</span>
        <div class="divider-line"></div>
      </div>

      <!-- Register Link -->
      <div class="register-row">
        Don't have an account? <a href="register.jsp">Create one free</a>
      </div>

    </div><!-- /login-card -->

    <!-- Footer note -->
    <p class="footer-note">
      Protected by enterprise-grade security &nbsp;·&nbsp;
      <a href="#">Privacy Policy</a> &nbsp;·&nbsp;
      <a href="#">Terms</a>
    </p>

  </div><!-- /page-wrap -->

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

  <script>
    /* ── Eye Toggle ────────────────────────────────── */
    const eyeToggle = document.getElementById('eyeToggle');
    const eyeIcon   = document.getElementById('eyeIcon');
    const passInput = document.getElementById('password');

    eyeToggle.addEventListener('click', () => {
      const isHidden = passInput.type === 'password';
      passInput.type = isHidden ? 'text' : 'password';
      eyeIcon.className = isHidden ? 'bi bi-eye-slash' : 'bi bi-eye';
    });

    /* ── Loading state on submit ───────────────────── */
    document.getElementById('loginForm').addEventListener('submit', function(e) {
      const email = document.getElementById('email').value.trim();
      const pass  = passInput.value.trim();
      if (!email || !pass) return; // HTML5 handles validation

      const btn = document.getElementById('loginBtn');
      btn.classList.add('loading');
      btn.disabled = true;

      // Safety: re-enable after 6s if server takes too long
      setTimeout(() => {
        btn.classList.remove('loading');
        btn.disabled = false;
      }, 6000);
    });

    /* ── Input floating border colour on blur ──────── */
    document.querySelectorAll('.form-input').forEach(input => {
      input.addEventListener('blur', () => {
        if (input.value) {
          input.style.borderColor = 'var(--blue-mid)';
        } else {
          input.style.borderColor = 'var(--border)';
        }
      });
      input.addEventListener('focus', () => {
        input.style.borderColor = '';
      });
    });
  </script>

</body>
</html>
