public class Playlist {
    private int id;
    private int userId;
    private String name;
    private String description;
    private String createdDate;
    
    public Playlist(int id, int userId, String name, String description, String createdDate) {
        this.id = id;
        this.userId = userId;
        this.name = name;
        this.description = description;
        this.createdDate = createdDate;
    }
    
    // Getters
    public int getId() { return id; }
    public int getUserId() { return userId; }
    public String getName() { return name; }
    public String getDescription() { return description; }
    public String getCreatedDate() { return createdDate; }
    
    // Setters
    public void setId(int id) { this.id = id; }
    public void setUserId(int userId) { this.userId = userId; }
    public void setName(String name) { this.name = name; }
    public void setDescription(String description) { this.description = description; }
    public void setCreatedDate(String createdDate) { this.createdDate = createdDate; }
}
