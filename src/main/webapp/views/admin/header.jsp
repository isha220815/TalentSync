<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
    <title>TalentSync - Admin Panel</title>
    <!-- BOOTSTRAP CORE STYLE -->
    <link href="../assets/css/bootstrap.css" rel="stylesheet" />
    <!-- FONT AWESOME STYLE -->
    <link href="../assets/css/font-awesome.css" rel="stylesheet" />
    <!-- CUSTOM STYLE -->
    <link href="../assets/css/style.css" rel="stylesheet" />
    <!-- GOOGLE FONT -->
    <link href="https://fonts.googleapis.com/css?family=Open+Sans" rel="stylesheet" type="text/css" />
    <style>
        .navbar-brand-text {
            font-size: 22px;
            font-weight: 700;
            color: #fff !important;
            letter-spacing: 1px;
        }
        .navbar-brand-text span {
            color: #5bc0de;
        }
        .admin-badge {
            font-size: 10px;
            background: #5bc0de;
            color: #fff;
            padding: 2px 7px;
            border-radius: 10px;
            vertical-align: middle;
            margin-left: 5px;
        }
        .menu-section .nav > li > a {
            padding: 12px 14px;
        }
        .logged-in-user {
            color: #aaa;
            padding: 12px 10px;
            font-size: 13px;
        }
    </style>
</head>
<body>

    <!-- TOP NAVBAR -->
    <div class="navbar navbar-inverse set-radius-zero">
        <div class="container">
            <div class="navbar-header">
                <button type="button" class="navbar-toggle" data-toggle="collapse" data-target=".navbar-collapse">
                    <span class="icon-bar"></span>
                    <span class="icon-bar"></span>
                    <span class="icon-bar"></span>
                </button>
                <a class="navbar-brand navbar-brand-text" href="admin_index">
                    <span>TALENTSYNC</span>
                    <span class="admin-badge">ADMIN</span>
                </a>
            </div>
        </div>
    </div>
    <!-- LOGO HEADER END -->

    <!-- MENU SECTION -->
    <section class="menu-section">
        <div class="container">
            <div class="row">
                <div class="col-md-12">
                    <div class="navbar-collapse collapse">
                        <ul id="menu-top" class="nav navbar-nav navbar-right">
                            <c:choose>
                                <c:when test="${not empty sessionScope.adminUser}">
                                    <li><a href="admin_index" class="menu-top-active">DASHBOARD</a></li>
                                    <li><a href="admin_view_user">VIEW USERS</a></li>
                                    <li><a href="admin_add_job">ADD JOB</a></li>
                                    <li class="logged-in-user">
                                        <i class="fa fa-user-circle"></i> ${sessionScope.adminUser}
                                    </li>
                                    <li><a href="admin_logout" style="color:#d9534f;">
                                        <i class="fa fa-sign-out"></i> LOGOUT
                                    </a></li>
                                </c:when>
                                <c:otherwise>
                                    <li><a href="admin_login">LOGIN</a></li>
                                    <li><a href="admin_reg">REGISTER</a></li>
                                </c:otherwise>
                            </c:choose>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- MENU SECTION END -->

    <div class="content-wrapper">
        <div class="container">
            <div class="row pad-botm">
                <div class="col-md-12">
                    <h4 class="header-line">
                        <c:choose>
                            <c:when test="${not empty sessionScope.adminUser}">
                                ADMIN DASHBOARD &nbsp;
                                <small style="font-size:13px;color:#888;">Welcome, ${sessionScope.adminUser}</small>
                            </c:when>
                            <c:otherwise>
                                TALENTSYNC ADMIN
                            </c:otherwise>
                        </c:choose>
                    </h4>
                </div>
            </div>
