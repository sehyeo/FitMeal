package fitmeal.service.impl;

import java.time.LocalDate;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import fitmeal.dao.DietDao;
import fitmeal.dao.PlanDao;
import fitmeal.domain.Diet;
import fitmeal.domain.Plan;
import fitmeal.service.StatisticsService;

@Service
public class StatisticsServiceImpl implements StatisticsService {
	
	@Autowired
    private DietDao dietDao;

    @Autowired
    private PlanDao planDao;

    private final DateTimeFormatter dateFormatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
    private final DateTimeFormatter timeFormatter = DateTimeFormatter.ofPattern("HH:mm:ss");

    @Override
    public List<Diet> getAllDiets(Long userId) {
        return dietDao.findByUserId(userId);
    }

    @Override
    public List<Diet> getTodayDiets(Long userId) {
        String today = LocalDate.now().format(dateFormatter);
        return dietDao.findByUserId(userId).stream()
                .filter(d -> d.getDate().equals(today))
                .collect(Collectors.toList());
    }

    @Override
    public int[] calculateKcalPerSlot(List<Diet> todayDiets) {
        int[] slots = new int[8]; // 24시간 / 3시간 단위

        for (Diet diet : todayDiets) {
            try {
                LocalTime time = LocalTime.parse(diet.getMealTime(), timeFormatter);
                int index = time.getHour() / 3;
                slots[index] += diet.getCalorie();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return slots;
    }

    @Override
    public double calculateWeeklyAverage(List<Diet> allDiets) {
        LocalDate today = LocalDate.now();
        LocalDate start = today.with(java.time.DayOfWeek.MONDAY);
        LocalDate end = start.plusDays(6);

        List<Diet> weekly = allDiets.stream()
                .filter(d -> {
                    LocalDate date = LocalDate.parse(d.getDate(), dateFormatter);
                    return !date.isBefore(start) && !date.isAfter(end);
                })
                .collect(Collectors.toList());

        int total = weekly.stream().mapToInt(Diet::getCalorie).sum();
        return weekly.isEmpty() ? 0 : (double) total / weekly.size();
    }

    @Override
    public Plan getPlan(Long userId) {
        return planDao.findByUserId(userId);
    }

    @Override
    public int getGoalKcal(Plan plan) {
        return (plan != null) ? plan.getTargetCalorie() : 2000;
    }

    @Override
    public int getAchievementRate(double averageKcal, int goalKcal) {
        return (goalKcal > 0) ? (int) ((averageKcal / goalKcal) * 100) : 0;
    }

    @Override
    public String getCustomTip(double averageKcal, int goalKcal) {
        double ratio = (goalKcal > 0) ? averageKcal / goalKcal : 0;
        if (ratio < 0.8) {
            return "섭취량이 부족합니다. 하루 3끼를 꼭 챙기고, 간식도 적절히 섭취해 주세요.";
        } else if (ratio < 1.0) {
            return "평균 섭취량이 적절합니다. 단백질과 채소 섭취를 균형 있게 유지해 주세요.";
        } else if (ratio < 1.2) {
            return "조금 과한 편입니다. 군것질이나 야식 섭취를 줄여보세요.";
        } else {
            return "섭취량이 많습니다. 식단을 조절하고 가벼운 운동을 병행해 주세요.";
        }
    }
}
