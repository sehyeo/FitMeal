package fitmeal.dao;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import fitmeal.domain.HealthPost;
import fitmeal.dto.CommunityReportDTO;
import fitmeal.dto.SavedPostDTO;

@Repository
public class HealthCommunityDao {

	@Autowired
    private JdbcTemplate jdbcTemplate;
	
	// 운동 커뮤니티 게시글 저장
	public void insert(HealthPost post) {
	    String sql = "INSERT INTO health_post (user_id, category, title, content, writer, created_date, view_count) VALUES (?, ?, ?, ?, ?, ?, ?)";

	    jdbcTemplate.update(sql,
	        post.getUserId(),
	        post.getCategory(),
	        post.getTitle(),
	        post.getContent(),
	        post.getWriter(),
	        post.getCreatedDate(),
	        post.getViewCount()
	    );
	}
    
	// 운동 커뮤니티 게시글 목록 조회
    public List<HealthPost> findAll() {
        String sql = "SELECT * FROM health_post ORDER BY created_date DESC";

        return jdbcTemplate.query(sql, (rs, rowNum) -> {
            HealthPost post = new HealthPost();
            post.setId(rs.getLong("id"));
            post.setUserId(rs.getLong("user_id"));
            post.setCategory(rs.getString("category"));
            post.setTitle(rs.getString("title"));
            post.setContent(rs.getString("content"));
            post.setWriter(rs.getString("writer"));
            post.setCreatedDate(rs.getTimestamp("created_date"));
            post.setViewCount(rs.getInt("view_count"));
            return post;
        });
    }
    
    // 특정 운동 커뮤니티 게시글 검색
    public List<HealthPost> search(String category, String keyword) {
        StringBuilder sql = new StringBuilder("SELECT * FROM health_post WHERE 1=1");

        List<Object> params = new ArrayList<>();

        if (category != null && !category.isEmpty()) {
            sql.append(" AND category = ?");
            params.add(category);
        }

        if (keyword != null && !keyword.isEmpty()) {
            sql.append(" AND (title LIKE ? OR content LIKE ? OR writer LIKE ?)");
            String likeKeyword = "%" + keyword + "%";
            params.add(likeKeyword);
            params.add(likeKeyword);
            params.add(likeKeyword);
        }

        sql.append(" ORDER BY created_date DESC");

        return jdbcTemplate.query(sql.toString(), (rs, rowNum) -> {
            HealthPost post = new HealthPost();
            post.setId(rs.getLong("id"));
            post.setUserId(rs.getLong("user_id"));
            post.setCategory(rs.getString("category"));
            post.setTitle(rs.getString("title"));
            post.setContent(rs.getString("content"));
            post.setWriter(rs.getString("writer"));
            post.setCreatedDate(rs.getTimestamp("created_date"));
            post.setViewCount(rs.getInt("view_count"));
            return post;
        }, params.toArray());
    }
    
    // 운동 커뮤니티 게시글 상세 조회
    public HealthPost findById(Long id) {
        try {
            String sql = "SELECT * FROM health_post WHERE id = ?";
            return jdbcTemplate.queryForObject(sql, (rs, rowNum) -> {
                HealthPost post = new HealthPost();
                post.setId(rs.getLong("id"));
                post.setUserId(rs.getLong("user_id"));
                post.setCategory(rs.getString("category"));
                post.setTitle(rs.getString("title"));
                post.setContent(rs.getString("content"));
                post.setWriter(rs.getString("writer"));
                post.setCreatedDate(rs.getTimestamp("created_date"));
                post.setViewCount(rs.getInt("view_count"));
                return post;
            }, id);
        } catch (EmptyResultDataAccessException e) {
            return null;
        }
    }

    // 조회수 증가
    public void increaseViewCount(Long id) {
        String sql = "UPDATE health_post SET view_count = view_count + 1 WHERE id = ?";
        jdbcTemplate.update(sql, id);
    }
    
    // 게시글 저장
    public void savePost(Long userId, Long healthId, String title) {
        String sql = "INSERT INTO community_saved (user_id, health_id, title, saved_at) VALUES (?, ?, ?, NOW())";
        jdbcTemplate.update(sql, userId, healthId, title);
    }
    
    // 게시글 신고
    public void reportPost(Long userId, Long healthId, String title, String reason) {
        String sql = "INSERT INTO community_report (user_id, health_id, title, reason, reported_at) VALUES (?, ?, ?, ?, NOW())";
        jdbcTemplate.update(sql, userId, healthId, title, reason);
    }

    // 저장한 운동 커뮤니티 게시글 조회
    public List<SavedPostDTO> findSavedPostsByUserId(Long userId) {
        String sql = "SELECT hp.id, hp.title, hp.writer, cs.saved_at " +
                     "FROM community_saved cs " +
                     "JOIN health_post hp ON cs.health_id = hp.id " +
                     "WHERE cs.user_id = ? ORDER BY cs.saved_at DESC";

        return jdbcTemplate.query(sql, (rs, rowNum) -> new SavedPostDTO(
            rs.getLong("id"),
            rs.getString("title"),
            rs.getString("writer"),
            rs.getTimestamp("saved_at")
        ), userId);
    }

    // 신고 접수된 운동 커뮤니티 게시글 목록 조회
    public List<CommunityReportDTO> findAllReports() {
        String sql = "SELECT * FROM community_report ORDER BY reported_at DESC";

        return jdbcTemplate.query(sql, (rs, rowNum) -> new CommunityReportDTO(
            rs.getLong("id"),
            rs.getLong("user_id"),
            rs.getLong("health_id"),
            rs.getString("title"),
            rs.getString("reason"),
            rs.getTimestamp("reported_at")
        ));
    }

    // 게시글 수정
    public void update(HealthPost post) {
        String sql = "UPDATE health_post SET title = ?, content = ? WHERE id = ?";
        jdbcTemplate.update(sql, post.getTitle(), post.getContent(), post.getId());
    }

    // 게시글 삭제
    public void delete(Long id) {
        String sql = "DELETE FROM health_post WHERE id = ?";
        jdbcTemplate.update(sql, id);
    }
}
