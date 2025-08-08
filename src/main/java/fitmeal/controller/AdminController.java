package fitmeal.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import fitmeal.domain.Contact;
import fitmeal.domain.User;
import fitmeal.service.AdminService;
import jakarta.servlet.http.HttpSession;

@Controller
public class AdminController {
	
	@Autowired
	private AdminService adminService;
	
	// 관리자 페이지
	@GetMapping("/adminpage")
    public String adminPage(HttpSession session, Model model) {
        User loginUser = (User) session.getAttribute("loginUser");

        if (loginUser != null && loginUser.isAdmin()) {
            return "admin/adminpage";
        } else {
            model.addAttribute("error", "관리자만 접근 가능한 페이지입니다.");
            return "redirect:/login";
        }
    }
	
	// 관리자 페이지 - 가입한 사용자 내역 조회
	@GetMapping("/admin/user-list")
	public String userList(Model model, HttpSession session) {
	    User loginUser = (User) session.getAttribute("loginUser");

	    if (loginUser == null || !loginUser.isAdmin()) {
	        model.addAttribute("error", "관리자만 접근 가능합니다.");
	        return "redirect:/login";
	    }

	    model.addAttribute("userList", adminService.getAllUsers());
	    return "admin/user-list";
	}
	
	// 관리자 페이지 - 신고 내역 관리
	@GetMapping("/admin/report-management")
	public String reportManagement(HttpSession session, Model model) {
	    User loginUser = (User) session.getAttribute("loginUser");

	    if (loginUser == null || !loginUser.isAdmin()) {
	        model.addAttribute("error", "관리자만 접근 가능한 페이지입니다.");
	        return "redirect:/login";
	    }

	    model.addAttribute("reportList", adminService.getAllReports());
	    return "admin/report-management";
	}
	
	// 관리자 페이지 - 문의 내역 조회
	@GetMapping("/admin/contact-list")
    public String viewContactList(Model model, HttpSession session) {
        User loginUser = (User) session.getAttribute("loginUser");
        if (loginUser == null || !loginUser.isAdmin()) {
            return "redirect:/login";
        }

        model.addAttribute("contactList", adminService.getAllContacts());
        return "admin/contact-list";
    }
	
	// 관리자 페이지 - 문의 내역 상세 페이지
	@GetMapping("/admin/contact-list-detail/{id}")
	public String contactDetail(@PathVariable Long id, Model model, HttpSession session) {
	    User loginUser = (User) session.getAttribute("loginUser");
	    if (loginUser == null || !loginUser.isAdmin()) {
            return "redirect:/login";
        }

	    Contact contact = adminService.getContactById(id);
	    if (contact == null) {
	        return "redirect:/admin/contact-list";
	    }

	    model.addAttribute("contact", contact);
	    return "admin/contact-list-detail";
	}
}