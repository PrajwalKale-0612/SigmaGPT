
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="db.jsp" %>

<%


PreparedStatement ps = con.prepareStatement(
    "SELECT * FROM Customer"
);



ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Customer List</title>

<style>
*
{
	margin:0px;
	padding:0px;
}

h2
{
	text-align : center;
	color:blue;
}

body {
    margin: 0;
    padding: 10px;
    overflow: hidden;
}

table {
    width: 100%;
    table-layout: fixed;
    border-collapse: collapse;
}

th, td {
    padding: 6px 3px;
    border: 1px solid black;
    text-align: center;
    font-size: 10px;
    overflow-wrap: anywhere;
}

th {
    background-color: #243B55;
    color: white;
}

td {
    background-color: #EAF2F8;
    color: #263238;
}



.search-box 
{
    display: flex;
    width: 400px;
   	margin-bottom:10px;
    gap: 5px;
}

.search-box input 
{
    flex: 1;
    width: auto;
    padding: 8px;
}

.search-box button {
    width: 80px;
    margin-top: 0;
    background-color: green;
    border-radius:5px;
}

button:hover {
    background-color: #365b80;
    border:none;
}
</style>
</head>

<body>

<div class="container">

<h2>Customer List</h2>

<a href="AdminDashboard.jsp">Back to Dashboard</a>
<br><br>

<div class="search-box">

    <input type="text" name="search" id="search"
        placeholder="Search Name, Email or Mobile"
        >

    <button type="submit">Search</button>
    
</div>

<table id="customerTable">

<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Date Of Birth</th>
    <th>Gender</th>
    <th>Email</th>
    <th>Mobile</th>
    <th>Address</th>
    <th>Identity Type</th>
    <th>Identity Number</th>
    <th>Create Date/Time</th>
    <th>Action</th>
</tr>

<%

while(rs.next())
{
%>

<tr>
    <td><%= rs.getString("customer_id") %></td>
    <td><%= rs.getString("full_name") %></td>
    <td><%= rs.getDate("date_of_birth") %></td>
    <td><%= rs.getString("gender") %></td>
    <td><%= rs.getString("email") %></td>
    <td><%= rs.getString("mobile") %></td>
    <td><%= rs.getString("address") %></td>
    <td><%= rs.getString("identity_type") %></td>
    <td><%= rs.getString("identity_number") %></td>
    <td><%= rs.getString("created_at") %></td>
    <td>
    	<a href="http://localhost:3322/BankingManagement/customerUpdate.jsp?id=<%=rs.getString("customer_id")%>">Edit</a>
    	<a href="http://localhost:3322/BankingManagement/customerDelete.jsp?id=<%=rs.getString("customer_id")%>">Delete</a>
    </td>
</tr>

<%
}
rs.close();
ps.close();
%>

</table>

</div>

<script>
    document.getElementById("search").addEventListener("keyup", function() {

    let value = this.value.toLowerCase();

    let rows = document.querySelectorAll("#customerTable tr");

    rows.forEach(function(row, index) {

        if(index == 0) return;

        row.style.display = row.innerText.toLowerCase().includes(value)
            ? ""
            : "none";
    });

});
    
</script>
</body>
</html>
