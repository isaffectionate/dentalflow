<%
    // Pastikan nama atribut session sama dengan yang diset di LoginServlet
    boolean isLoggedIn = (session != null && session.getAttribute("isLoggedIn") != null) ? 
                         (Boolean) session.getAttribute("isLoggedIn") : false;

    int userId = (session.getAttribute("user_id") != null) ? (Integer) session.getAttribute("user_id") : 0;
    String email = (session.getAttribute("email") != null) ? (String) session.getAttribute("email") : "";
    String fullName = (session.getAttribute("full_name") != null) ? (String) session.getAttribute("full_name") : "Guest";
    int roleId = (session.getAttribute("role_id") != null) ? (Integer) session.getAttribute("role_id") : 0;
    String roleName = (session.getAttribute("role_name") != null) ? (String) session.getAttribute("role_name") : "Guest";
    String gender = (session.getAttribute("gender") != null) ? (String) session.getAttribute("gender") : "-";
%>