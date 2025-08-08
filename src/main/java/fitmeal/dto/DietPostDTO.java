package fitmeal.dto;

import java.sql.Timestamp;
import java.time.LocalDate;

public class DietPostDTO {
    private Long id;
    private Long userId;
    private String title;
    private String content;
    private String imageUrl;
    private LocalDate mealDate;
    private Timestamp createdAt;
    private int viewCount;
    private String writer;
    private int likeCount;
    
    public DietPostDTO(Long id, Long userId, String title, String content, String imageUrl, LocalDate mealDate, Timestamp createdAt, int viewCount, String writer, int likeCount) {
    	this.id = id;
    	this.userId = userId;
    	this.title = title;
    	this.content = content;
    	this.imageUrl = imageUrl;
    	this.mealDate = mealDate;
    	this.createdAt = createdAt;
    	this.viewCount = viewCount;
    	this.writer = writer;
    	this.likeCount = likeCount;
    }

	public Long getId() {
		return id;
	}
	public void setId(Long id) {
		this.id = id;
	}
	public Long getUserId() {
		return userId;
	}
	public void setUserId(Long userId) {
		this.userId = userId;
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
	public String getImageUrl() {
		return imageUrl;
	}
	public void setImageUrl(String imageUrl) {
		this.imageUrl = imageUrl;
	}
	public LocalDate getMealDate() {
		return mealDate;
	}
	public void setMealDate(LocalDate mealDate) {
		this.mealDate = mealDate;
	}
	public Timestamp getCreatedAt() {
		return createdAt;
	}
	public void setCreatedAt(Timestamp createdAt) {
		this.createdAt = createdAt;
	}
	public int getViewCount() {
		return viewCount;
	}
	public void setViewCount(int viewCount) {
		this.viewCount = viewCount;
	}

	public String getWriter() {
		return writer;
	}

	public void setWriter(String writer) {
		this.writer = writer;
	}

	public int getLikeCount() {
		return likeCount;
	}

	public void setLikeCount(int likeCount) {
		this.likeCount = likeCount;
	}
}
