<%@ page import="java.sql.*" %>
<%@ page import="db.DBConnection" %>

<%
out.println("Trying connection...<br>");

try {
    Connection con = DBConnection.getConnection();

    if(con != null){
        out.println("Database Connected Successfully ");
    } else {
        out.println("Connection is NULL");
    }

} catch(Exception e){
    out.println("ERROR: " + e);
}
%>