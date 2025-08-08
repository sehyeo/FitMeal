package fitmeal.service.impl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import fitmeal.dao.DietDao;
import fitmeal.dao.PlanDao;
import fitmeal.domain.Plan;
import fitmeal.service.PlanService;

@Service
public class PlanServiceImpl implements PlanService {
	
	@Autowired
    private PlanDao planDao;

    @Autowired
    private DietDao dietDao;

    @Override
    public Plan getPlanByUserId(Long userId) {
        return planDao.findByUserId(userId);
    }

    @Override
    public int getTodayCalorie(Long userId) {
        return dietDao.getTodayCalorieByUserId(userId);
    }

    @Override
    public void saveOrUpdatePlan(Plan plan) {
        planDao.saveOrUpdate(plan);
    }
}
