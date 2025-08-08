package fitmeal.domain;

public class Plan {
	private Long id;
    private Long userId;
    private int targetCalorie;
    private String goalType;
    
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
	public int getTargetCalorie() {
		return targetCalorie;
	}
	public void setTargetCalorie(int targetCalorie) {
		this.targetCalorie = targetCalorie;
	}
	public String getGoalType() {
		return goalType;
	}
	public void setGoalType(String goalType) {
		this.goalType = goalType;
	}
}

