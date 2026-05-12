<%@ page import="java.sql.*" %>
<%@ page import="db.DBConnection" %>

<%
int id = Integer.parseInt(request.getParameter("id"));

String newStatus = request.getParameter("status");

if(newStatus != null){

    Connection con = DBConnection.getConnection();
    PreparedStatement ps = con.prepareStatement(
        "UPDATE complaints SET status=? WHERE complaint_id=?"
    );

    ps.setString(1, newStatus);
    ps.setInt(2, id);

    ps.executeUpdate();

    response.sendRedirect("manageComplaints.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Update Status</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<div class="container mt-5">
    <div class="card p-4 shadow">

        <h3 class="text-center">Update Status</h3>

        <form method="post">

            <select name="status" class="form-control mb-3">
                <option>Pending</option>
                <option>In Progress</option>
                <option>Resolved</option>
            </select>

            <button type="submit" class="btn btn-success">Update</button>

        </form>

    </div>
</div>

</body>
</html>