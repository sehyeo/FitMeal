package fitmeal.service;

import java.util.List;

import fitmeal.domain.Diet;
import fitmeal.domain.Plan;

public interface StatisticsService {

    public List<Diet> getAllDiets(Long userId);

    public List<Diet> getTodayDiets(Long userId);

    public int[] calculateKcalPerSlot(List<Diet> todayDiets);

    public double calculateWeeklyAverage(List<Diet> allDiets);

    public Plan getPlan(Long userId);

    public int getGoalKcal(Plan plan);

    public int getAchievementRate(double averageKcal, int goalKcal);

    public String getCustomTip(double averageKcal, int goalKcal);
}