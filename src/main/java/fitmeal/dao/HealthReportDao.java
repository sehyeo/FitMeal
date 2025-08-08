package fitmeal.dao;

import fitmeal.domain.HealthReport;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import javax.sql.DataSource;
import java.util.List;

@Repository
public class HealthReportDao {

    private final JdbcTemplate jdbcTemplate;

    public HealthReportDao(DataSource dataSource) {
        this.jdbcTemplate = new JdbcTemplate(dataSource);
    }

    // 운동 보고서 저장
    public void insert(HealthReport report) {
        String sql = "INSERT INTO health_report (user_id, date, exercise_type, exercise_duration, steps, calories_burned, distance_walked) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?)";

        jdbcTemplate.update(sql,
                report.getUserId(),
                report.getDate(),
                report.getExerciseType(),
                report.getExerciseDuration(),
                report.getSteps(),
                report.getCaloriesBurned(),
                report.getDistanceWalked()
        );
    }

    // 특정 사용자 운동 보고서 전체 조회
    public List<HealthReport> findByUserId(String userId) {
        String sql = "SELECT * FROM health_report WHERE user_id = ? ORDER BY date DESC";

        return jdbcTemplate.query(sql,
                (rs, rowNum) -> {
                    HealthReport report = new HealthReport();
                    report.setUserId(rs.getLong("user_id"));
                    report.setDate(rs.getString("date"));
                    report.setExerciseType(rs.getString("exercise_type"));
                    report.setExerciseDuration(rs.getDouble("exercise_duration"));
                    report.setSteps(rs.getInt("steps"));
                    report.setCaloriesBurned(rs.getInt("calories_burned"));
                    report.setDistanceWalked(rs.getDouble("distance_walked"));
                    return report;
                },
                userId
        );
    }

    // 운동 리포트를 날짜로 조회
    public HealthReport findByUserIdAndDate(Long userId, String date) {
        String sql = "SELECT * FROM health_report WHERE user_id = ? AND date = ?";
        List<HealthReport> results = jdbcTemplate.query(sql,
            (rs, rowNum) -> {
                HealthReport report = new HealthReport();
                report.setUserId(rs.getLong("user_id"));
                report.setDate(rs.getString("date"));
                report.setExerciseType(rs.getString("exercise_type"));
                report.setExerciseDuration(rs.getDouble("exercise_duration"));
                report.setSteps(rs.getInt("steps"));
                report.setCaloriesBurned(rs.getInt("calories_burned"));
                report.setDistanceWalked(rs.getDouble("distance_walked"));
                return report;
            },
            userId, date
        );

        return results.isEmpty() ? null : results.get(0);
    }
    
    // 운동 리포트 수정
    public void update(HealthReport report) {
        String sql = "UPDATE health_report SET exercise_type = ?, exercise_duration = ?, steps = ?, calories_burned = ?, distance_walked = ? WHERE user_id = ? AND date = ?";
        jdbcTemplate.update(sql,
            report.getExerciseType(),
            report.getExerciseDuration(),
            report.getSteps(),
            report.getCaloriesBurned(),
            report.getDistanceWalked(),
            report.getUserId(),
            report.getDate()
        );
    }

}
