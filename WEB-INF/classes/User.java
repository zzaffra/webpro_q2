public class User {
    private int id;
    private String email;
    private String password;
    private String name;
    private String bio;
    private String studentId;
    private String city;
    private String profilePicture;

    public User(int id, String email, String password, String name, String bio) {
        this.id = id;
        this.email = email;
        this.password = password;
        this.name = name;
        this.bio = bio;
        this.studentId = "";
        this.city = "";
        this.profilePicture = "";
    }

    // Getters
    public int getId() {
        return id;
    }

    public String getEmail() {
        return email;
    }

    public String getPassword() {
        return password;
    }

    public String getName() {
        return name;
    }

    public String getBio() {
        return bio;
    }

    public String getStudentId() {
        return studentId;
    }

    public String getCity() {
        return city;
    }

    public String getProfilePicture() {
        return profilePicture;
    }

    // Setters
    public void setId(int id) {
        this.id = id;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public void setName(String name) {
        this.name = name;
    }

    public void setBio(String bio) {
        this.bio = bio;
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public void setProfilePicture(String profilePicture) {
        this.profilePicture = profilePicture;
    }
}
