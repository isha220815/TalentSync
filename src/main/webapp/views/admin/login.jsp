<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<%@ include file="header.jsp" %>

<div class="content-wrapper">
    <div class="container">
        <div class="row">
            <div class="col-md-5 col-sm-6 col-xs-12">
                <div class="panel panel-danger">
                    <div class="panel-heading">
                        <i class="fa fa-lock"></i> ADMIN LOGIN &mdash; TalentSync
                    </div>
                    <div class="panel-body">
                        <form method="post" action="admin_login">
                            <div class="form-group">
                                <label>Username</label>
                                <input class="form-control" type="text" name="unm" placeholder="Enter admin username" required />
                            </div>
                            <div class="form-group">
                                <label>Password</label>
                                <input class="form-control" type="password" name="pw" placeholder="Enter password" required />
                            </div>
                            <button type="submit" class="btn btn-danger btn-block">
                                <i class="fa fa-sign-in"></i> Login
                            </button>
                            <hr>
                            <p class="text-center text-muted" style="font-size:12px;">
                                New admin? <a href="admin_reg">Register here</a>
                            </p>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>
