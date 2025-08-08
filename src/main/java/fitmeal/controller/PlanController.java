package fitmeal.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import fitmeal.domain.Plan;
import fitmeal.domain.User;
import fitmeal.service.PlanService;
import jakarta.servlet.http.HttpSession;

@Controller
public class PlanController {

	@Autowired
    private PlanService planService;

	// 칼로리 목표 설정
    @GetMapping("/plan-setting")
    public String planPage(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loginUser");

        Long userId = user.getId();
        Plan plan = planService.getPlanByUserId(userId);
        int todayCalorie = planService.getTodayCalorie(userId);

        model.addAttribute("plan", plan);
        model.addAttribute("todayCalorie", todayCalorie);

        if (plan != null) {
            if (todayCalorie > plan.getTargetCalorie()) {
                model.addAttribute("exceeded", true);
            } else {
                model.addAttribute("withinGoal", true);
            }
        } else {
            // 목표가 아직 등록되지 않은 사용자
            model.addAttribute("noPlan", true);
        }

        return "plan/plan-setting";
    }

    // 목표 설정 후 저장
    @PostMapping("/save-plan")
    public String savePlan(@ModelAttribute Plan plan, HttpSession session) {
        User user = (User) session.getAttribute("loginUser");
        plan.setUserId(user.getId());

        planService.saveOrUpdatePlan(plan);
        return "redirect:/plan-setting";
    }
}

