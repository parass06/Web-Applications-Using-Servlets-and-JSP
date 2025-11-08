<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>User List</title>
</head>
<body>
<h2>Users in Database</h2>
<table border="1">
    <tr><th>Name</th><th>Email</th></tr>
    <%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/userdb", "root", "YOUR_PASSWORD"
            );
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT name, email FROM users");
            while(rs.next()) {
                out.println("<tr><td>" + rs.getString(1) + "</td><td>" + rs.getString(2) + "</td></tr>");
            }
            rs.close(); st.close(); con.close();
        } catch(Exception e) {
            out.println("<tr><td colspan='2'>Error: " + e.getMessage() + "</td></tr>");
        }
    %>
</table>
<a href="input.jsp">Add New User</a>
</body>
</html>
