
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="db.jsp" %>

<%


PreparedStatement ps = con.prepareStatement("SELECT t.transaction_id,c.full_name,a.account_number,a.account_type,t.transaction_type,t.amount,t.transaction_date,t.descriptions,t.reference_number FROM Transactions t JOIN Accounts a ON t.account_id=a.account_id JOIN Customer c ON a.customer_id=c.customer_id ORDER BY t.transaction_date DESC, t.amount DESC;");



ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transaction List</title>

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

<h2>Transaction History</h2>

<a href="AdminDashboard.jsp">Back to Dashboard</a>
<br><br>

<div class="search-box">

    <input type="text" name="search" id="search"
        placeholder="Transaction type"
        >

    <button type="submit">Search</button>
    
</div>

<table id="TransactionTable">

<tr>
    <th>Transaction ID</th>
    <th>Customer Name</th>
    <th>Account Number</th>
    <th>Account Type</th>
    <th>Transaction Type</th>
    <th>Amount</th>
    <th>Transaction Date</th>
    <th>Description</th>
    <th>Reference Number</th>
</tr>

<%

while(rs.next())
{
%>

	<tr>
	    <td><%= rs.getString("transaction_id") %></td>
	    <td><%= rs.getString("full_name") %></td>
	    <td><%= rs.getString("account_number") %></td>
	    <td><%= rs.getString("account_type") %></td>
	    <td><%= rs.getString("transaction_type") %></td>
	    <td><%= rs.getDouble("amount") %></td>
	    <td><%= rs.getDate("transaction_date") %></td>
	    <td><%= rs.getString("descriptions") %></td>
	    <td><%= rs.getString("reference_number") %></td>
	    
	</tr>

<%
}
rs.close();
ps.close();
%>

</table>

<script>
    document.getElementById("search").addEventListener("keyup", function() {

    let value = this.value.toLowerCase();

    let rows = document.querySelectorAll("#TransactionTable tr");

    rows.forEach(function(row, index) {

        if(index == 0) return;

        /*let type = row.cells[3].innerText.toLowerCase();

        row.style.display = type.includes(value) ? "" : "none";*/
        row.style.display = row.innerText.toLowerCase().includes(value) ? "" : "none";
    });

});
    
</script>
</body>
</html>