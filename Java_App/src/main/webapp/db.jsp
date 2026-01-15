<%@ page import="java.sql.*"%>
<%
    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;
    
    // Configurare conexiune
    String dbUrl = "jdbc:mysql://localhost:3306/proiect_magazin";
    String dbUser = "root";
    String dbPass = "parola"; //

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(dbUrl, dbUser, dbPass);
    } catch(Exception e) {
        out.println("<div class='alert alert-danger'>Eroare conexiune DB: " + e.getMessage() + "</div>");
    }
%>

