package fitmeal.controller;

import java.time.LocalDate;
import java.time.YearMonth;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import fitmeal.domain.Diet;
import fitmeal.domain.User;
import fitmeal.dto.DietCommentDTO;
import fitmeal.dto.DietPostDTO;
import fitmeal.service.DietService;
import jakarta.servlet.http.HttpSession;

@Controller
public class DietController {

	@Autowired
	private DietService dietService;
	
	// 식단 등록 폼
    @GetMapping("/diet-form")
    public String showForm(Model model) {
        model.addAttribute("diet", new Diet());
        return "diet/diet-form";
    }

    // 식단 등록 처리
    @PostMapping("/submit-diet")
    public String submitForm(
            @ModelAttribute Diet diet, HttpSession session,
            Model model) {
    	
    	User loginUser = (User) session.getAttribute("loginUser");
    	diet.setUserId(loginUser.getId());
    	
    	dietService.saveDiet(diet);
        
        model.addAttribute("message", "식단이 등록되었습니다.");
        model.addAttribute("diet", diet);
        return "diet/diet-form";
    }
    
    // 식단 리포트
    @GetMapping("/diet-report")
    public String showReport(
            @RequestParam(value = "type", required = false, defaultValue = "daily") String type,
            @RequestParam(value = "date", required = false) String date,
            HttpSession session,
            Model model) {

    	User loginUser = (User) session.getAttribute("loginUser");
    	List<Diet> allDiets = dietService.getDietsByUserId(loginUser.getId());
        List<Diet> targetList = new ArrayList<>();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");

        String periodText = "";

        if (date != null && !date.isEmpty()) {
            LocalDate baseDate = LocalDate.parse(date, formatter);

            switch (type) {
                case "weekly":
                    LocalDate startOfWeek = baseDate.with(java.time.DayOfWeek.MONDAY);
                    LocalDate endOfWeek = startOfWeek.plusDays(6);
                    periodText = startOfWeek.format(formatter) + " ~ " + endOfWeek.format(formatter);

                    targetList = allDiets.stream()
                            .filter(d -> {
                                LocalDate dDate = LocalDate.parse(d.getDate(), formatter);
                                return !dDate.isBefore(startOfWeek) && !dDate.isAfter(endOfWeek);
                            })
                            .collect(Collectors.toList());
                    break;

                case "monthly":
                    YearMonth ym = YearMonth.from(baseDate);
                    LocalDate firstDay = ym.atDay(1);
                    LocalDate lastDay = ym.atEndOfMonth();
                    periodText = firstDay.format(formatter) + " ~ " + lastDay.format(formatter);

                    targetList = allDiets.stream()
                            .filter(d -> {
                                LocalDate dDate = LocalDate.parse(d.getDate(), formatter);
                                return !dDate.isBefore(firstDay) && !dDate.isAfter(lastDay);
                            })
                            .collect(Collectors.toList());
                    break;

                case "daily":
                default:
                    periodText = date;
                    targetList = allDiets.stream()
                            .filter(d -> d.getDate().equals(date))
                            .collect(Collectors.toList());
                    break;
            }
        }
        else {
            // 날짜 입력이 없으면 전체 출력
            targetList = allDiets;
            periodText = "전체 식단 조회";
        }

        int total = targetList.stream().mapToInt(Diet::getCalorie).sum();
        double average = targetList.isEmpty() ? 0 : (double) total / targetList.size();

        model.addAttribute("type", type);
        model.addAttribute("date", date);
        model.addAttribute("period", periodText);
        model.addAttribute("total", total);
        model.addAttribute("average", average);
        model.addAttribute("count", targetList.size());
        model.addAttribute("diets", targetList);

        return "diet/diet-report";
    }
    
    // 수정 폼
    @GetMapping("/diet-edit/{id}")
    public String editDietForm(@PathVariable Long id, Model model, HttpSession session) {
        User loginUser = (User) session.getAttribute("loginUser");
        Diet diet = dietService.getDietById(id);

        if (diet == null || !diet.getUserId().equals(loginUser.getId())) {
            return "redirect:/diet-report";
        }

        model.addAttribute("diet", diet);
        return "diet/diet-edit-form";
    }

    // 수정 처리
    @PostMapping("/diet-edit/{id}")
    public String updateDiet(@PathVariable Long id, @ModelAttribute Diet diet, HttpSession session) {
        User loginUser = (User) session.getAttribute("loginUser");
        diet.setId(id);
        diet.setUserId(loginUser.getId());
        dietService.updateDiet(diet);
        return "redirect:/diet-report";
    }

    // 삭제 처리
    @PostMapping("/diet-delete/{id}")
    public String deleteDiet(@PathVariable Long id, HttpSession session) {
        User loginUser = (User) session.getAttribute("loginUser");
        Diet diet = dietService.getDietById(id);

        if (diet != null && diet.getUserId().equals(loginUser.getId())) {
        	dietService.deleteDiet(id);
        }

        return "redirect:/diet-report";
    }
    
    // 식단 공유 게시판 조회
    @GetMapping("/diet-share")
    public String list(Model model) {
        model.addAttribute("posts", dietService.getAllPosts());
        return "diet/diet-share";
    }

    // 식단 공유 폼
    @GetMapping("/diet-share/write")
    public String writeForm() {
        return "diet/diet-share-write";
    }

    // 식단 공유 폼 처리
    @PostMapping("/diet-share/write")
    public String submitPost(@RequestParam String title,
                             @RequestParam String content,
                             @RequestParam String mealDate,
                             @RequestParam(required = false) String imageUrl,
                             HttpSession session) {

        User loginUser = (User) session.getAttribute("loginUser");
        dietService.saveDietPost(loginUser.getId(), title, content, mealDate, imageUrl);

        return "redirect:/diet-share";
    }

    // 식단 공유 상세 페이지 조회
    @GetMapping("/diet-share/{id}")
    public String detail(@PathVariable Long id, @RequestParam(value = "liked", required = false) String liked, Model model) {
        DietPostDTO post = dietService.getPostById(id);
        List<DietCommentDTO> comments = dietService.getCommentsByPostId(id);
        model.addAttribute("post", post);
        model.addAttribute("comments", comments);
        if ("true".equals(liked)) {
            model.addAttribute("likeMessage", "좋아요가 반영되었습니다");
        }
        return "diet/diet-share-detail";
    }

    // 식단 공유 게시글 댓글 달기
    @PostMapping("/diet-share/{id}/comment")
    public String submitComment(@PathVariable Long id,
                                @RequestParam String content,
                                HttpSession session) {
        User loginUser = (User) session.getAttribute("loginUser");
        dietService.saveComment(id, loginUser.getId(), content);
        return "redirect:/diet-share/" + id;
    }
    
    // 식단 공유 게시글 좋아요
    @PostMapping("/diet-share/{id}/like")
    public String toggleLike(@PathVariable Long id, HttpSession session, RedirectAttributes redirectAttributes) {
        User loginUser = (User) session.getAttribute("loginUser");

        boolean isLiked = dietService.hasUserLiked(id, loginUser.getId());

        if (isLiked) {
        	dietService.removeLike(id, loginUser.getId());
            redirectAttributes.addFlashAttribute("likeMessage", "좋아요가 취소되었습니다.");
        } else {
        	dietService.addLike(id, loginUser.getId());
            redirectAttributes.addFlashAttribute("likeMessage", "좋아요가 반영되었습니다.");
        }

        return "redirect:/diet-share/" + id;
    }

    
}