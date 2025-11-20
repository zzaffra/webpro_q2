import java.sql.*;
import java.util.*;

public class DatabaseHelper {
    // In-memory database simulation using HashMaps
    private static Map<Integer, User> users = new HashMap<>();
    private static Map<Integer, Playlist> playlists = new HashMap<>();
    private static Map<Integer, Song> songs = new HashMap<>();
    private static Map<Integer, Schedule> schedules = new HashMap<>();

    private static int userIdCounter = 1;
    private static int playlistIdCounter = 1;
    private static int songIdCounter = 1;
    private static int scheduleIdCounter = 1;

    static {
        // Initialize with demo data
        User demoUser = new User(userIdCounter++, "demo@melody.com", "demo123", "Demo User", "Music Lover");
        users.put(demoUser.getId(), demoUser);

        Playlist playlist1 = new Playlist(playlistIdCounter++, 1, "Morning Vibes", "Energetic songs to start the day",
                "2024-01-15");
        Playlist playlist2 = new Playlist(playlistIdCounter++, 1, "Focus Flow", "Concentration music for work",
                "2024-02-20");
        playlists.put(playlist1.getId(), playlist1);
        playlists.put(playlist2.getId(), playlist2);

        Song song1 = new Song(songIdCounter++, 1, "Blinding Lights", "The Weeknd",
                "spotify:track:0VjIjW4GlUZAMYd2vXMi3b", 200);
        Song song2 = new Song(songIdCounter++, 1, "Levitating", "Dua Lipa", "spotify:track:463CkQjx2Zk1yXoBuierM9",
                203);
        Song song3 = new Song(songIdCounter++, 2, "Weightless", "Marconi Union", "spotify:track:3jjsRKlJfJKobRVZV9Hf1G",
                486);
        songs.put(song1.getId(), song1);
        songs.put(song2.getId(), song2);
        songs.put(song3.getId(), song3);

        Schedule schedule1 = new Schedule(scheduleIdCounter++, 1, "Team Meeting", "2024-03-15", "09:00", "10:00",
                "Weekly sync with team", "Work", "#FF6B6B");
        Schedule schedule2 = new Schedule(scheduleIdCounter++, 1, "Workout Session", "2024-03-15", "18:00", "19:00",
                "Evening gym session", "Health", "#4ECDC4");
        schedules.put(schedule1.getId(), schedule1);
        schedules.put(schedule2.getId(), schedule2);
    }

    // User CRUD
    public static User createUser(String email, String password, String name, String bio) {
        User user = new User(userIdCounter++, email, password, name, bio);
        users.put(user.getId(), user);
        return user;
    }

    public static User getUserById(int id) {
        return users.get(id);
    }

    public static User getUserByEmail(String email) {
        for (User user : users.values()) {
            if (user.getEmail().equals(email)) {
                return user;
            }
        }
        return null;
    }

    public static boolean updateUser(int id, String name, String bio, String email) {
        User user = users.get(id);
        if (user != null) {
            user.setName(name);
            user.setBio(bio);
            user.setEmail(email);
            return true;
        }
        return false;
    }

    public static boolean deleteUser(int id) {
        return users.remove(id) != null;
    }

    // Playlist CRUD
    public static Playlist createPlaylist(int userId, String name, String description, String createdDate) {
        Playlist playlist = new Playlist(playlistIdCounter++, userId, name, description, createdDate);
        playlists.put(playlist.getId(), playlist);
        return playlist;
    }

    public static List<Playlist> getPlaylistsByUserId(int userId) {
        List<Playlist> userPlaylists = new ArrayList<>();
        for (Playlist playlist : playlists.values()) {
            if (playlist.getUserId() == userId) {
                userPlaylists.add(playlist);
            }
        }
        return userPlaylists;
    }

    public static Playlist getPlaylistById(int id) {
        return playlists.get(id);
    }

    public static boolean updatePlaylist(int id, String name, String description) {
        Playlist playlist = playlists.get(id);
        if (playlist != null) {
            playlist.setName(name);
            playlist.setDescription(description);
            return true;
        }
        return false;
    }

    public static boolean deletePlaylist(int id) {
        // Also delete associated songs
        songs.values().removeIf(song -> song.getPlaylistId() == id);
        return playlists.remove(id) != null;
    }

    // Song CRUD
    public static Song createSong(int playlistId, String title, String artist, String spotifyUri, int duration) {
        Song song = new Song(songIdCounter++, playlistId, title, artist, spotifyUri, duration);
        songs.put(song.getId(), song);
        return song;
    }

    public static List<Song> getSongsByPlaylistId(int playlistId) {
        List<Song> playlistSongs = new ArrayList<>();
        for (Song song : songs.values()) {
            if (song.getPlaylistId() == playlistId) {
                playlistSongs.add(song);
            }
        }
        return playlistSongs;
    }

    public static Song getSongById(int id) {
        return songs.get(id);
    }

    public static boolean updateSong(int id, String title, String artist, String spotifyUri, int duration) {
        Song song = songs.get(id);
        if (song != null) {
            song.setTitle(title);
            song.setArtist(artist);
            song.setSpotifyUri(spotifyUri);
            song.setDuration(duration);
            return true;
        }
        return false;
    }

    public static boolean deleteSong(int id) {
        return songs.remove(id) != null;
    }

    // Schedule CRUD
    public static Schedule createSchedule(int userId, String title, String date, String startTime, String endTime,
            String description, String category, String color) {
        Schedule schedule = new Schedule(scheduleIdCounter++, userId, title, date, startTime, endTime, description,
                category, color);
        schedules.put(schedule.getId(), schedule);
        return schedule;
    }

    public static List<Schedule> getSchedulesByUserId(int userId) {
        List<Schedule> userSchedules = new ArrayList<>();
        for (Schedule schedule : schedules.values()) {
            if (schedule.getUserId() == userId) {
                userSchedules.add(schedule);
            }
        }
        return userSchedules;
    }

    public static Schedule getScheduleById(int id) {
        return schedules.get(id);
    }

    public static boolean updateSchedule(int id, String title, String date, String startTime, String endTime,
            String description, String category, String color) {
        Schedule schedule = schedules.get(id);
        if (schedule != null) {
            schedule.setTitle(title);
            schedule.setDate(date);
            schedule.setStartTime(startTime);
            schedule.setEndTime(endTime);
            schedule.setDescription(description);
            schedule.setCategory(category);
            schedule.setColor(color);
            return true;
        }
        return false;
    }

    public static boolean deleteSchedule(int id) {
        return schedules.remove(id) != null;
    }

    public static boolean updateUserProfile(int id, String name, String email, String studentId, String city,
            String profilePicture) {
        System.out.println("=== DB: updateUserProfile called ===");
        System.out.println("DB: id=" + id + ", name=" + name + ", email=" + email);
        System.out.println("DB: studentId=" + studentId + ", city=" + city + ", pic=" + profilePicture);
        User user = users.get(id);
        System.out.println("DB: User found: " + (user != null));
        if (user != null) {
            System.out.println("DB: OLD VALUES - name:" + user.getName() + ", studentId:" + user.getStudentId()
                    + ", city:" + user.getCity());
            user.setName(name);
            user.setEmail(email);
            user.setStudentId(studentId);
            user.setCity(city);
            user.setProfilePicture(profilePicture);
            System.out.println("DB: NEW VALUES - name:" + user.getName() + ", studentId:" + user.getStudentId()
                    + ", city:" + user.getCity());
            System.out.println("DB: Update SUCCESS - returning true");
            return true;
        }
        System.out.println("DB: Update FAILED - user not found, returning false");
        return false;
    }
}
