
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="db.jsp" %>

<%


PreparedStatement ps = con.prepareStatement(
    "SELECT a.account_id,a.account_number,a.account_type,a.opening_date,a.balance,a.acc_status,c.customer_id,c.full_name FROM Accounts a LEFT JOIN Customer c ON a.customer_id=c.customer_id"
);



ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Account List</title>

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

<h2>Account List</h2>

<a href="AdminDashboard.jsp">Back to Dashboard</a>
<br><br>

<div class="search-box">

    <input type="text" name="search" id="search"
        placeholder="Search Account Number"
        >

    <button type="submit">Search</button>
    
</div>

<table id="AccountTable">

<tr>
    <th>Account Id</th>
    <th>Account Number</th>
    <th>Customer Id</th>
    <th>Customer Name</th>
    <th>Account Type</th>
    <th>Open Date</th>
    <th>Balance</th>
    <th>Account Status</th>
    <th>View Transactions</th>
</tr>

<%

while(rs.next())
{
%>

<tr>
    <td><%= rs.getString("account_id") %></td>
    <td><%= rs.getString("account_number") %></td>
    <td><%= rs.getString("customer_id") %></td>
    <td><%= rs.getString("full_name") %></td>
    <td><%= rs.getString("account_type") %></td>
    <td><%= rs.getDate("opening_date") %></td>
    <td><%= rs.getDouble("balance") %></td>
    <td style='color:green; font-size:15px'><i><%= rs.getString("acc_status") %></i></td>
    <td><a href="AccountTransaction.jsp?id=<%=rs.getString("account_id")%>">Transactions</a></td>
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

    let rows = document.querySelectorAll("#AccountTable tr");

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
