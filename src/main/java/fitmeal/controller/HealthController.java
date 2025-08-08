package fitmeal.controller;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import fitmeal.domain.HealthPost;
import fitmeal.domain.HealthReport;
import fitmeal.domain.User;
import fitmeal.service.HealthService;
import jakarta.servlet.http.HttpSession;

@Controller
public class HealthController {

	@Autowired
	private HealthService healthService;
	
	// 운동 커뮤니티 게시판
	@GetMapping("/health-community")
	public String healthCommunity(@RequestParam(required = false) String category,
            @RequestParam(required = false) String keyword, Model model) {
		
		List<HealthPost> posts = healthService.getPosts(category, keyword);

	    model.addAttribute("postList", posts);

	    return "health/health-community";
	}

	// 운동 커뮤니티 게시글 작성
	@GetMapping("/health-community-form")
	public String healthCommunityForm() {
	    return "health/health-community-form";
	}
    
	// 운동 커뮤니티 게시글 추가
    @PostMapping("/health/add")
    public String healthAddAction(Model model,
                                  @RequestParam String category,
                                  @RequestParam String title,
                                  @RequestParam String content,
                                  HttpSession session) {

        User loginUser = (User) session.getAttribute("loginUser");

        if (category == null || category.isEmpty() ||
            title == null || title.isBlank() ||
            content == null || content.isBlank()) {

            model.addAttribute("errorMessage", "모든 항목을 입력해주세요.");
            model.addAttribute("category", category);
            model.addAttribute("title", title);
            model.addAttribute("content", content);
            return "health/health-form";
        }

        healthService.createPost(loginUser.getId(), loginUser.getName(), category, title, content);
        return "redirect:/health-community";
    }
    
    // 운동 커뮤니티 게시글 상세 페이지 조회
    @GetMapping("/health-community-detail/{id}")
    public String viewCommunityPost(@PathVariable Long id, Model model) {
    	HealthPost post = healthService.getPostById(id);
        if (post == null) {
            return "redirect:/health-community";
        }
        healthService.increaseViewCount(id);
        model.addAttribute("post", post);
        return "health/health-community-detail";
    }
    
    // 운동 커뮤니티 게시글 저장
    @PostMapping("/health-community/{id}/save")
    public String savePost(@PathVariable Long id, HttpSession session) {
        User loginUser = (User) session.getAttribute("loginUser");
        HealthPost post = healthService.getPostById(id);
        healthService.savePost(loginUser.getId(), id, post.getTitle());
        return "redirect:/health-community-detail/" + id;
    }
    
    // 운동 커뮤니티 게시글 신고
    @PostMapping("/health-community/{id}/report")
    public String reportPost(@PathVariable Long id,
                             @RequestParam String title,
                             @RequestParam String reason,
                             HttpSession session, RedirectAttributes redirectAttributes) {
        User loginUser = (User) session.getAttribute("loginUser");
        if (loginUser != null && title != null && reason != null) {
        	healthService.reportPost(loginUser.getId(), id, title, reason);
            redirectAttributes.addFlashAttribute("reportSuccess", true);
        }

        return "redirect:/health-community-detail/" + id;
    }
    
    // 운동 커뮤니티 게시글 수정
    @PostMapping("/health-community/{id}/edit")
    public String editPost(@PathVariable Long id,
                           @RequestParam String title,
                           @RequestParam String content,
                           HttpSession session) {
        User loginUser = (User) session.getAttribute("loginUser");
        HealthPost post = healthService.getPostById(id);

        if (post != null && post.getUserId().equals(loginUser.getId())) {
        	healthService.updatePost(post, title, content);
        }
        return "redirect:/health-community-detail/" + id;
    }

    // 운동 커뮤니티 게시글 삭제
    @PostMapping("/health-community/{id}/delete")
    public String deletePost(@PathVariable Long id, HttpSession session) {
        User loginUser = (User) session.getAttribute("loginUser");
        HealthPost post = healthService.getPostById(id);

        if (post != null && post.getUserId().equals(loginUser.getId())) {
        	healthService.deletePost(id);
        }
        return "redirect:/health-community";
    }
    
    // 운동 보고서 조회
    @GetMapping("/health-report")
    public String showHealthForm(@RequestParam(value = "date", required = false) String dateStr,
                                 HttpSession session,
                                 Model model) {
        User user = (User) session.getAttribute("loginUser");

        LocalDate today = LocalDate.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");

        LocalDate targetDate = (dateStr != null) ? LocalDate.parse(dateStr, formatter) : today;

        String targetDateStr = targetDate.format(formatter);
        String prevDateStr = targetDate.minusDays(1).format(formatter);
        String nextDateStr = targetDate.plusDays(1).format(formatter);

        HealthReport todayReport = healthService.getHealthReport(user.getId(), targetDateStr);

        model.addAttribute("targetDate", targetDateStr);
        model.addAttribute("prevDate", prevDateStr);
        model.addAttribute("nextDate", nextDateStr);
        model.addAttribute("todayReport", todayReport);
        model.addAttribute("healthReport", new HealthReport());
        
        return "health/health-report";
    }

    // 운동 보고서 기록 후 제출
    @PostMapping("/submit-health-report")
    public String submitHealthReport(@ModelAttribute HealthReport healthReport, @RequestParam(value = "date", required = false) String date, HttpSession session) {
        User user = (User) session.getAttribute("loginUser");
        
        healthReport.setDate(date);
        healthReport.setUserId(user.getId());
        
        healthService.saveHealthReport(healthReport);

        return "redirect:/health-report?date=" + date;
    }
}
