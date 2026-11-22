
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ include file="db.jsp" %>

<%
String username = (String)session.getAttribute("temp");
String status = (String)session.getAttribute("temp1");

if(username == null || status == null)
{
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial;
    background-color: #f4f6f9;
}


.sidebar {
    width: 240px;
    height: 100vh;
    background-color: #1e3a5f;
    position: fixed;
    padding: 20px;
}

.sidebar h2 {
    color: white;
    text-align: center;
    margin-bottom: 30px;
}

.sidebar a {
    display: block;
    color: white;
    text-decoration: none;
    padding: 14px;
    margin: 8px 0;
    border-radius: 5px;
    font-size :10px;
    height:35px;
}

.sidebar a:hover {
    background-color: #345b85;
}


.main {
    margin-left: 240px;
    padding: 25px;
}

.header {
    background-color: white;
    padding: 20px;
    border-radius: 8px;
    margin-bottom: 25px;
}

.header h2 {
    color: #1e3a5f;
}


.cards {
    display: flex;
    gap: 20px;
    flex-wrap: wrap;
}

.card {
    background-color: white;
    padding: 25px;
    width: 220px;
    border-radius: 8px;
    box-shadow: 0 2px 8px #ddd;
}

.card h3 {
    color: #1e3a5f;
    margin-bottom: 10px;
}

.card p {
    color: #555;
}
</style>

</head>

<body>


<% 
	PreparedStatement ps=con.prepareStatement("SELECT COUNT(*) FROM Customer");

	ResultSet rs=ps.executeQuery();
	
	rs.next();
	
	
	PreparedStatement ps1=con.prepareStatement("SELECT COUNT(*) FROM Accounts");

	ResultSet rs1=ps1.executeQuery();
	
	rs1.next();
%>

<div class="sidebar">

    <h2>Banking System</h2>

    <a href="AdminDashboard.jsp">Dashboard</a>

    <a href="addCustomer.jsp">Add Customer</a>

    <a href="customerList.jsp">View Customers</a>

    <a href="Addaccount.jsp">Add Account</a>

    <a href="viewAccount.jsp">View Accounts</a>

    <a href="deposite.jsp">Deposit Money</a>

    <a href="withdraw.jsp">Withdraw Money</a>

    <a href="TransactionHistory.jsp">Transaction History</a>

    <a href="logout.jsp">Logout</a>

</div>


<div class="main">

    <div class="header">
        <h2>Welcome, <%= username %> <i style='color:green; font-size:15px'><%=status %></i></h2>
        <p>Admin Dashboard</p>
    </div>

    <div class="cards">

        <div class="card">
            <h3>Total Customers</h3>
            <p><%=rs.getInt(1)%></p>
        </div>

        <div class="card">
            <h3>Total Accounts</h3>
            <p><%=rs1.getInt(1)%></p>
        </div>

        <div class="card">
            <h3>Deposit</h3>
            <p>Deposit customer money</p>
        </div>

        <div class="card">
            <h3>Withdraw</h3>
            <p>Withdraw customer money</p>
        </div>

    </div>

</div>

</body>
</html>
