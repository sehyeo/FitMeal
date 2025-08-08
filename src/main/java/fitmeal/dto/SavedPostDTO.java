package fitmeal.dto;

import java.sql.Timestamp;

public class SavedPostDTO {
    private Long id;
    private String title;
    private String writer;
    private Timestamp savedAt;
    
    public SavedPostDTO(Long id, String title, String writer, Timestamp savedAt) {
        this.id = id;
        this.title = title;
        this.writer = writer;
        this.savedAt = savedAt;
    }
    
	public Long getId() {
		return id;
	}
	public void setId(Long id) {
		this.id = id;
	}
	public String getTitle() {
		return title;
	}
	public void setTitle(String title) {
		this.title = title;
	}
	public String getWriter() {
		return writer;
	}
	public void setWriter(String writer) {
		this.writer = writer;
	}
	public Timestamp getSavedAt() {
		return savedAt;
	}
	public void setSavedAt(Timestamp savedAt) {
		this.savedAt = savedAt;
	}
}

