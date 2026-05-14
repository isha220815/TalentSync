package com.univ.controller;

import com.univ.service.ResumeAIService;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.io.IOException;
import java.io.PrintWriter;

@Controller
public class ResumeController {

    @Autowired
    ResumeAIService resumeAIService;

    @GetMapping("/ai_resume")
    public String showResumePage(HttpSession session) {
        if (session.getAttribute("loggedInUser") == null) return "redirect:/login";
        return "ai_resume";
    }

    @PostMapping("/generateResume")
    public String generateResume(
            @RequestParam String fullName,
            @RequestParam String email,
            @RequestParam String contact,
            @RequestParam String location,
            @RequestParam String jobTitle,
            @RequestParam String summary,
            @RequestParam String skills,
            @RequestParam String experience,
            @RequestParam String education,
            @RequestParam(required = false, defaultValue = "") String projects,
            @RequestParam(required = false, defaultValue = "") String certifications,
            @RequestParam(defaultValue = "modern") String template,
            Model model, HttpSession session) {
        if (session.getAttribute("loggedInUser") == null) return "redirect:/login";

        // Enhance content via AI service
        String enhancedSummary = resumeAIService.enhanceSummary(summary, jobTitle);
        String enhancedExperience = resumeAIService.enhanceExperience(experience);

        model.addAttribute("fullName", fullName);
        model.addAttribute("email", email);
        model.addAttribute("contact", contact);
        model.addAttribute("location", location);
        model.addAttribute("jobTitle", jobTitle);
        model.addAttribute("summary", enhancedSummary);
        model.addAttribute("skills", skills);
        model.addAttribute("experience", enhancedExperience);
        model.addAttribute("education", education);
        model.addAttribute("projects", projects);
        model.addAttribute("certifications", certifications);
        model.addAttribute("template", template);

        return "ai_resume";
    }

    @GetMapping("/downloadResume")
    public void downloadResume(
            @RequestParam String fullName,
            @RequestParam String email,
            @RequestParam String contact,
            @RequestParam String location,
            @RequestParam String jobTitle,
            @RequestParam String summary,
            @RequestParam String skills,
            @RequestParam String experience,
            @RequestParam String education,
            @RequestParam(required = false, defaultValue = "") String projects,
            @RequestParam(required = false, defaultValue = "") String certifications,
            @RequestParam(defaultValue = "modern") String template,
            HttpServletResponse response) throws IOException {

        response.setContentType("text/html;charset=UTF-8");
        response.setHeader("Content-Disposition", "attachment; filename=" + fullName.replace(" ", "_") + "_Resume.html");

        String html = buildDownloadableResume(fullName, email, contact, location, jobTitle,
                summary, skills, experience, education, projects, certifications, template);

        PrintWriter writer = response.getWriter();
        writer.write(html);
        writer.flush();
        writer.close();
    }

    private String buildDownloadableResume(String fullName, String email, String contact,
            String location, String jobTitle, String summary, String skills,
            String experience, String education, String projects,
            String certifications, String template) {

        String skillsList = buildSkillsList(skills);
        String css = getTemplateCss(template);

        return "<!DOCTYPE html><html><head><meta charset='UTF-8'>"
                + "<title>" + fullName + " - Resume</title>"
                + "<style>" + css + "</style></head><body>"
                + buildResumeBody(fullName, email, contact, location, jobTitle,
                        summary, skillsList, experience, education, projects, certifications, template)
                + "</body></html>";
    }

    private String buildSkillsList(String skills) {
        StringBuilder sb = new StringBuilder();
        for (String s : skills.split(",")) {
            sb.append("<span class='skill-tag'>").append(s.trim()).append("</span>");
        }
        return sb.toString();
    }

    private String getTemplateCss(String template) {
        switch (template) {
            case "classic":
                return "body{font-family:Georgia,serif;max-width:800px;margin:0 auto;padding:30px;color:#222;}"
                        + ".header{border-bottom:3px double #333;padding-bottom:15px;margin-bottom:20px;}"
                        + "h1{font-size:28px;margin:0;} .subtitle{font-size:14px;color:#555;margin:5px 0;}"
                        + "h3{font-size:16px;text-transform:uppercase;letter-spacing:2px;border-bottom:1px solid #999;padding-bottom:4px;margin-top:20px;}"
                        + ".skill-tag{display:inline-block;margin:3px;padding:3px 10px;border:1px solid #999;font-size:13px;}"
                        + ".entry{margin-bottom:12px;} .entry-title{font-weight:bold;} .entry-sub{color:#555;font-size:13px;}";
            case "creative":
                return "body{font-family:'Segoe UI',sans-serif;max-width:850px;margin:0 auto;padding:0;color:#333;display:flex;min-height:100vh;}"
                        + ".sidebar{background:#1a1a2e;color:#eee;width:260px;min-width:260px;padding:30px 20px;}"
                        + ".sidebar h1{font-size:22px;color:#e94560;margin:0 0 5px;}"
                        + ".sidebar .subtitle{font-size:13px;color:#aaa;margin-bottom:20px;}"
                        + ".sidebar h3{font-size:12px;text-transform:uppercase;letter-spacing:2px;color:#e94560;margin:20px 0 8px;}"
                        + ".sidebar .contact-item{font-size:12px;margin:5px 0;color:#ccc;}"
                        + ".skill-tag{display:block;background:#16213e;padding:5px 10px;margin:4px 0;border-radius:4px;font-size:12px;color:#eee;}"
                        + ".main{padding:30px;flex:1;}"
                        + ".main h3{font-size:14px;text-transform:uppercase;letter-spacing:2px;color:#1a1a2e;border-left:4px solid #e94560;padding-left:10px;margin-top:25px;}"
                        + ".entry{margin-bottom:14px;} .entry-title{font-weight:600;font-size:14px;} .entry-sub{color:#888;font-size:12px;}";
            default: // modern
                return "body{font-family:'Segoe UI',sans-serif;max-width:800px;margin:0 auto;padding:30px;color:#333;}"
                        + ".header{background:linear-gradient(135deg,#0d6efd,#0a58ca);color:#fff;padding:25px 30px;border-radius:8px;margin-bottom:25px;}"
                        + ".header h1{margin:0;font-size:28px;} .header .subtitle{opacity:.85;font-size:14px;margin:5px 0 0;}"
                        + ".header .contact-row{margin-top:10px;font-size:13px;opacity:.9;}"
                        + "h3{font-size:14px;text-transform:uppercase;letter-spacing:1.5px;color:#0d6efd;border-bottom:2px solid #e9ecef;padding-bottom:6px;margin-top:22px;}"
                        + ".skill-tag{display:inline-block;background:#e7f1ff;color:#0d6efd;padding:4px 12px;border-radius:20px;margin:3px;font-size:12px;}"
                        + ".entry{margin-bottom:14px;} .entry-title{font-weight:600;} .entry-sub{color:#6c757d;font-size:13px;}";
        }
    }

    private String buildResumeBody(String fullName, String email, String contact,
            String location, String jobTitle, String summary, String skillsList,
            String experience, String education, String projects,
            String certifications, String template) {

        if ("creative".equals(template)) {
            return "<div class='sidebar'>"
                    + "<h1>" + fullName + "</h1>"
                    + "<div class='subtitle'>" + jobTitle + "</div>"
                    + "<h3>Contact</h3>"
                    + "<div class='contact-item'>&#9993; " + email + "</div>"
                    + "<div class='contact-item'>&#9742; " + contact + "</div>"
                    + "<div class='contact-item'>&#9679; " + location + "</div>"
                    + "<h3>Skills</h3>" + skillsList
                    + (!certifications.isEmpty() ? "<h3>Certifications</h3><div style='font-size:12px;color:#ccc;'>" + certifications + "</div>" : "")
                    + "</div>"
                    + "<div class='main'>"
                    + "<h3>Profile</h3><p>" + summary + "</p>"
                    + "<h3>Experience</h3><p>" + experience.replace("\n", "<br>") + "</p>"
                    + "<h3>Education</h3><p>" + education.replace("\n", "<br>") + "</p>"
                    + (!projects.isEmpty() ? "<h3>Projects</h3><p>" + projects.replace("\n", "<br>") + "</p>" : "")
                    + "</div>";
        } else if ("classic".equals(template)) {
            return "<div class='header'>"
                    + "<h1>" + fullName + "</h1>"
                    + "<div class='subtitle'>" + jobTitle + " &nbsp;|&nbsp; " + email + " &nbsp;|&nbsp; " + contact + " &nbsp;|&nbsp; " + location + "</div>"
                    + "</div>"
                    + "<h3>Objective</h3><p>" + summary + "</p>"
                    + "<h3>Skills</h3><div>" + skillsList + "</div>"
                    + "<h3>Experience</h3><p>" + experience.replace("\n", "<br>") + "</p>"
                    + "<h3>Education</h3><p>" + education.replace("\n", "<br>") + "</p>"
                    + (!projects.isEmpty() ? "<h3>Projects</h3><p>" + projects.replace("\n", "<br>") + "</p>" : "")
                    + (!certifications.isEmpty() ? "<h3>Certifications</h3><p>" + certifications + "</p>" : "");
        } else { // modern
            return "<div class='header'>"
                    + "<h1>" + fullName + "</h1>"
                    + "<div class='subtitle'>" + jobTitle + "</div>"
                    + "<div class='contact-row'>" + email + " &nbsp;|&nbsp; " + contact + " &nbsp;|&nbsp; " + location + "</div>"
                    + "</div>"
                    + "<h3>Professional Summary</h3><p>" + summary + "</p>"
                    + "<h3>Skills</h3><div>" + skillsList + "</div>"
                    + "<h3>Experience</h3><p>" + experience.replace("\n", "<br>") + "</p>"
                    + "<h3>Education</h3><p>" + education.replace("\n", "<br>") + "</p>"
                    + (!projects.isEmpty() ? "<h3>Projects</h3><p>" + projects.replace("\n", "<br>") + "</p>" : "")
                    + (!certifications.isEmpty() ? "<h3>Certifications</h3><p>" + certifications + "</p>" : "");
        }
    }
}
