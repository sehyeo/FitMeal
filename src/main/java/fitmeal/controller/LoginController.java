package fitmeal.controller;

import java.util.Date;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import fitmeal.domain.User;
import fitmeal.service.UserService;
import fitmeal.util.PasswordUtil;
import jakarta.servlet.http.HttpSession;

@Controller
public class LoginController {
    
    @Autowired
    private UserService userService;
	
    @GetMapping("/login")
    public String login() {
        return "user/login";
    }
	
    @GetMapping("/term")
    public String term() {
        return "user/term";
    }
    
    @GetMapping("/signup")
    public String signup() {
        return "user/signup";
    }
    
    @PostMapping("/signup-onboarding")
    public String signupOnboarding(HttpSession session,
                                   @RequestParam String email,
                                   @RequestParam String password,
                                   @RequestParam String name,
                                   @RequestParam String gender,
                                   @RequestParam String ageGroup,
                                   @RequestParam int height,
                                   @RequestParam int weight) {

        session.setAttribute("email", email);
        session.setAttribute("password", password);
        session.setAttribute("name", name);
        session.setAttribute("gender", gender);
        session.setAttribute("ageGroup", ageGroup);
        session.setAttribute("height", height);
        session.setAttribute("weight", weight);
        session.setAttribute("isAdmin", false);

        return "user/signup-onboarding";
    }
    
    @PostMapping("/signupAction")
    public String signupAction(HttpSession session, Model model,
                               @RequestParam int targetWeight,
                               @RequestParam String exerciseFrequency) {

        // 세션에서 꺼냄
        String email = (String) session.getAttribute("email");
        String rawPassword = (String) session.getAttribute("password");
        String hashedPassword = PasswordUtil.hashPassword(rawPassword);
        String name = (String) session.getAttribute("name");
        String gender = (String) session.getAttribute("gender");
        String ageGroup = (String) session.getAttribute("ageGroup");
        int height = Integer.parseInt(session.getAttribute("height").toString());
        int weight = Integer.parseInt(session.getAttribute("weight").toString());
        Boolean isAdmin = (Boolean) session.getAttribute("isAdmin");
        if (isAdmin == null) {
            isAdmin = false; // 기본값
        }

        if (height <= 0 || weight <= 0) {
            model.addAttribute("errorMessage", "키와 몸무게는 1 이상의 값을 입력해주세요.");
            return "user/signup";
        }

        Date registerDate = new Date();

        User user = new User(null, email, hashedPassword, name, gender, ageGroup, height, weight, targetWeight, registerDate, isAdmin);
        userService.registerUser(user);

        // 회원가입 후 세션 제거
        session.removeAttribute("email");
        session.removeAttribute("password");
        session.removeAttribute("name");
        session.removeAttribute("gender");
        session.removeAttribute("ageGroup");
        session.removeAttribute("height");
        session.removeAttribute("weight");

        return "redirect:/login";
    }

    
    @PostMapping("/loginAction")
    public String loginAction(@RequestParam String email,
                              @RequestParam String password,
                              HttpSession session,
                              Model model) {

        User user = userService.login(email, password);

        if (user != null) {
            session.setAttribute("loginUser", user);
            session.setAttribute("userName", user.getName());
            session.setAttribute("registerDate",
                user.getRegisterDate()
                    .toInstant()
                    .atZone(java.time.ZoneId.systemDefault())
                    .toLocalDate()
            );

            if (user.isAdmin()) {
                return "redirect:/adminpage";
            } else {
                return "redirect:/";
            }
        } else {
            model.addAttribute("error", "이메일 또는 비밀번호가 올바르지 않습니다.");
            return "user/login";
        }
    }
    
    @PostMapping("/check-email")
    public String checkEmail(@RequestParam String email, Model model) {
    	boolean isDuplicate = userService.isEmailDuplicate(email);

        if (isDuplicate) {
            model.addAttribute("emailCheckMessage", "이미 존재하는 이메일입니다.");
        } else {
            model.addAttribute("emailCheckMessage", "사용 가능한 이메일입니다.");
        }

        model.addAttribute("email", email);
        return "user/signup";
    }
    
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate(); // 세션 무효화
        return "redirect:/";
    }

}
