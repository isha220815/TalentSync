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
                        <i class="fa fa-user-plus"></i> ADMIN REGISTRATION &mdash; TalentSync
                    </div>
                    <div class="panel-body">
                        <form method="post" action="admin_reg">
                            <div class="form-group">
                                <label>Full Name</label>
                                <input class="form-control" name="aname" type="text" placeholder="Enter your name" required />
                            </div>
                            <div class="form-group">
                                <label>Username</label>
                                <input class="form-control" name="unm" type="text" placeholder="Choose a username" required />
                            </div>
                            <div class="form-group">
                                <label>Password</label>
                                <input class="form-control" name="pw" type="password" placeholder="Choose a password" required />
                            </div>
                            <button type="submit" class="btn btn-danger btn-block">
                                <i class="fa fa-check"></i> Register
                            </button>
                            <hr>
                            <p class="text-center text-muted" style="font-size:12px;">
                                Already registered? <a href="admin_login">Login here</a>
                            </p>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>
