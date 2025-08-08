package fitmeal.dto;

import java.sql.Timestamp;

public class CommunityReportDTO {
    private Long reportId;
    private Long userId;
    private Long healthId;
    private String title;
    private String reason;
    private Timestamp reportedAt;

    public CommunityReportDTO(Long reportId, Long userId, Long healthId, String title, String reason, Timestamp reportedAt) {
        this.reportId = reportId;
        this.userId = userId;
        this.healthId = healthId;
        this.title = title;
        this.reason = reason;
        this.reportedAt = reportedAt;
    }

	public Long getReportId() {
		return reportId;
	}

	public void setReportId(Long reportId) {
		this.reportId = reportId;
	}

	public Long getUserId() {
		return userId;
	}

	public void setUserId(Long userId) {
		this.userId = userId;
	}

	public Long getHealthId() {
		return healthId;
	}

	public void setHealthId(Long healthId) {
		this.healthId = healthId;
	}

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public String getReason() {
		return reason;
	}

	public void setReason(String reason) {
		this.reason = reason;
	}

	public Timestamp getReportedAt() {
		return reportedAt;
	}

	public void setReportedAt(Timestamp reportedAt) {
		this.reportedAt = reportedAt;
	}
}
