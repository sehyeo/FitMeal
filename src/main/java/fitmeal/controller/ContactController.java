package fitmeal.controller;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.*;
import org.springframework.web.bind.annotation.*;

import fitmeal.domain.Contact;
import fitmeal.domain.User;
import fitmeal.service.ContactService;
import jakarta.servlet.http.HttpSession;

@Controller
public class ContactController {
	
	@Autowired
	private ContactService contactService;
	
	// 문의 페이지 조회
    @GetMapping("/contact")
    public String contact() {
        return "contact/contact";
    }
	
	// 문의 작성
	@PostMapping("/contact/send")
	public String sendContact(@RequestParam("name") String nameParam,
	                          @RequestParam("email") String emailParam,
	                          @RequestParam("subject") String subject,
	                          @RequestParam("message") String message,
	                          HttpSession session) {

	    User loginUser = (User) session.getAttribute("loginUser");

	    // 로그인한 경우 세션 정보로 대체
	    String name = (loginUser != null) ? loginUser.getName() : nameParam;
	    String email = (loginUser != null) ? loginUser.getEmail() : emailParam;

	    Contact contact = new Contact(null, name, email, subject, message);
	    contact.setName(name);
	    contact.setEmail(email);
	    contact.setSubject(subject);
	    contact.setMessage(message);

	    contactService.sendContact(contact);
	    return "redirect:/contact?sent=true";
	}
}
