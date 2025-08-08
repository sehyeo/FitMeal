package fitmeal.dto;

import java.sql.Timestamp;

public class ContactDTO {
    private Long contactId;
    private String title;
    private Timestamp createdAt;

    public ContactDTO(Long contactId, String title, Timestamp createdAt) {
        this.contactId = contactId;
        this.title = title;
        this.createdAt = createdAt;
    }

	public Long getContactId() {
		return contactId;
	}

	public void setContactId(Long contactId) {
		this.contactId = contactId;
	}

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public Timestamp getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(Timestamp createdAt) {
		this.createdAt = createdAt;
	}
}
