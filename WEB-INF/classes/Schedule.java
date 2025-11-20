public class Schedule {
    private int id;
    private int userId;
    private String title;
    private String date;
    private String startTime;
    private String endTime;
    private String description;
    private String category;
    private String color;
    
    public Schedule(int id, int userId, String title, String date, String startTime, 
                   String endTime, String description, String category, String color) {
        this.id = id;
        this.userId = userId;
        this.title = title;
        this.date = date;
        this.startTime = startTime;
        this.endTime = endTime;
        this.description = description;
        this.category = category;
        this.color = color;
    }
    
    // Getters
    public int getId() { return id; }
    public int getUserId() { return userId; }
    public String getTitle() { return title; }
    public String getDate() { return date; }
    public String getStartTime() { return startTime; }
    public String getEndTime() { return endTime; }
    public String getDescription() { return description; }
    public String getCategory() { return category; }
    public String getColor() { return color; }
    
    // Setters
    public void setId(int id) { this.id = id; }
    public void setUserId(int userId) { this.userId = userId; }
    public void setTitle(String title) { this.title = title; }
    public void setDate(String date) { this.date = date; }
    public void setStartTime(String startTime) { this.startTime = startTime; }
    public void setEndTime(String endTime) { this.endTime = endTime; }
    public void setDescription(String description) { this.description = description; }
    public void setCategory(String category) { this.category = category; }
    public void setColor(String color) { this.color = color; }
}
