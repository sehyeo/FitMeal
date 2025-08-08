package fitmeal.domain;

import java.sql.Timestamp;

public class TeachingPost {
	private Long id;
	private String category;
	private String title;
	private String content;
	private String instructorName;
	private Timestamp createdDate;
	private int viewCount;

	public TeachingPost(Long id, String category, String title, String content, String instructorName,
			Timestamp createdDate, int viewCount) {
		this.id = id;
		this.category = category;
		this.title = title;
		this.content = content;
		this.instructorName = instructorName;
		this.createdDate = createdDate;
		this.viewCount = viewCount;
	}

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public String getCategory() {
		return category;
	}

	public void setCategory(String category) {
		this.category = category;
	}

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public String getContent() {
		return content;
	}

	public void setContent(String content) {
		this.content = content;
	}

	public String getInstructorName() {
		return instructorName;
	}

	public void setInstructorName(String instructorName) {
		this.instructorName = instructorName;
	}

	public Timestamp getCreatedDate() {
		return createdDate;
	}

	public void setCreatedDate(Timestamp createdDate) {
		this.createdDate = createdDate;
	}

	public int getViewCount() {
		return viewCount;
	}

	public void setViewCount(int viewCount) {
		this.viewCount = viewCount;
	}
}
