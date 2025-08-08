package fitmeal.dao;

import java.util.Collection;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import fitmeal.domain.User;

@Repository
public class UserDao {
	
	@Autowired
	private JdbcTemplate jdbcTemplate;
	
	// 이메일로 회원 조회
	public User selectByEmail(String email) {
	    try {
	        String sql = "SELECT * FROM user WHERE email = ?";
	        return jdbcTemplate.queryForObject(sql,
	            (rs, rowNum) -> new User(
	            	rs.getLong("id"),
	                rs.getString("email"),
	                rs.getString("password"),
	                rs.getString("name"),
	                rs.getString("gender"),
	                rs.getString("age_group"),
	                rs.getInt("height"),
	                rs.getInt("weight"),
	                rs.getInt("target_weight"),
	                rs.getTimestamp("register_date"),
	                rs.getBoolean("is_admin")
	            ),
	            email
	        );
	    } catch (EmptyResultDataAccessException e) {
	        return null;
	    }
	}

	// 회원 가입
	public void insert(User user) {
	        jdbcTemplate.update(
	            "INSERT INTO User (email, password, name, gender, age_group, height, weight, target_weight, register_date) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)",
	            user.getEmail(), user.getPassword(), user.getName(), user.getGender(), user.getAgeGroup(),
	            user.getHeight(), user.getWeight(), user.getTargetWeight(), user.getRegisterDate()
	        );
	    }

	// 회원 정보 수정
	public void update(User user) {
		    String sql = "UPDATE user SET name = ?, gender = ?, age_group = ?, height = ?, weight = ?, target_weight = ? WHERE email = ?";

		    jdbcTemplate.update(sql,
		        user.getName(),
		        user.getGender(),
		        user.getAgeGroup(),
		        user.getHeight(),
		        user.getWeight(),
		        user.getTargetWeight(),
		        user.getEmail()
		    );
	 }

	// 가입한 회원 내역 조회(관리자 제외)
	public Collection<User> selectAll() {
		    String sql = "SELECT * FROM user WHERE is_admin = false ORDER BY id";
		    return jdbcTemplate.query(sql,
		        (rs, rowNum) -> new User(
		            rs.getLong("id"),
		            rs.getString("email"),
		            rs.getString("password"),
		            rs.getString("name"),
		            rs.getString("gender"),
		            rs.getString("age_group"),
		            rs.getInt("height"),
		            rs.getInt("weight"),
		            rs.getInt("target_weight"),
		            rs.getTimestamp("register_date"),
		            rs.getBoolean("is_admin")
		        )
		    );
		}
}
