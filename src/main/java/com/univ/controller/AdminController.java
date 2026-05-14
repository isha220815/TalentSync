package com.univ.controller;

import java.util.List;

import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.univ.bean.Admin;
import com.univ.bean.Post;
import com.univ.bean.User;
import com.univ.service.AdminServices;
import com.univ.service.PostService;
import com.univ.service.UserService;

import org.springframework.ui.Model;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    AdminServices serv;
    @Autowired
    UserService userService;
    @Autowired
    PostService postService;

    // ── helper: redirect to admin login if not logged in ──
    private String requireAdminLogin(HttpSession session) {
        if (session.getAttribute("adminUser") == null) {
            return "redirect:/admin/admin_login";
        }
        return null;
    }

    // ── Dashboard ──
    @RequestMapping("/admin_index")
    public String admin_index(HttpSession session) {
        String r = requireAdminLogin(session); if (r != null) return r;
        return "/admin/index";
    }

    // ── Login ──
    @RequestMapping("/admin_login")
    public String admin_login() {
        return "/admin/login";
    }

    @PostMapping("/admin_login")
    public String login1(@ModelAttribute("adm") Admin adm, HttpSession session) {
        if (adm.getUnm().isEmpty()) {
            return "/admin/login";
        }
        Admin a = serv.checkLogin(adm.getUnm(), adm.getPw());
        if (a != null) {
            session.setAttribute("adminUser", a.getUnm());
            return "redirect:/admin/admin_index";
        }
        return "/admin/login";
    }

    // ── Logout ──
    @GetMapping("/admin_logout")
    public String logout(HttpSession session) {
        session.removeAttribute("adminUser");
        return "redirect:/admin/admin_login";
    }

    // ── Register ──
    @RequestMapping("/admin_reg")
    public String admin_reg() {
        return "/admin/reg";
    }

    @PostMapping("/admin_reg")
    public String reg1(@ModelAttribute("adm") Admin adm) {
        if (adm.getAname().isEmpty()) {
            return "/admin/reg";
        }
        Admin a = serv.insert(adm);
        if (a != null) {
            return "/admin/login";
        }
        return "/admin/reg";
    }

    // ── View Users ──
    @RequestMapping("/admin_view_user")
    public String viewCustomers(Model m, HttpSession session) {
        String r = requireAdminLogin(session); if (r != null) return r;
        List<User> list = userService.getAllUsers();
        m.addAttribute("clist", list);
        return "/admin/view_user";
    }

    // ── Add Job ──
    @GetMapping("/admin_add_job")
    public String showAddJobForm(Model model, HttpSession session) {
        String r = requireAdminLogin(session); if (r != null) return r;
        model.addAttribute("post", new Post());
        return "/admin/add_job";
    }

    @PostMapping("/admin_add_job")
    public String addJob(@ModelAttribute("post") Post post, HttpSession session) {
        String r = requireAdminLogin(session); if (r != null) return r;
        postService.save(post);
        return "redirect:/admin/admin_index";
    }
}
