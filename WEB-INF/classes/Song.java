public class Song {
    private int id;
    private int playlistId;
    private String title;
    private String artist;
    private String spotifyUri;
    private int duration; // in seconds
    
    public Song(int id, int playlistId, String title, String artist, String spotifyUri, int duration) {
        this.id = id;
        this.playlistId = playlistId;
        this.title = title;
        this.artist = artist;
        this.spotifyUri = spotifyUri;
        this.duration = duration;
    }
    
    // Getters
    public int getId() { return id; }
    public int getPlaylistId() { return playlistId; }
    public String getTitle() { return title; }
    public String getArtist() { return artist; }
    public String getSpotifyUri() { return spotifyUri; }
    public int getDuration() { return duration; }
    
    // Setters
    public void setId(int id) { this.id = id; }
    public void setPlaylistId(int playlistId) { this.playlistId = playlistId; }
    public void setTitle(String title) { this.title = title; }
    public void setArtist(String artist) { this.artist = artist; }
    public void setSpotifyUri(String spotifyUri) { this.spotifyUri = spotifyUri; }
    public void setDuration(int duration) { this.duration = duration; }
    
    public String getFormattedDuration() {
        int minutes = duration / 60;
        int seconds = duration % 60;
        return String.format("%d:%02d", minutes, seconds);
    }
}
