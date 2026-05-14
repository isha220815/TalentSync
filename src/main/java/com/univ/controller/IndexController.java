package com.univ.controller;

import java.util.List;

import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.univ.bean.Post;
import com.univ.bean.User;
import com.univ.service.PostService;
import com.univ.service.UserService;

@Controller
public class IndexController {

	@Autowired
	UserService serv;
	@Autowired
	PostService postService;

	// ── helper: redirect to login if not logged in ──
	private String requireLogin(HttpSession session) {
		if (session.getAttribute("loggedInUser") == null) {
			return "redirect:/login";
		}
		return null;
	}

	@RequestMapping("/")
	public String index() {
		return "index";
	}

	@RequestMapping("/index")
	public String index1() {
		return "index";
	}

	@RequestMapping("/about")
	public String about(HttpSession session) {
		String r = requireLogin(session); if (r != null) return r;
		return "about";
	}

	@RequestMapping("/contact")
	public String contact(HttpSession session) {
		String r = requireLogin(session); if (r != null) return r;
		return "contact";
	}

	@RequestMapping("/job_detail")
	public String job_detail(HttpSession session) {
		String r = requireLogin(session); if (r != null) return r;
		return "job_detail";
	}

	@RequestMapping("/testimonial")
	public String testimonial(HttpSession session) {
		String r = requireLogin(session); if (r != null) return r;
		return "testimonial";
	}

	@RequestMapping("/reg")
	public String reg() {
		return "reg";
	}

	@PostMapping("/reg")
	public String reg1(@ModelAttribute("usr") User usr) {
		if (usr.getUname() == null || usr.getUname().isEmpty()) {
			return "reg";
		} else {
			User u = serv.insert(usr);
			if (u != null) {
				return "login";
			} else {
				return "reg";
			}
		}
	}

	@RequestMapping("/login")
	public String login() {
		return "login";
	}

	@PostMapping("/login")
	public String login1(@ModelAttribute("usr") User usr, HttpSession session) {
		if (usr.getUnm().isEmpty()) {
			return "login";
		} else {
			User u = serv.checkLogin(usr.getUnm(), usr.getPw());
			if (u != null) {
				session.setAttribute("loggedInUser", u.getUnm());
				return "redirect:/index";
			} else {
				return "login";
			}
		}
	}

	@GetMapping("/logout")
	public String logout(HttpSession session) {
		session.invalidate();
		return "redirect:/login";
	}

	@GetMapping("/job_list")
	public String getAllJobs(@RequestParam(value = "title", required = false) String search,
			Model model, HttpSession session) {
		String r = requireLogin(session); if (r != null) return r;
		List<Post> jobs;
		if (search != null && !search.trim().isEmpty()) {
			jobs = postService.searchJobs(search);
		} else {
			jobs = postService.getAllJobs();
		}
		model.addAttribute("jobList", jobs);
		model.addAttribute("search", search);
		return "job_list";
	}
}
