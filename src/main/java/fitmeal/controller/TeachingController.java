package fitmeal.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import fitmeal.domain.TeachingPost;
import fitmeal.domain.User;
import fitmeal.dto.TeachingFormDTO;
import fitmeal.service.TeachingService;
import jakarta.servlet.http.HttpSession;

@Controller
public class TeachingController {

    @Autowired
    private TeachingService teachingService;

    // 1:1 티칭 목록
    @GetMapping("/health-teaching")
    public String showTeachingList(Model model) {
        List<TeachingPost> teachingList = teachingService.getAllTeachingPosts();
        model.addAttribute("teachingList", teachingList);
        return "teaching/health-teaching";
    }

    // 1:1 티칭 상세 페이지 조회
    @GetMapping("/health-teaching-detail/{id}")
    public String teachingDetail(@PathVariable Long id, Model model) {
    	TeachingPost teaching = teachingService.getTeachingDetailWithViewCount(id);
        if (teaching == null) {
            return "redirect:/health-teaching";
        }
        model.addAttribute("teaching", teaching);
        return "teaching/health-teaching-detail";
    }
    
    // 1:1 티칭 참여 요청
    @PostMapping("/health-teaching-detail/join")
    public String joinTeaching(@RequestParam Long teachingId, HttpSession session, Model model) {
        User loginUser = (User) session.getAttribute("loginUser");

        TeachingPost teaching = teachingService.getTeachingById(teachingId);
        if (teaching == null) {
            return "redirect:/health-teaching";
        }

        if (teachingService.hasUserJoined(teachingId, loginUser.getId())) {
            model.addAttribute("teaching", teaching);
            model.addAttribute("errorMessage", "이미 참여한 게시글입니다.");
            return "teaching/health-teaching-detail";
        }

        teachingService.joinTeaching(teachingId, loginUser.getId(), teaching.getTitle());
        return "redirect:/health-teaching-detail/" + teachingId + "?success=true";
    }
    
    // 1:1 티칭 홍보글 작성
    @GetMapping("/health-teaching-write")
    public String showForm(HttpSession session) {
        User user = (User) session.getAttribute("loginUser");
        if (user == null || !user.isAdmin()) {
        	return "redirect:/login";
        }
        return "teaching/health-teaching-write";
    }

    // 1:1 티칭 홍보글 등록
    @PostMapping("/health-teaching-write")
    public String submitForm(@ModelAttribute TeachingFormDTO form, HttpSession session) {
        User user = (User) session.getAttribute("loginUser");
        if (user == null || !user.isAdmin()) {
        	return "redirect:/login";
        }

        teachingService.saveTeaching(form);
        return "redirect:/health-teaching";
    }
}
