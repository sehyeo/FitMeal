package fitmeal.dao;

import fitmeal.domain.Diet;
import fitmeal.dto.DietCommentDTO;
import fitmeal.dto.DietPostDTO;

import java.util.List;

import javax.sql.DataSource;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
public class DietDao {

	private final JdbcTemplate jdbcTemplate;

    public DietDao(DataSource dataSource) {
        this.jdbcTemplate = new JdbcTemplate(dataSource);
    }

    // 식단 등록
    public void insertDiet(Diet diet) {
        String sql = "INSERT INTO diet (user_id, food_name, calorie, date, meal_time) VALUES (?, ?, ?, ?, ?)";

        jdbcTemplate.update(sql,
        	diet.getUserId(),
            diet.getFoodName(),
            diet.getCalorie(),
            diet.getDate(),
            diet.getMealTime()
        );
    }
    
    // 특정 사용자의 식단 목록 조회
    public List<Diet> findByUserId(Long userId) {
        String sql = "SELECT * FROM diet WHERE user_id = ? ORDER BY date DESC, meal_time ASC";

        return jdbcTemplate.query(sql,
            (rs, rowNum) -> {
                Diet d = new Diet();
                d.setId(rs.getLong("id"));
                d.setFoodName(rs.getString("food_name"));
                d.setCalorie(rs.getInt("calorie"));
                d.setDate(rs.getDate("date").toString());
                d.setMealTime(rs.getString("meal_time"));
                d.setUserId(rs.getLong("user_id"));
                return d;
            },
            userId
        );
    }

    // 특정 사용자의 오늘 섭취한 칼로리 조회
    public int getTodayCalorieByUserId(Long userId) {
        String sql = "SELECT IFNULL(SUM(calorie), 0) FROM diet WHERE user_id = ? AND date = CURDATE()";
        return jdbcTemplate.queryForObject(sql, Integer.class, userId);
    }
    
    // 특정 식단 조회
    public Diet findById(Long id) {
        String sql = "SELECT * FROM diet WHERE id = ?";
        return jdbcTemplate.queryForObject(sql, (rs, rowNum) -> {
            Diet d = new Diet();
            d.setId(rs.getLong("id"));
            d.setUserId(rs.getLong("user_id"));
            d.setFoodName(rs.getString("food_name"));
            d.setCalorie(rs.getInt("calorie"));
            d.setDate(rs.getDate("date").toString());
            d.setMealTime(rs.getString("meal_time"));
            return d;
        }, id);
    }

    // 식단 수정
    public void updateDiet(Diet diet) {
        String sql = "UPDATE diet SET food_name = ?, calorie = ?, date = ?, meal_time = ? WHERE id = ?";
        jdbcTemplate.update(sql, diet.getFoodName(), diet.getCalorie(), diet.getDate(), diet.getMealTime(), diet.getId());
    }

    // 식단 삭제
    public void deleteById(Long id) {
        String sql = "DELETE FROM diet WHERE id = ?";
        jdbcTemplate.update(sql, id);
    }

    // 식단 공유 게시글 저장
    public void saveDietPost(Long userId, String title, String content, String mealDate, String imageUrl) {
        String sql = "INSERT INTO shared_diet_post (user_id, title, content, meal_date, image_url) VALUES (?, ?, ?, ?, ?)";
        jdbcTemplate.update(sql, userId, title, content, mealDate, imageUrl);
    }

    // 식단 공유 게시글 목록 조회
    public List<DietPostDTO> findAllPosts() {
        String sql = "SELECT p.*, u.name AS writer FROM shared_diet_post p JOIN user u ON p.user_id = u.id ORDER BY p.created_at DESC";
        return jdbcTemplate.query(sql, (rs, rowNum) -> new DietPostDTO(
                rs.getLong("id"),
                rs.getLong("user_id"),
                rs.getString("title"),
                rs.getString("content"),
                rs.getString("image_url"),
                rs.getDate("meal_date").toLocalDate(),
                rs.getTimestamp("created_at"),
                rs.getInt("view_count"),
                rs.getString("writer"),
                rs.getInt("like_count")
        ));
    }

    // 특정 식단 공유 게시글 조회
    public DietPostDTO findPostById(Long id) {
    	incrementViewCount(id);
    	
        String sql = "SELECT p.*, u.name AS writer FROM shared_diet_post p JOIN user u ON p.user_id = u.id WHERE p.id = ?";
        return jdbcTemplate.queryForObject(sql, (rs, rowNum) -> new DietPostDTO(
                rs.getLong("id"),
                rs.getLong("user_id"),
                rs.getString("title"),
                rs.getString("content"),
                rs.getString("image_url"),
                rs.getDate("meal_date").toLocalDate(),
                rs.getTimestamp("created_at"),
                rs.getInt("view_count"),
                rs.getString("writer"),
                rs.getInt("like_count")
        ), id);
    }
    
    // 조회수 증가
    public void incrementViewCount(Long postId) {
        String sql = "UPDATE shared_diet_post SET view_count = view_count + 1 WHERE id = ?";
        jdbcTemplate.update(sql, postId);
    }
    
    // 댓글 목록 조회
    public List<DietCommentDTO> findCommentsByPostId(Long postId) {
        String sql = "SELECT dc.*, u.name AS writer FROM shared_diet_comment dc " +
                     "JOIN user u ON dc.user_id = u.id WHERE dc.post_id = ? ORDER BY dc.created_at ASC";
        return jdbcTemplate.query(sql, (rs, rowNum) -> {
        	DietCommentDTO comment = new DietCommentDTO();
            comment.setId(rs.getLong("id"));
            comment.setPostId(rs.getLong("post_id"));
            comment.setUserId(rs.getLong("user_id"));
            comment.setContent(rs.getString("content"));
            comment.setCreatedAt(rs.getTimestamp("created_at"));
            comment.setWriter(rs.getString("writer"));
            return comment;
        }, postId);
    }

    // 댓글 저장
    public void saveComment(Long postId, Long userId, String content) {
        String sql = "INSERT INTO shared_diet_comment (post_id, user_id, content) VALUES (?, ?, ?)";
        jdbcTemplate.update(sql, postId, userId, content);
    }
    
    // 식단 공유 게시물에 좋아요 표시
    public void incrementLikeCount(Long postId) {
        String sql = "UPDATE shared_diet_post SET like_count = like_count + 1 WHERE id = ?";
        jdbcTemplate.update(sql, postId);
    }
    
    // 사용자가 해당 게시글에 좋아요를 눌렀는지 확인
    public boolean hasUserLiked(Long postId, Long userId) {
        String sql = "SELECT COUNT(*) FROM shared_diet_like WHERE post_id = ? AND user_id = ?";
        Integer count = jdbcTemplate.queryForObject(sql, Integer.class, postId, userId);
        return count != null && count > 0;
    }

    // 좋아요 추가
    public void addLike(Long postId, Long userId) {
        String insertSql = "INSERT INTO shared_diet_like (post_id, user_id) VALUES (?, ?)";
        String updateSql = "UPDATE shared_diet_post SET like_count = like_count + 1 WHERE id = ?";
        jdbcTemplate.update(insertSql, postId, userId);
        jdbcTemplate.update(updateSql, postId);
    }

    // 좋아요 제거
    public void removeLike(Long postId, Long userId) {
        String deleteSql = "DELETE FROM shared_diet_like WHERE post_id = ? AND user_id = ?";
        String updateSql = "UPDATE shared_diet_post SET like_count = like_count - 1 WHERE id = ?";
        jdbcTemplate.update(deleteSql, postId, userId);
        jdbcTemplate.update(updateSql, postId);
    }

    // 좋아요한 식단 공유 게시글 조회
    public List<DietPostDTO> findLikedPostsByUserId(Long userId) {
        String sql = "SELECT p.*, u.name AS writer FROM shared_diet_like l " +
                     "JOIN shared_diet_post p ON l.post_id = p.id " +
                     "JOIN user u ON p.user_id = u.id " +
                     "WHERE l.user_id = ? ORDER BY p.created_at DESC";

        return jdbcTemplate.query(sql, (rs, rowNum) -> new DietPostDTO(
            rs.getLong("id"),
            rs.getLong("user_id"),
            rs.getString("title"),
            rs.getString("content"),
            rs.getString("image_url"),
            rs.getDate("meal_date").toLocalDate(),
            rs.getTimestamp("created_at"),
            rs.getInt("view_count"),
            rs.getString("writer"),
            rs.getInt("like_count")
        ), userId);
    }
}