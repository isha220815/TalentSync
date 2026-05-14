<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <title>TalentSync - Job Portal</title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport">

    <!-- Favicon -->
    <link href="${pageContext.request.contextPath}/img/favicon.ico" rel="icon">

    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Heebo:wght@400;500;600&family=Inter:wght@700;800&display=swap" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Libraries -->
    <link href="${pageContext.request.contextPath}/lib/animate/animate.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">

    <!-- Bootstrap -->
    <link href="${pageContext.request.contextPath}/css/bootstrap.min.css" rel="stylesheet">

    <!-- Custom CSS -->
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>

<body>

<div class="container-xxl bg-white p-0">

    <!-- Spinner -->
    <div id="spinner"
         class="show bg-white position-fixed translate-middle w-100 vh-100 top-50 start-50 d-flex align-items-center justify-content-center">
        <div class="spinner-border text-primary" style="width: 3rem; height: 3rem;"></div>
    </div>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg bg-white navbar-light shadow sticky-top p-0">

        <a href="${pageContext.request.contextPath}/index" class="navbar-brand d-flex align-items-center text-center py-0 px-4 px-lg-5">
            <h1 class="m-0 text-primary">TalentSync</h1>
        </a>

        <button type="button" class="navbar-toggler me-4" data-bs-toggle="collapse"
                data-bs-target="#navbarCollapse">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarCollapse">

            <div class="navbar-nav ms-auto p-4 p-lg-0">
                <a href="${pageContext.request.contextPath}/index" class="nav-item nav-link active">Home</a>

                <c:if test="${not empty sessionScope.loggedInUser}">
                    <a href="${pageContext.request.contextPath}/about" class="nav-item nav-link">About</a>

                    <div class="nav-item dropdown">
                        <a href="#" class="nav-link dropdown-toggle" data-bs-toggle="dropdown">Jobs</a>
                        <div class="dropdown-menu rounded-0 m-0">
                            <a href="${pageContext.request.contextPath}/job_list" class="dropdown-item">Job List</a>
                        </div>
                    </div>

                    <a href="${pageContext.request.contextPath}/contact" class="nav-item nav-link">Contact</a>

                    <a href="${pageContext.request.contextPath}/ai_resume" class="nav-item nav-link text-primary fw-bold">
                        <i class="fa fa-robot me-1"></i> AI Resume
                    </a>
                </c:if>

                <c:choose>
                    <c:when test="${not empty sessionScope.loggedInUser}">
                        <span class="nav-item nav-link text-muted">
                            <i class="fa fa-user me-1"></i>${sessionScope.loggedInUser}
                        </span>
                        <a href="${pageContext.request.contextPath}/logout" class="nav-item nav-link text-danger fw-semibold">
                            <i class="fa fa-sign-out-alt me-1"></i>Logout
                        </a>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/reg" class="nav-item nav-link">Register</a>
                        <a href="${pageContext.request.contextPath}/login" class="nav-item nav-link">Login</a>
                    </c:otherwise>
                </c:choose>
            </div>

            <div class="d-flex align-items-center">
                <c:if test="${not empty sessionScope.loggedInUser}">
                    <a href="${pageContext.request.contextPath}/job_list"
                       class="btn btn-primary rounded-0 py-4 px-lg-5 d-none d-lg-block">
                        View Jobs <i class="fa fa-arrow-right ms-3"></i>
                    </a>
                </c:if>
            </div>

        </div>
    </nav>
    <!-- Navbar End -->
