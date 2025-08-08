package fitmeal.dto;

import java.sql.Timestamp;

public class ParticipatedTeachingDTO {
    private Long teachingId;
    private String title;
    private Timestamp joinedAt;

    public ParticipatedTeachingDTO(Long teachingId, String title, Timestamp joinedAt) {
        this.teachingId = teachingId;
        this.title = title;
        this.joinedAt = joinedAt;
    }

	public Long getTeachingId() {
		return teachingId;
	}

	public void setTeachingId(Long teachingId) {
		this.teachingId = teachingId;
	}

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public Timestamp getJoinedAt() {
		return joinedAt;
	}

	public void setJoinedAt(Timestamp joinedAt) {
		this.joinedAt = joinedAt;
	}
}

