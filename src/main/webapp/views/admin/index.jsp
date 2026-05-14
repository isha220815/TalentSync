<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<%@ include file="header.jsp" %>

<div class="row">
    <div class="col-md-3 col-sm-3 col-xs-6">
        <div class="alert alert-info back-widget-set text-center">
            <i class="fa fa-users fa-5x"></i>
            <h3>Users</h3>
            Registered Job Seekers
        </div>
    </div>
    <div class="col-md-3 col-sm-3 col-xs-6">
        <div class="alert alert-success back-widget-set text-center">
            <i class="fa fa-briefcase fa-5x"></i>
            <h3>Jobs</h3>
            Active Job Listings
        </div>
    </div>
    <div class="col-md-3 col-sm-3 col-xs-6">
        <div class="alert alert-warning back-widget-set text-center">
            <i class="fa fa-file-text fa-5x"></i>
            <h3>Applications</h3>
            Submitted Applications
        </div>
    </div>
    <div class="col-md-3 col-sm-3 col-xs-6">
        <div class="alert alert-danger back-widget-set text-center">
            <i class="fa fa-star fa-5x"></i>
            <h3>AI Resumes</h3>
            Generated This Month
        </div>
    </div>
</div>

<div class="row" style="margin-top: 20px;">
    <div class="col-md-6">
        <div class="panel panel-primary">
            <div class="panel-heading">Quick Actions</div>
            <div class="panel-body">
                <a href="admin_add_job" class="btn btn-success btn-block" style="margin-bottom:10px;">
                    <i class="fa fa-plus"></i> Post a New Job
                </a>
                <a href="admin_view_user" class="btn btn-info btn-block" style="margin-bottom:10px;">
                    <i class="fa fa-users"></i> View All Users
                </a>
                <a href="admin_logout" class="btn btn-danger btn-block">
                    <i class="fa fa-sign-out"></i> Logout
                </a>
            </div>
        </div>
    </div>
    <div class="col-md-6">
        <div class="panel panel-default">
            <div class="panel-heading">About TalentSync Admin</div>
            <div class="panel-body">
                <p>Welcome to the <strong>TalentSync</strong> Admin Panel.</p>
                <ul>
                    <li>Post and manage job listings</li>
                    <li>View registered users</li>
                    <li>Monitor job applications</li>
                </ul>
                <p class="text-muted" style="font-size:12px;">Logged in as: <strong>${sessionScope.adminUser}</strong></p>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>
