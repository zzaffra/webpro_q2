import java.lang.reflect.*;
import java.util.*;

public class LoadClasses {
    private static Class<?> userClass;
    private static Class<?> playlistClass;
    private static Class<?> songClass;
    private static Class<?> scheduleClass;
    private static Class<?> dbHelperClass;

    static {
        try {
            userClass = Class.forName("User");
            playlistClass = Class.forName("Playlist");
            songClass = Class.forName("Song");
            scheduleClass = Class.forName("Schedule");
            dbHelperClass = Class.forName("DatabaseHelper");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
    }

    public static Object getUserByEmail(String email) throws Exception {
        Method method = dbHelperClass.getMethod("getUserByEmail", String.class);
        return method.invoke(null, email);
    }

    public static Object createUser(String email, String password, String name, String bio) throws Exception {
        Method method = dbHelperClass.getMethod("createUser", String.class, String.class, String.class, String.class);
        return method.invoke(null, email, password, name, bio);
    }

    public static String getUserPassword(Object user) throws Exception {
        Method method = userClass.getMethod("getPassword");
        return (String) method.invoke(user);
    }

    public static int getUserId(Object user) throws Exception {
        Method method = userClass.getMethod("getId");
        return (Integer) method.invoke(user);
    }

    public static String getUserName(Object user) throws Exception {
        Method method = userClass.getMethod("getName");
        return (String) method.invoke(user);
    }

    public static List<?> getPlaylistsByUserId(int userId) throws Exception {
        Method method = dbHelperClass.getMethod("getPlaylistsByUserId", int.class);
        return (List<?>) method.invoke(null, userId);
    }

    public static List<?> getSongsByPlaylistId(int playlistId) throws Exception {
        Method method = dbHelperClass.getMethod("getSongsByPlaylistId", int.class);
        return (List<?>) method.invoke(null, playlistId);
    }

    public static List<?> getSchedulesByUserId(int userId) throws Exception {
        Method method = dbHelperClass.getMethod("getSchedulesByUserId", int.class);
        return (List<?>) method.invoke(null, userId);
    }

    public static String getPlaylistName(Object playlist) throws Exception {
        Method method = playlistClass.getMethod("getName");
        return (String) method.invoke(playlist);
    }

    public static String getPlaylistDescription(Object playlist) throws Exception {
        Method method = playlistClass.getMethod("getDescription");
        return (String) method.invoke(playlist);
    }

    public static String getPlaylistCreatedDate(Object playlist) throws Exception {
        Method method = playlistClass.getMethod("getCreatedDate");
        return (String) method.invoke(playlist);
    }

    public static int getPlaylistId(Object playlist) throws Exception {
        Method method = playlistClass.getMethod("getId");
        return (Integer) method.invoke(playlist);
    }

    public static Object createPlaylist(int userId, String name, String description, String createdDate)
            throws Exception {
        Method method = dbHelperClass.getMethod("createPlaylist", int.class, String.class, String.class, String.class);
        return method.invoke(null, userId, name, description, createdDate);
    }

    public static Object getPlaylistById(int id) throws Exception {
        Method method = dbHelperClass.getMethod("getPlaylistById", int.class);
        return method.invoke(null, id);
    }

    public static boolean updatePlaylist(int id, String name, String description) throws Exception {
        Method method = dbHelperClass.getMethod("updatePlaylist", int.class, String.class, String.class);
        return (Boolean) method.invoke(null, id, name, description);
    }

    public static boolean deletePlaylist(int id) throws Exception {
        Method method = dbHelperClass.getMethod("deletePlaylist", int.class);
        return (Boolean) method.invoke(null, id);
    }

    public static String getSongTitle(Object song) throws Exception {
        Method method = songClass.getMethod("getTitle");
        return (String) method.invoke(song);
    }

    public static String getScheduleTitle(Object schedule) throws Exception {
        Method method = scheduleClass.getMethod("getTitle");
        return (String) method.invoke(schedule);
    }

    public static int getPlaylistUserId(Object playlist) throws Exception {
        Method method = playlistClass.getMethod("getUserId");
        return (Integer) method.invoke(playlist);
    }

    public static int getSongId(Object song) throws Exception {
        Method method = songClass.getMethod("getId");
        return (Integer) method.invoke(song);
    }

    public static String getSongArtist(Object song) throws Exception {
        Method method = songClass.getMethod("getArtist");
        return (String) method.invoke(song);
    }

    public static String getSongSpotifyUri(Object song) throws Exception {
        Method method = songClass.getMethod("getSpotifyUri");
        return (String) method.invoke(song);
    }

    public static int getSongDuration(Object song) throws Exception {
        Method method = songClass.getMethod("getDuration");
        return (Integer) method.invoke(song);
    }

    public static Object createSong(int playlistId, String title, String artist, String spotifyUri, int duration)
            throws Exception {
        Method method = dbHelperClass.getMethod("createSong", int.class, String.class, String.class, String.class,
                int.class);
        return method.invoke(null, playlistId, title, artist, spotifyUri, duration);
    }

    public static Object getSongById(int id) throws Exception {
        Method method = dbHelperClass.getMethod("getSongById", int.class);
        return method.invoke(null, id);
    }

    public static boolean updateSong(int id, String title, String artist, String spotifyUri, int duration)
            throws Exception {
        Method method = dbHelperClass.getMethod("updateSong", int.class, String.class, String.class, String.class,
                int.class);
        return (Boolean) method.invoke(null, id, title, artist, spotifyUri, duration);
    }

    public static boolean deleteSong(int id) throws Exception {
        Method method = dbHelperClass.getMethod("deleteSong", int.class);
        return (Boolean) method.invoke(null, id);
    }

    public static Object getScheduleById(int id) throws Exception {
        Method method = dbHelperClass.getMethod("getScheduleById", int.class);
        return method.invoke(null, id);
    }

    public static String getScheduleDate(Object schedule) throws Exception {
        Method method = scheduleClass.getMethod("getDate");
        return (String) method.invoke(schedule);
    }

    public static String getScheduleStartTime(Object schedule) throws Exception {
        Method method = scheduleClass.getMethod("getStartTime");
        return (String) method.invoke(schedule);
    }

    public static String getScheduleEndTime(Object schedule) throws Exception {
        Method method = scheduleClass.getMethod("getEndTime");
        return (String) method.invoke(schedule);
    }

    public static String getScheduleDescription(Object schedule) throws Exception {
        Method method = scheduleClass.getMethod("getDescription");
        return (String) method.invoke(schedule);
    }

    public static String getScheduleCategory(Object schedule) throws Exception {
        Method method = scheduleClass.getMethod("getCategory");
        return (String) method.invoke(schedule);
    }

    public static String getScheduleColor(Object schedule) throws Exception {
        Method method = scheduleClass.getMethod("getColor");
        return (String) method.invoke(schedule);
    }

    public static int getScheduleId(Object schedule) throws Exception {
        Method method = scheduleClass.getMethod("getId");
        return (Integer) method.invoke(schedule);
    }

    public static Object createSchedule(int userId, String title, String date, String startTime, String endTime,
            String description, String category, String color) throws Exception {
        Method method = dbHelperClass.getMethod("createSchedule", int.class, String.class, String.class, String.class,
                String.class, String.class, String.class, String.class);
        return method.invoke(null, userId, title, date, startTime, endTime, description, category, color);
    }

    public static boolean updateSchedule(int id, String title, String date, String startTime, String endTime,
            String description, String category, String color) throws Exception {
        Method method = dbHelperClass.getMethod("updateSchedule", int.class, String.class, String.class, String.class,
                String.class, String.class, String.class, String.class);
        return (Boolean) method.invoke(null, id, title, date, startTime, endTime, description, category, color);
    }

    public static boolean deleteSchedule(int id) throws Exception {
        Method method = dbHelperClass.getMethod("deleteSchedule", int.class);
        return (Boolean) method.invoke(null, id);
    }

    public static Object getUserById(int id) throws Exception {
        Method method = dbHelperClass.getMethod("getUserById", int.class);
        return method.invoke(null, id);
    }

    public static String getUserEmail(Object user) throws Exception {
        Method method = userClass.getMethod("getEmail");
        return (String) method.invoke(user);
    }

    public static String getUserBio(Object user) throws Exception {
        Method method = userClass.getMethod("getBio");
        return (String) method.invoke(user);
    }

    public static boolean updateUser(int id, String name, String bio, String email) throws Exception {
        Method method = dbHelperClass.getMethod("updateUser", int.class, String.class, String.class, String.class);
        return (Boolean) method.invoke(null, id, name, bio, email);
    }

    public static String getUserStudentId(Object user) throws Exception {
        Method method = User.class.getMethod("getStudentId");
        return (String) method.invoke(user);
    }

    public static String getUserCity(Object user) throws Exception {
        Method method = User.class.getMethod("getCity");
        return (String) method.invoke(user);
    }

    public static String getUserProfilePicture(Object user) throws Exception {
        Method method = User.class.getMethod("getProfilePicture");
        return (String) method.invoke(user);
    }

    public static boolean updateUserProfile(int id, String name, String email, String studentId, String city,
            String profilePicture) throws Exception {
        Method method = dbHelperClass.getMethod("updateUserProfile", int.class, String.class, String.class,
                String.class, String.class, String.class);
        return (Boolean) method.invoke(null, id, name, email, studentId, city, profilePicture);
    }
}
