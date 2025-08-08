package fitmeal.service;

import fitmeal.domain.Plan;

public interface PlanService {

    // 사용자의 식단 목표 조회
    public Plan getPlanByUserId(Long userId);

    // 사용자의 오늘 섭취 칼로리 조회
    public int getTodayCalorie(Long userId);

    // 목표 저장 또는 수정
    public void saveOrUpdatePlan(Plan plan);
}