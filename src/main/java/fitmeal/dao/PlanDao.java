package fitmeal.dao;

import java.util.List;

import javax.sql.DataSource;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import fitmeal.domain.Plan;

@Repository
public class PlanDao {
    private final JdbcTemplate jdbcTemplate;

    public PlanDao(DataSource dataSource) {
        this.jdbcTemplate = new JdbcTemplate(dataSource);
    }

    // 목표 설정 업데이트
    public void saveOrUpdate(Plan plan) {
        String sql = "INSERT INTO plan (user_id, target_calorie, goal_type) VALUES (?, ?, ?) " +
                     "ON DUPLICATE KEY UPDATE target_calorie = ?, goal_type = ?";
        jdbcTemplate.update(sql,
                plan.getUserId(),
                plan.getTargetCalorie(),
                plan.getGoalType(),
                plan.getTargetCalorie(),
                plan.getGoalType()
        );
    }

    // 목표 설정 조회
    public Plan findByUserId(Long userId) {
        String sql = "SELECT * FROM plan WHERE user_id = ?";

        List<Plan> plans = jdbcTemplate.query(sql, (rs, rowNum) -> {
            Plan plan = new Plan();
            plan.setUserId(rs.getLong("user_id"));
            plan.setTargetCalorie(rs.getInt("target_calorie"));
            plan.setGoalType(rs.getString("goal_type"));
            return plan;
        }, userId);

        return plans.isEmpty() ? null : plans.get(0);
    }
}