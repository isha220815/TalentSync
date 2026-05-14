<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page isELIgnored="false" %>

<%@ include file="header.jsp" %>

<div class="container-xxl py-5 bg-dark page-header mb-5">
    <div class="container my-5 pt-5 pb-4">
        <h1 class="display-3 text-white mb-3 animated slideInDown">Apply for Job</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb text-uppercase">
                <li class="breadcrumb-item"><a href="index">Home</a></li>
                <li class="breadcrumb-item"><a href="job_list">Jobs</a></li>
                <li class="breadcrumb-item text-white active" aria-current="page">Apply</li>
            </ol>
        </nav>
    </div>
</div>

<div class="container-xxl py-5">
    <div class="container">
        <h1 class="text-center mb-5 wow fadeInUp" data-wow-delay="0.1s">Submit Your Application</h1>

        <div class="row justify-content-center">
            <div class="col-md-7">

                <c:if test="${not empty message}">
                    <div class="alert alert-success text-center rounded-0">
                        <i class="fa fa-check-circle me-2"></i>${message}
                    </div>
                </c:if>

                <div class="wow fadeInUp" data-wow-delay="0.3s">
                    <form action="${pageContext.request.contextPath}/submitApplication"
                          method="post" enctype="multipart/form-data">

                        <input type="hidden" name="jobId" value="${jobId}" />

                        <div class="row g-3">
                            <div class="col-12">
                                <div class="form-floating">
                                    <input type="text" name="fullName" class="form-control"
                                           id="fullName" placeholder="Full Name" required />
                                    <label for="fullName">Full Name</label>
                                </div>
                            </div>

                            <div class="col-md-6">
                                <div class="form-floating">
                                    <input type="email" name="email" class="form-control"
                                           id="email" placeholder="Email" required />
                                    <label for="email">Email Address</label>
                                </div>
                            </div>

                            <div class="col-md-6">
                                <div class="form-floating">
                                    <input type="text" name="contact" class="form-control"
                                           id="contact" placeholder="Contact" required />
                                    <label for="contact">Contact Number</label>
                                </div>
                            </div>

                            <div class="col-12">
                                <div class="form-floating">
                                    <input type="text" name="skills" class="form-control"
                                           id="skills" placeholder="Skills" required />
                                    <label for="skills">Skills (comma separated)</label>
                                </div>
                            </div>

                            <div class="col-12">
                                <div class="form-floating">
                                    <input type="text" name="location" class="form-control"
                                           id="location" placeholder="Location" required />
                                    <label for="location">Current Location</label>
                                </div>
                            </div>

                            <div class="col-12">
                                <label class="form-label text-muted" style="font-size:14px;">
                                    Upload Resume <span class="text-muted">(PDF, DOC, DOCX)</span>
                                </label>
                                <input type="file" name="resume" class="form-control"
                                       accept=".pdf,.doc,.docx" required />
                            </div>

                            <div class="col-12">
                                <button class="btn btn-primary w-100 py-3" type="submit">
                                    Submit Application <i class="fa fa-paper-plane ms-2"></i>
                                </button>
                            </div>

                            <div class="col-12 text-center">
                                <a href="job_list" class="text-muted" style="font-size:13px;">
                                    &#8592; Back to Job List
                                </a>
                            </div>
                        </div>

                    </form>
                </div>

            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>
