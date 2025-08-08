package fitmeal.controller;

import java.util.List;

import com.fasterxml.jackson.databind.ObjectMapper;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import fitmeal.domain.Diet;
import fitmeal.domain.Plan;
import fitmeal.domain.User;
import fitmeal.service.StatisticsService;
import jakarta.servlet.http.HttpSession;

@Controller
public class StatisticsController {

    @Autowired
    private StatisticsService statisticsService;

    @GetMapping("/statistics")
    public String getStatisticsPage(HttpSession session, Model model) {

        User loginUser = (User) session.getAttribute("loginUser");
        Long userId = loginUser.getId();

        List<Diet> allDiets = statisticsService.getAllDiets(userId);
        List<Diet> todayDiets = statisticsService.getTodayDiets(userId);

        int[] kcalPerSlot = statisticsService.calculateKcalPerSlot(todayDiets);
        double averageKcal = statisticsService.calculateWeeklyAverage(allDiets);

        Plan plan = statisticsService.getPlan(userId);
        int goalKcal = statisticsService.getGoalKcal(plan);
        int achievementRate = statisticsService.getAchievementRate(averageKcal, goalKcal);
        String customTip = statisticsService.getCustomTip(averageKcal, goalKcal);

        // Chart.js용 JSON 변환
        ObjectMapper mapper = new ObjectMapper();
        try {
            model.addAttribute("kcalPerSlotJson", mapper.writeValueAsString(kcalPerSlot));
        } catch (Exception e) {
            model.addAttribute("kcalPerSlotJson", "[]");
        }

        model.addAttribute("averageKcal", averageKcal);
        model.addAttribute("goalKcal", goalKcal);
        model.addAttribute("achievementRate", achievementRate);
        model.addAttribute("customTip", customTip);
        model.addAttribute("plan", plan);

        return "info/statistics";
    }
}