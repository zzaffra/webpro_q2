<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%!
    // Declare LoadClasses for use in this JSP
    private Object callLoadClasses(String method, Class<?>[] paramTypes, Object[] params) throws Exception {
        Class<?> loadClassesClass = Class.forName("LoadClasses");
        java.lang.reflect.Method m = loadClassesClass.getMethod(method, paramTypes);
        return m.invoke(null, params);
    }
%>
<%
    Integer userId = (Integer) session.getAttribute("userId");
    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String success = null;
    String error = null;
    
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String action = request.getParameter("action");
        
        try {
            if ("create".equals(action)) {
                String title = request.getParameter("title");
                String date = request.getParameter("date");
                String startTime = request.getParameter("startTime");
                String endTime = request.getParameter("endTime");
                String description = request.getParameter("description");
                String category = request.getParameter("category");
                String color = request.getParameter("color");
                
                if (title != null && !title.isEmpty()) {
                    callLoadClasses("createSchedule", 
                        new Class[]{int.class, String.class, String.class, String.class, String.class, String.class, String.class, String.class}, 
                        new Object[]{userId, title, date, startTime, endTime, description, category, color});
                    success = "Schedule created successfully!";
                }
            } else if ("update".equals(action)) {
                int scheduleId = Integer.parseInt(request.getParameter("scheduleId"));
                String title = request.getParameter("title");
                String date = request.getParameter("date");
                String startTime = request.getParameter("startTime");
                String endTime = request.getParameter("endTime");
                String description = request.getParameter("description");
                String category = request.getParameter("category");
                String color = request.getParameter("color");
                
                Boolean result = (Boolean) callLoadClasses("updateSchedule", 
                    new Class[]{int.class, String.class, String.class, String.class, String.class, String.class, String.class, String.class}, 
                    new Object[]{scheduleId, title, date, startTime, endTime, description, category, color});
                
                if (result) {
                    success = "Schedule updated successfully!";
                } else {
                    error = "Failed to update schedule";
                }
            } else if ("delete".equals(action)) {
                int scheduleId = Integer.parseInt(request.getParameter("scheduleId"));
                
                Boolean result = (Boolean) callLoadClasses("deleteSchedule", 
                    new Class[]{int.class}, 
                    new Object[]{scheduleId});
                
                if (result) {
                    success = "Schedule deleted successfully!";
                } else {
                    error = "Failed to delete schedule";
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            error = "Error: " + e.getMessage();
        }
    }
    
    java.util.List<?> schedules = (java.util.List<?>) callLoadClasses("getSchedulesByUserId", 
        new Class[]{int.class}, new Object[]{userId});
    
    String editId = request.getParameter("edit");
    Object editSchedule = null;
    if (editId != null) {
        editSchedule = callLoadClasses("getScheduleById", 
            new Class[]{int.class}, new Object[]{Integer.parseInt(editId)});
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Schedules - MelodySchedule</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <nav class="navbar">
            <div class="navbar-brand">MelodySchedule</div>
            <ul class="navbar-menu">
                <li><a href="dashboard.jsp">Dashboard</a></li>
                <li><a href="playlists.jsp">Playlists</a></li>
                <li><a href="schedules.jsp">Schedules</a></li>
                <li><a href="profile.jsp">Profile</a></li>
                <li><a href="logout.jsp">Logout</a></li>
            </ul>
        </nav>
        
        <% if (success != null) { %>
            <div class="alert alert-success"><%= success %></div>
        <% } %>
        
        <% if (error != null) { %>
            <div class="alert alert-error"><%= error %></div>
        <% } %>
        
        <div class="grid grid-2">
            <div class="card">
                <h2 class="card-header">
                    <%= editSchedule != null ? "Edit Schedule" : "Create New Schedule" %>
                </h2>
                
                <form method="POST" action="schedules.jsp">
                    <input type="hidden" name="action" value="<%= editSchedule != null ? "update" : "create" %>">
                    <% if (editSchedule != null) { %>
                        <% try { Object scheduleId = callLoadClasses("getScheduleId", new Class[]{Object.class}, new Object[]{editSchedule}); %>
                        <input type="hidden" name="scheduleId" value="<%= scheduleId %>">
                        <% } catch(Exception e) {} %>
                    <% } %>
                    
                    <div class="form-group">
                        <label class="form-label">Title</label>
                        <input type="text" name="title" class="form-control" 
                               placeholder="e.g., Team Meeting" 
                               value="<% if (editSchedule != null) { try { Object title = callLoadClasses("getScheduleTitle", new Class[]{Object.class}, new Object[]{editSchedule}); out.print(title); } catch(Exception e){} } %>" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Date</label>
                        <input type="date" name="date" class="form-control" 
                               value="<% if (editSchedule != null) { try { Object date = callLoadClasses("getScheduleDate", new Class[]{Object.class}, new Object[]{editSchedule}); out.print(date); } catch(Exception e){ out.print(java.time.LocalDate.now().toString()); } } else { out.print(java.time.LocalDate.now().toString()); } %>" required>
                    </div>
                    
                    <div class="grid grid-2">
                        <div class="form-group">
                            <label class="form-label">Start Time</label>
                            <input type="time" name="startTime" class="form-control" 
                                   value="<% if (editSchedule != null) { try { Object st = callLoadClasses("getScheduleStartTime", new Class[]{Object.class}, new Object[]{editSchedule}); out.print(st); } catch(Exception e){} } %>" required>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">End Time</label>
                            <input type="time" name="endTime" class="form-control" 
                                   value="<% if (editSchedule != null) { try { Object et = callLoadClasses("getScheduleEndTime", new Class[]{Object.class}, new Object[]{editSchedule}); out.print(et); } catch(Exception e){} } %>" required>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Description</label>
                        <textarea name="description" class="form-control" 
                                  placeholder="Add details about this schedule..." 
                                  rows="3"><% if (editSchedule != null) { try { Object desc = callLoadClasses("getScheduleDescription", new Class[]{Object.class}, new Object[]{editSchedule}); out.print(desc); } catch(Exception e){} } %></textarea>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Category</label>
                        <select name="category" class="form-control" required>
                            <% String selectedCategory = ""; if (editSchedule != null) { try { Object cat = callLoadClasses("getScheduleCategory", new Class[]{Object.class}, new Object[]{editSchedule}); selectedCategory = cat.toString(); } catch(Exception e){} } %>
                            <option value="Work" <%= "Work".equals(selectedCategory) ? "selected" : "" %>>Work</option>
                            <option value="Personal" <%= "Personal".equals(selectedCategory) ? "selected" : "" %>>Personal</option>
                            <option value="Health" <%= "Health".equals(selectedCategory) ? "selected" : "" %>>Health</option>
                            <option value="Study" <%= "Study".equals(selectedCategory) ? "selected" : "" %>>Study</option>
                            <option value="Social" <%= "Social".equals(selectedCategory) ? "selected" : "" %>>Social</option>
                            <option value="Other" <%= "Other".equals(selectedCategory) ? "selected" : "" %>>Other</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Color</label>
                        <div style="display: grid; grid-template-columns: repeat(6, 1fr); gap: 10px;">
                            <% String selectedColor = ""; if (editSchedule != null) { try { Object col = callLoadClasses("getScheduleColor", new Class[]{Object.class}, new Object[]{editSchedule}); selectedColor = col.toString(); } catch(Exception e){} } %>
                            <label style="cursor: pointer;">
                                <input type="radio" name="color" value="#FF6B6B" 
                                       <%= "#FF6B6B".equals(selectedColor) ? "checked" : "" %> 
                                       style="display: none;" required>
                                <div style="width: 40px; height: 40px; background: #FF6B6B; border-radius: 10px; border: 3px solid transparent;" 
                                     onmouseover="this.style.borderColor='#2D3436'" onmouseout="this.style.borderColor='transparent'"></div>
                            </label>
                            <label style="cursor: pointer;">
                                <input type="radio" name="color" value="#4ECDC4" 
                                       <%= "#4ECDC4".equals(selectedColor) ? "checked" : "" %> 
                                       style="display: none;">
                                <div style="width: 40px; height: 40px; background: #4ECDC4; border-radius: 10px; border: 3px solid transparent;" 
                                     onmouseover="this.style.borderColor='#2D3436'" onmouseout="this.style.borderColor='transparent'"></div>
                            </label>
                            <label style="cursor: pointer;">
                                <input type="radio" name="color" value="#6C5CE7" 
                                       <%= "#6C5CE7".equals(selectedColor) ? "checked" : "" %> 
                                       style="display: none;">
                                <div style="width: 40px; height: 40px; background: #6C5CE7; border-radius: 10px; border: 3px solid transparent;" 
                                     onmouseover="this.style.borderColor='#2D3436'" onmouseout="this.style.borderColor='transparent'"></div>
                            </label>
                            <label style="cursor: pointer;">
                                <input type="radio" name="color" value="#FD79A8" 
                                       <%= "#FD79A8".equals(selectedColor) ? "checked" : "" %> 
                                       style="display: none;">
                                <div style="width: 40px; height: 40px; background: #FD79A8; border-radius: 10px; border: 3px solid transparent;" 
                                     onmouseover="this.style.borderColor='#2D3436'" onmouseout="this.style.borderColor='transparent'"></div>
                            </label>
                            <label style="cursor: pointer;">
                                <input type="radio" name="color" value="#00B894" 
                                       <%= "#00B894".equals(selectedColor) ? "checked" : "" %> 
                                       style="display: none;">
                                <div style="width: 40px; height: 40px; background: #00B894; border-radius: 10px; border: 3px solid transparent;" 
                                     onmouseover="this.style.borderColor='#2D3436'" onmouseout="this.style.borderColor='transparent'"></div>
                            </label>
                            <label style="cursor: pointer;">
                                <input type="radio" name="color" value="#FDCB6E" 
                                       <%= "#FDCB6E".equals(selectedColor) ? "checked" : "" %> 
                                       style="display: none;">
                                <div style="width: 40px; height: 40px; background: #FDCB6E; border-radius: 10px; border: 3px solid transparent;" 
                                     onmouseover="this.style.borderColor='#2D3436'" onmouseout="this.style.borderColor='transparent'"></div>
                            </label>
                        </div>
                    </div>
                    
                    <div class="btn-group">
                        <button type="submit" class="btn btn-primary">
                            <%= editSchedule != null ? "Update Schedule" : "Create Schedule" %>
                        </button>
                        <% if (editSchedule != null) { %>
                            <a href="schedules.jsp" class="btn btn-secondary">Cancel</a>
                        <% } %>
                    </div>
                </form>
            </div>
            
            <div class="card">
                <h2 class="card-header">My Schedules (<%= schedules.size() %>)</h2>
                
                <% if (schedules == null || schedules.isEmpty()) { %>
                    <div class="empty-state">
                        <div class="empty-state-icon">📅</div>
                        <div class="empty-state-text">No schedules yet</div>
                        <p>Create your first schedule to organize your day!</p>
                    </div>
                <% } else { %>
                    <% for (Object schedule : schedules) { 
                        try {
                            Object scheduleTitle = callLoadClasses("getScheduleTitle", new Class[]{Object.class}, new Object[]{schedule});
                            Object scheduleDate = callLoadClasses("getScheduleDate", new Class[]{Object.class}, new Object[]{schedule});
                            Object scheduleStartTime = callLoadClasses("getScheduleStartTime", new Class[]{Object.class}, new Object[]{schedule});
                            Object scheduleEndTime = callLoadClasses("getScheduleEndTime", new Class[]{Object.class}, new Object[]{schedule});
                            Object scheduleDescription = callLoadClasses("getScheduleDescription", new Class[]{Object.class}, new Object[]{schedule});
                            Object scheduleCategory = callLoadClasses("getScheduleCategory", new Class[]{Object.class}, new Object[]{schedule});
                            Object scheduleColor = callLoadClasses("getScheduleColor", new Class[]{Object.class}, new Object[]{schedule});
                            Object scheduleId = callLoadClasses("getScheduleId", new Class[]{Object.class}, new Object[]{schedule});
                    %>
                        <div class="schedule-item" style="border-left-color: <%= scheduleColor %>;">
                            <div class="schedule-header">
                                <div>
                                    <div class="schedule-title"><%= scheduleTitle %></div>
                                    <div style="color: #95A5A6; font-size: 14px; margin-top: 5px;">
                                        📅 <%= scheduleDate %>
                                    </div>
                                </div>
                                <div class="schedule-time">
                                    <%= scheduleStartTime %> - <%= scheduleEndTime %>
                                </div>
                            </div>
                            <div class="schedule-description"><%= scheduleDescription %></div>
                            <div style="display: flex; justify-content: space-between; align-items: center; margin-top: 15px;">
                                <span class="schedule-category" style="background: <%= scheduleColor %>;">
                                    <%= scheduleCategory %>
                                </span>
                                <div class="btn-group">
                                    <a href="schedules.jsp?edit=<%= scheduleId %>" class="btn btn-secondary btn-small">
                                        Edit
                                    </a>
                                    <form method="POST" action="schedules.jsp" style="display: inline;" 
                                          onsubmit="return confirm('Delete this schedule?');">
                                        <input type="hidden" name="action" value="delete">
                                        <input type="hidden" name="scheduleId" value="<%= scheduleId %>">
                                        <button type="submit" class="btn btn-danger btn-small">Delete</button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    <% 
                        } catch(Exception e) { 
                            out.println("Error loading schedule: " + e.getMessage());
                        }
                    } %>
                <% } %>
            </div>
        </div>
    </div>
    
    <script src="js/script.js"></script>
    <script>
        // Add visual feedback for color selection
        document.querySelectorAll('input[name="color"]').forEach(radio => {
            radio.addEventListener('change', function() {
                document.querySelectorAll('input[name="color"]').forEach(r => {
                    r.nextElementSibling.style.borderColor = 'transparent';
                    r.nextElementSibling.style.transform = 'scale(1)';
                });
                this.nextElementSibling.style.borderColor = '#2D3436';
                this.nextElementSibling.style.transform = 'scale(1.1)';
            });
            if (radio.checked) {
                radio.nextElementSibling.style.borderColor = '#2D3436';
                radio.nextElementSibling.style.transform = 'scale(1.1)';
            }
        });
    </script>
</body>
</html>
