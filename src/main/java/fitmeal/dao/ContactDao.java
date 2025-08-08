package fitmeal.dao;

import java.util.List;

import javax.sql.DataSource;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import fitmeal.domain.Contact;

@Repository
public class ContactDao {
	private final JdbcTemplate jdbcTemplate;

    public ContactDao(DataSource dataSource) {
        this.jdbcTemplate = new JdbcTemplate(dataSource);
    }

    // 문의 등록
    public void insertContact(Contact contact) {
        String sql = "INSERT INTO contact (name, email, subject, message) VALUES (?, ?, ?, ?)";

        jdbcTemplate.update(sql,
        	contact.getName(),
            contact.getEmail(),
            contact.getSubject(),
            contact.getMessage()
        );
    }
    
    // 특정 사용자가 작성한 문의 내역 조회
    public List<Contact> findContactsByNameAndEmail(String name, String email) {
        String sql = "SELECT id, name, email, subject, message, created_at " +
                     "FROM contact WHERE name = ? AND email = ? ORDER BY id DESC";

        return jdbcTemplate.query(sql, (rs, rowNum) -> {
            Contact contact = new Contact(
                rs.getLong("id"),
                rs.getString("name"),
                rs.getString("email"),
                rs.getString("subject"),
                rs.getString("message")
            );
            contact.setCreatedAt(rs.getTimestamp("created_at"));
            return contact;
        }, name, email);
    }

    // 특정 사용자가 작성한 특정 문의 조회
    public Contact findContactById(Long id) {
        String sql = "SELECT c.id, c.name, c.email, c.subject, c.message, c.created_at " +
                     "FROM contact c WHERE c.id = ?";

        List<Contact> result = jdbcTemplate.query(sql, (rs, rowNum) -> {
            Contact contact = new Contact(
                rs.getLong("id"),
                rs.getString("name"),
                rs.getString("email"),
                rs.getString("subject"),
                rs.getString("message")
            );
            contact.setCreatedAt(rs.getTimestamp("created_at"));
            return contact;
        }, id);

        return result.isEmpty() ? null : result.get(0);
    }

    // 모든 사용자의 문의 내역 조회
    public List<Contact> findAllContacts() {
        String sql = "SELECT c.id, c.name, c.email, c.subject, c.message, c.created_at FROM contact c ORDER BY id DESC";

        return jdbcTemplate.query(sql, (rs, rowNum) -> {
            Contact contact = new Contact(
                rs.getLong("id"),
                rs.getString("name"),
                rs.getString("email"),
                rs.getString("subject"),
                rs.getString("message")
            );
            contact.setCreatedAt(rs.getTimestamp("created_at"));
            return contact;
        });
    }
}
