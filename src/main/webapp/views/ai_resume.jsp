<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page isELIgnored="false" %>

<%@ include file="header.jsp" %>

<style>
  .template-card {
    cursor: pointer;
    border: 3px solid transparent;
    border-radius: 12px;
    transition: all .25s;
    overflow: hidden;
  }
  .template-card:hover { border-color: #0d6efd; transform: translateY(-4px); box-shadow: 0 8px 24px rgba(13,110,253,.2); }
  .template-card.selected { border-color: #0d6efd; box-shadow: 0 0 0 4px rgba(13,110,253,.15); }
  .template-card .badge-selected {
    display: none; position: absolute; top: 10px; right: 10px;
    background: #0d6efd; color: #fff; padding: 3px 10px; border-radius: 20px; font-size: 12px;
  }
  .template-card.selected .badge-selected { display: block; }

  /* ── MODERN template preview ── */
  .prev-modern .prev-header { background: linear-gradient(135deg,#0d6efd,#0a58ca); color:#fff; padding:14px; }
  .prev-modern .prev-header h5 { margin:0; font-size:15px; }
  .prev-modern .prev-header small { opacity:.8; font-size:11px; }
  .prev-modern .prev-body { padding:12px; }
  .prev-modern .prev-section { font-size:10px; text-transform:uppercase; letter-spacing:1px; color:#0d6efd; border-bottom:2px solid #e9ecef; margin:8px 0 4px; }
  .prev-modern .prev-line { height:6px; background:#e9ecef; border-radius:3px; margin:3px 0; }
  .prev-modern .prev-tag { display:inline-block; background:#e7f1ff; color:#0d6efd; padding:2px 8px; border-radius:10px; font-size:9px; margin:2px; }

  /* ── CLASSIC template preview ── */
  .prev-classic { padding:14px; font-family:Georgia,serif; }
  .prev-classic .prev-header { border-bottom:3px double #333; padding-bottom:8px; margin-bottom:8px; }
  .prev-classic .prev-header h5 { margin:0; font-size:15px; }
  .prev-classic .prev-header small { font-size:10px; color:#555; }
  .prev-classic .prev-section { font-size:10px; text-transform:uppercase; letter-spacing:2px; border-bottom:1px solid #999; margin:8px 0 4px; }
  .prev-classic .prev-line { height:5px; background:#ddd; border-radius:2px; margin:3px 0; }
  .prev-classic .prev-tag { display:inline-block; border:1px solid #999; padding:1px 7px; font-size:9px; margin:2px; }

  /* ── CREATIVE template preview ── */
  .prev-creative { display:flex; min-height:160px; }
  .prev-creative .prev-sidebar { background:#1a1a2e; color:#eee; width:90px; min-width:90px; padding:12px 8px; }
  .prev-creative .prev-sidebar h5 { font-size:11px; color:#e94560; margin:0 0 3px; }
  .prev-creative .prev-sidebar small { font-size:9px; color:#aaa; }
  .prev-creative .prev-sidebar .prev-section { font-size:8px; text-transform:uppercase; letter-spacing:1px; color:#e94560; margin:8px 0 3px; }
  .prev-creative .prev-sidebar .prev-tag { display:block; background:#16213e; padding:2px 5px; font-size:8px; color:#eee; margin:2px 0; border-radius:2px; }
  .prev-creative .prev-main { padding:12px; flex:1; }
  .prev-creative .prev-main .prev-section { font-size:9px; text-transform:uppercase; letter-spacing:1px; color:#1a1a2e; border-left:3px solid #e94560; padding-left:6px; margin:8px 0 4px; }
  .prev-creative .prev-main .prev-line { height:5px; background:#eee; border-radius:2px; margin:3px 0; }

  /* ── Resume output ── */
  #resumeOutput { display:none; }
  .resume-modern .r-header { background:linear-gradient(135deg,#0d6efd,#0a58ca); color:#fff; padding:28px 32px; border-radius:8px 8px 0 0; }
  .resume-modern .r-header h2 { margin:0; font-size:30px; }
  .resume-modern .r-header .r-subtitle { opacity:.85; font-size:15px; margin:4px 0 0; }
  .resume-modern .r-header .r-contact { margin-top:10px; font-size:13px; opacity:.9; }
  .resume-modern .r-body { padding:24px 32px; }
  .resume-modern .r-section { font-size:12px; text-transform:uppercase; letter-spacing:1.5px; color:#0d6efd; border-bottom:2px solid #e9ecef; padding-bottom:6px; margin:22px 0 10px; }
  .resume-modern .skill-tag { display:inline-block; background:#e7f1ff; color:#0d6efd; padding:4px 14px; border-radius:20px; margin:3px; font-size:13px; }

  .resume-classic { padding:32px; font-family:Georgia,serif; }
  .resume-classic .r-header { border-bottom:3px double #333; padding-bottom:14px; margin-bottom:16px; }
  .resume-classic .r-header h2 { margin:0; font-size:26px; }
  .resume-classic .r-header .r-contact { font-size:13px; color:#555; margin-top:5px; }
  .resume-classic .r-section { font-size:12px; text-transform:uppercase; letter-spacing:2px; border-bottom:1px solid #999; padding-bottom:4px; margin:18px 0 8px; }
  .resume-classic .skill-tag { display:inline-block; border:1px solid #999; padding:3px 10px; font-size:13px; margin:3px; }

  .resume-creative { display:flex; min-height:600px; }
  .resume-creative .r-sidebar { background:#1a1a2e; color:#eee; width:240px; min-width:240px; padding:28px 20px; }
  .resume-creative .r-sidebar h2 { font-size:20px; color:#e94560; margin:0 0 4px; }
  .resume-creative .r-sidebar .r-subtitle { font-size:13px; color:#aaa; margin-bottom:18px; }
  .resume-creative .r-sidebar .r-section { font-size:11px; text-transform:uppercase; letter-spacing:2px; color:#e94560; margin:18px 0 8px; }
  .resume-creative .r-sidebar .r-contact { font-size:12px; color:#ccc; margin:4px 0; }
  .resume-creative .r-sidebar .skill-tag { display:block; background:#16213e; padding:5px 10px; margin:4px 0; border-radius:4px; font-size:12px; color:#eee; }
  .resume-creative .r-main { padding:28px; flex:1; }
  .resume-creative .r-main .r-section { font-size:12px; text-transform:uppercase; letter-spacing:2px; color:#1a1a2e; border-left:4px solid #e94560; padding-left:10px; margin:22px 0 10px; }

  .ai-badge { background:linear-gradient(135deg,#6f42c1,#0d6efd); color:#fff; padding:3px 12px; border-radius:20px; font-size:12px; }
  .step-indicator { display:flex; gap:0; margin-bottom:30px; }
  .step { flex:1; text-align:center; padding:10px; font-size:13px; color:#6c757d; border-bottom:3px solid #dee2e6; }
  .step.active { color:#0d6efd; border-color:#0d6efd; font-weight:600; }
  .step.done { color:#198754; border-color:#198754; }
</style>

<div class="container-xxl py-5 bg-dark page-header mb-5">
  <div class="container my-5 pt-5 pb-4">
    <h1 class="display-3 text-white mb-3 animated slideInDown">
      AI Resume Generator <span class="ai-badge ms-2">AI Powered</span>
    </h1>
    <nav aria-label="breadcrumb">
      <ol class="breadcrumb text-uppercase">
        <li class="breadcrumb-item"><a href="index">Home</a></li>
        <li class="breadcrumb-item text-white active">AI Resume</li>
      </ol>
    </nav>
  </div>
</div>

<div class="container mb-5">

  <c:choose>
    <%-- ══════════════════════════════════════════════════════════
         STEP 2 — Generated Resume Output
         ══════════════════════════════════════════════════════════ --%>
    <c:when test="${not empty fullName}">

      <div class="step-indicator">
        <div class="step done">1. Choose Template</div>
        <div class="step done">2. Fill Details</div>
        <div class="step active">3. Your Resume</div>
      </div>

      <div class="d-flex justify-content-between align-items-center mb-3">
        <h4 class="mb-0">Your AI-Enhanced Resume</h4>
        <div class="d-flex gap-2">
          <a href="ai_resume" class="btn btn-outline-secondary btn-sm">&#8592; Start Over</a>
          <button onclick="window.print()" class="btn btn-success btn-sm">&#128438; Print / Save PDF</button>
          <form action="downloadResume" method="get" class="d-inline">
            <input type="hidden" name="fullName" value="${fullName}">
            <input type="hidden" name="email" value="${email}">
            <input type="hidden" name="contact" value="${contact}">
            <input type="hidden" name="location" value="${location}">
            <input type="hidden" name="jobTitle" value="${jobTitle}">
            <input type="hidden" name="summary" value="${summary}">
            <input type="hidden" name="skills" value="${skills}">
            <input type="hidden" name="experience" value="${experience}">
            <input type="hidden" name="education" value="${education}">
            <input type="hidden" name="projects" value="${projects}">
            <input type="hidden" name="certifications" value="${certifications}">
            <input type="hidden" name="template" value="${template}">
            <button type="submit" class="btn btn-primary btn-sm">&#11015; Download HTML</button>
          </form>
        </div>
      </div>

      <%-- ── MODERN ── --%>
      <c:if test="${template == 'modern' or empty template}">
        <div class="card shadow resume-modern" id="resumeOutput" style="display:block;">
          <div class="r-header">
            <h2>${fullName}</h2>
            <div class="r-subtitle">${jobTitle}</div>
            <div class="r-contact">${email} &nbsp;|&nbsp; ${contact} &nbsp;|&nbsp; ${location}</div>
          </div>
          <div class="r-body">
            <div class="r-section">Professional Summary</div>
            <p>${summary}</p>
            <div class="r-section">Skills</div>
            <div>
              <c:forTokens items="${skills}" delims="," var="skill">
                <span class="skill-tag">${skill}</span>
              </c:forTokens>
            </div>
            <div class="r-section">Experience</div>
            <p style="white-space:pre-line">${experience}</p>
            <div class="r-section">Education</div>
            <p style="white-space:pre-line">${education}</p>
            <c:if test="${not empty projects}">
              <div class="r-section">Projects</div>
              <p style="white-space:pre-line">${projects}</p>
            </c:if>
            <c:if test="${not empty certifications}">
              <div class="r-section">Certifications</div>
              <p>${certifications}</p>
            </c:if>
          </div>
        </div>
      </c:if>

      <%-- ── CLASSIC ── --%>
      <c:if test="${template == 'classic'}">
        <div class="card shadow resume-classic" id="resumeOutput" style="display:block;">
          <div class="r-header">
            <h2>${fullName}</h2>
            <div class="r-contact">${jobTitle} &nbsp;|&nbsp; ${email} &nbsp;|&nbsp; ${contact} &nbsp;|&nbsp; ${location}</div>
          </div>
          <div class="r-section">Objective</div>
          <p>${summary}</p>
          <div class="r-section">Skills</div>
          <div>
            <c:forTokens items="${skills}" delims="," var="skill">
              <span class="skill-tag">${skill}</span>
            </c:forTokens>
          </div>
          <div class="r-section">Experience</div>
          <p style="white-space:pre-line">${experience}</p>
          <div class="r-section">Education</div>
          <p style="white-space:pre-line">${education}</p>
          <c:if test="${not empty projects}">
            <div class="r-section">Projects</div>
            <p style="white-space:pre-line">${projects}</p>
          </c:if>
          <c:if test="${not empty certifications}">
            <div class="r-section">Certifications</div>
            <p>${certifications}</p>
          </c:if>
        </div>
      </c:if>

      <%-- ── CREATIVE ── --%>
      <c:if test="${template == 'creative'}">
        <div class="card shadow resume-creative" id="resumeOutput" style="display:block;">
          <div class="r-sidebar">
            <h2>${fullName}</h2>
            <div class="r-subtitle">${jobTitle}</div>
            <div class="r-section">Contact</div>
            <div class="r-contact">&#9993; ${email}</div>
            <div class="r-contact">&#9742; ${contact}</div>
            <div class="r-contact">&#9679; ${location}</div>
            <div class="r-section">Skills</div>
            <c:forTokens items="${skills}" delims="," var="skill">
              <span class="skill-tag">${skill}</span>
            </c:forTokens>
            <c:if test="${not empty certifications}">
              <div class="r-section">Certifications</div>
              <p style="font-size:12px;color:#ccc;">${certifications}</p>
            </c:if>
          </div>
          <div class="r-main">
            <div class="r-section">Profile</div>
            <p>${summary}</p>
            <div class="r-section">Experience</div>
            <p style="white-space:pre-line">${experience}</p>
            <div class="r-section">Education</div>
            <p style="white-space:pre-line">${education}</p>
            <c:if test="${not empty projects}">
              <div class="r-section">Projects</div>
              <p style="white-space:pre-line">${projects}</p>
            </c:if>
          </div>
        </div>
      </c:if>

    </c:when>

    <%-- ══════════════════════════════════════════════════════════
         STEP 1 — Template Selection + Form
         ══════════════════════════════════════════════════════════ --%>
    <c:otherwise>

      <div class="step-indicator">
        <div class="step active">1. Choose Template</div>
        <div class="step">2. Fill Details</div>
        <div class="step">3. Your Resume</div>
      </div>

      <%-- Template Picker --%>
      <h5 class="mb-3">Choose a Resume Template</h5>
      <div class="row g-4 mb-5" id="templatePicker">

        <%-- Modern --%>
        <div class="col-md-4">
          <div class="template-card selected position-relative" data-template="modern" onclick="selectTemplate(this)">
            <span class="badge-selected">&#10003; Selected</span>
            <div class="prev-modern">
              <div class="prev-header">
                <h5>Your Name</h5>
                <small>Job Title &nbsp;|&nbsp; email@example.com</small>
              </div>
              <div class="prev-body">
                <div class="prev-section">Skills</div>
                <span class="prev-tag">Java</span><span class="prev-tag">Spring</span><span class="prev-tag">SQL</span>
                <div class="prev-section">Experience</div>
                <div class="prev-line" style="width:90%"></div>
                <div class="prev-line" style="width:70%"></div>
                <div class="prev-section">Education</div>
                <div class="prev-line" style="width:80%"></div>
              </div>
            </div>
            <div class="text-center py-2 fw-semibold" style="background:#f8f9fa;">Modern</div>
          </div>
        </div>

        <%-- Classic --%>
        <div class="col-md-4">
          <div class="template-card position-relative" data-template="classic" onclick="selectTemplate(this)">
            <span class="badge-selected">&#10003; Selected</span>
            <div class="prev-classic">
              <div class="prev-header">
                <h5>Your Name</h5>
                <small>Job Title &nbsp;|&nbsp; email@example.com</small>
              </div>
              <div class="prev-section">Skills</div>
              <span class="prev-tag">Java</span><span class="prev-tag">Spring</span>
              <div class="prev-section">Experience</div>
              <div class="prev-line" style="width:90%"></div>
              <div class="prev-line" style="width:65%"></div>
              <div class="prev-section">Education</div>
              <div class="prev-line" style="width:75%"></div>
            </div>
            <div class="text-center py-2 fw-semibold" style="background:#f8f9fa;">Classic</div>
          </div>
        </div>

        <%-- Creative --%>
        <div class="col-md-4">
          <div class="template-card position-relative" data-template="creative" onclick="selectTemplate(this)">
            <span class="badge-selected">&#10003; Selected</span>
            <div class="prev-creative">
              <div class="prev-sidebar">
                <h5>Your Name</h5>
                <small>Job Title</small>
                <div class="prev-section">Skills</div>
                <span class="prev-tag">Java</span>
                <span class="prev-tag">Spring</span>
              </div>
              <div class="prev-main">
                <div class="prev-section">Profile</div>
                <div class="prev-line" style="width:90%"></div>
                <div class="prev-line" style="width:70%"></div>
                <div class="prev-section">Experience</div>
                <div class="prev-line" style="width:85%"></div>
                <div class="prev-line" style="width:60%"></div>
              </div>
            </div>
            <div class="text-center py-2 fw-semibold" style="background:#f8f9fa;">Creative</div>
          </div>
        </div>

      </div>

      <%-- Resume Form --%>
      <div class="card shadow-sm p-4">
        <h5 class="mb-4">Fill in Your Details
          <span class="ai-badge ms-2" style="font-size:11px;">AI will enhance your summary &amp; experience</span>
        </h5>
        <form action="generateResume" method="post" id="resumeForm">
          <input type="hidden" name="template" id="templateInput" value="modern">

          <div class="row g-3">
            <div class="col-md-6">
              <label class="form-label">Full Name <span class="text-danger">*</span></label>
              <input type="text" name="fullName" class="form-control" placeholder="e.g. Priya Sharma" required>
            </div>
            <div class="col-md-6">
              <label class="form-label">Job Title / Role <span class="text-danger">*</span></label>
              <input type="text" name="jobTitle" class="form-control" placeholder="e.g. Software Engineer" required>
            </div>
            <div class="col-md-4">
              <label class="form-label">Email <span class="text-danger">*</span></label>
              <input type="email" name="email" class="form-control" placeholder="you@example.com" required>
            </div>
            <div class="col-md-4">
              <label class="form-label">Contact <span class="text-danger">*</span></label>
              <input type="text" name="contact" class="form-control" placeholder="+91 9876543210" required>
            </div>
            <div class="col-md-4">
              <label class="form-label">Location <span class="text-danger">*</span></label>
              <input type="text" name="location" class="form-control" placeholder="City, Country" required>
            </div>
            <div class="col-12">
              <label class="form-label">Professional Summary <span class="text-danger">*</span>
                <small class="text-muted ms-1">— AI will improve this</small>
              </label>
              <textarea name="summary" class="form-control" rows="3"
                placeholder="Brief overview of your background and career goals..." required></textarea>
            </div>
            <div class="col-12">
              <label class="form-label">Skills <span class="text-danger">*</span>
                <small class="text-muted ms-1">— comma separated</small>
              </label>
              <input type="text" name="skills" class="form-control"
                placeholder="Java, Spring Boot, MySQL, REST APIs, Git" required>
            </div>
            <div class="col-12">
              <label class="form-label">Work Experience <span class="text-danger">*</span>
                <small class="text-muted ms-1">— AI will enhance with action verbs</small>
              </label>
              <textarea name="experience" class="form-control" rows="5"
                placeholder="Company Name | Role | Duration&#10;- Responsibility 1&#10;- Responsibility 2" required></textarea>
            </div>
            <div class="col-12">
              <label class="form-label">Education <span class="text-danger">*</span></label>
              <textarea name="education" class="form-control" rows="3"
                placeholder="Degree | University | Year&#10;e.g. B.Tech Computer Science | XYZ University | 2024" required></textarea>
            </div>
            <div class="col-md-6">
              <label class="form-label">Projects <small class="text-muted">(optional)</small></label>
              <textarea name="projects" class="form-control" rows="3"
                placeholder="Project Name: Brief description..."></textarea>
            </div>
            <div class="col-md-6">
              <label class="form-label">Certifications <small class="text-muted">(optional)</small></label>
              <textarea name="certifications" class="form-control" rows="3"
                placeholder="AWS Certified Developer, Oracle Java SE 11..."></textarea>
            </div>
          </div>

          <button type="submit" class="btn btn-primary w-100 mt-4 py-3" id="generateBtn">
            <span id="btnText">&#9889; Generate AI Resume</span>
            <span id="btnSpinner" class="spinner-border spinner-border-sm ms-2 d-none"></span>
          </button>
        </form>
      </div>

    </c:otherwise>
  </c:choose>

</div>

<script>
  function selectTemplate(card) {
    document.querySelectorAll('.template-card').forEach(c => c.classList.remove('selected'));
    card.classList.add('selected');
    document.getElementById('templateInput').value = card.dataset.template;
  }

  document.getElementById('resumeForm') && document.getElementById('resumeForm').addEventListener('submit', function() {
    document.getElementById('btnText').textContent = 'Generating...';
    document.getElementById('btnSpinner').classList.remove('d-none');
    document.getElementById('generateBtn').disabled = true;
  });
</script>

<%@ include file="footer.jsp" %>
