package fitmeal.domain;

public class HealthReport {
	private Long id;
    private Long userId;
    private String date;
    private String exerciseType;
    private double exerciseDuration;
    private int steps;
    private int caloriesBurned;
    private double distanceWalked;
    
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
	public String getDate() {
		return date;
	}
	public void setDate(String date) {
		this.date = date;
	}
	public String getExerciseType() {
		return exerciseType;
	}
	public void setExerciseType(String exerciseType) {
		this.exerciseType = exerciseType;
	}
	public double getExerciseDuration() {
		return exerciseDuration;
	}
	public void setExerciseDuration(double exerciseDuration) {
		this.exerciseDuration = exerciseDuration;
	}
	public int getSteps() {
		return steps;
	}
	public void setSteps(int steps) {
		this.steps = steps;
	}
	public int getCaloriesBurned() {
		return caloriesBurned;
	}
	public void setCaloriesBurned(int caloriesBurned) {
		this.caloriesBurned = caloriesBurned;
	}
	public double getDistanceWalked() {
		return distanceWalked;
	}
	public void setDistanceWalked(double distanceWalked) {
		this.distanceWalked = distanceWalked;
	}
}
