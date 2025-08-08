package fitmeal.dao;

import java.util.Date;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import fitmeal.domain.TeachingPost;
import fitmeal.dto.ParticipatedTeachingDTO;
import fitmeal.dto.TeachingFormDTO;

@Repository
public class TeachingDao {

	@Autowired
    private JdbcTemplate jdbcTemplate;

    // 전체 게시글 조회
    public List<TeachingPost> findAll() {
        String sql = "SELECT * FROM teaching_post ORDER BY created_date DESC";
        return jdbcTemplate.query(sql, (rs, rowNum) -> new TeachingPost(
            rs.getLong("id"),
            rs.getString("category"),
            rs.getString("title"),
            rs.getString("content"),
            rs.getString("instructor_name"),
            rs.getTimestamp("created_date"),
            rs.getInt("view_count")
        ));
    }

    // 게시글 상세 조회
    public TeachingPost findById(Long id) {
        try {
            String sql = "SELECT * FROM teaching_post WHERE id = ?";
            return jdbcTemplate.queryForObject(sql, (rs, rowNum) -> new TeachingPost(
                rs.getLong("id"),
                rs.getString("category"),
                rs.getString("title"),
                rs.getString("content"),
                rs.getString("instructor_name"),
                rs.getTimestamp("created_date"),
                rs.getInt("view_count")
            ), id);
        } catch (EmptyResultDataAccessException e) {
            return null;
        }
    }

    // 조회수 증가
    public void increaseViewCount(Long id) {
        String sql = "UPDATE teaching_post SET view_count = view_count + 1 WHERE id = ?";
        jdbcTemplate.update(sql, id);
    }

    // 참여 처리
    public void joinTeaching(Long teachingId, Long userId, String title) {
        String sql = "INSERT INTO participated_teaching (teaching_id, user_id, title, joined_at) VALUES (?, ?, ?, NOW())";
        jdbcTemplate.update(sql, teachingId, userId, title);
    }
    
    // 중복 참여 여부 확인
    public boolean hasJoined(Long teachingId, Long userId) {
        String sql = "SELECT COUNT(*) FROM participated_teaching WHERE teaching_id = ? AND user_id = ?";
        Integer count = jdbcTemplate.queryForObject(sql, Integer.class, teachingId, userId);
        return count != null && count > 0;
    }

    // 참여한 1:1 티칭 목록 조회
    public List<ParticipatedTeachingDTO> findParticipatedTeachingsByUserId(Long userId) {
        String sql = "SELECT tp.teaching_id, tp.title, tp.joined_at " +
                     "FROM participated_teaching tp WHERE tp.user_id = ? ORDER BY tp.joined_at DESC";
        return jdbcTemplate.query(sql, (rs, rowNum) -> new ParticipatedTeachingDTO(
                rs.getLong("teaching_id"),
                rs.getString("title"),
                rs.getTimestamp("joined_at")
        ), userId);
    }
    
    // 참여한 1:1 티칭 상세 페이지 조회
    public TeachingPost findParticipatedTeachingByIdAndUserId(Long teachingId, Long userId) {
        String sql = "SELECT tp.id, tp.category, tp.title, tp.content, tp.instructor_name, tp.created_date, tp.view_count " +
                     "FROM participated_teaching pt " +
                     "JOIN teaching_post tp ON pt.teaching_id = tp.id " +
                     "WHERE pt.teaching_id = ? AND pt.user_id = ?";

        List<TeachingPost> result = jdbcTemplate.query(sql, (rs, rowNum) -> new TeachingPost(
            rs.getLong("id"),
            rs.getString("category"),
            rs.getString("title"),
            rs.getString("content"),
            rs.getString("instructor_name"),
            rs.getTimestamp("created_date"),
            rs.getInt("view_count")
        ), teachingId, userId);

        return result.isEmpty() ? null : result.get(0);
    }
    
    // 1:1 티칭 홍보글 등록하기
    public void saveTeaching(TeachingFormDTO teachingForm) {
        String sql = "INSERT INTO teaching_post (category, title, instructor_name, content, created_date, view_count) " +
                     "VALUES (?, ?, ?, ?, ?, ?)";

        jdbcTemplate.update(sql,
        		teachingForm.getCategory(),
        		teachingForm.getTitle(),
        		teachingForm.getInstructorName(),
        		teachingForm.getContent(),
        		new Date(),
        		0
        );
    }
}
