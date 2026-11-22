<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@include file="db.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<style>
	body 
	{
	    font-family: Arial, sans-serif;
	    background-color: #f2f4f7;
	    margin: 0;
	    padding: 30px;
	    overflow-y : hidden !important;
	}
	
	form 
	{
	    width: 350px;
	    margin: 30px auto;
	    padding: 25px;
	    background-color: white;
	    border-radius: 8px;
	    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
	}
	
	label 
	{
	    display: block;
	    margin-top: 15px;
	    margin-bottom: 6px;
	    font-size: 14px;
	    font-weight: bold;
	}
	
	input, select 
	{
	    width: 100%;
	    padding: 9px;
	    box-sizing: border-box;
	    border: 1px solid #ccc;
	    border-radius: 4px;
	    font-size: 14px;
	}
	
	
	button 
	{
	    width: 100%;
	    padding: 10px;
	    margin-top: 20px;
	    background-color: #007bff;
	    color: white;
	    border: none;
	    border-radius: 4px;
	    font-size: 15px;
	    cursor: pointer;
	}
	
	button:hover 
	{
	    background-color: #0056b3;
	}

</style>
<body>

	<% 
		String customerId=request.getParameter("id");
		PreparedStatement ps=con.prepareStatement("SELECT * FROM Customer WHERE customer_id='"+customerId+"';");
		ResultSet rs=ps.executeQuery();
		
		if(!rs.next())
		{
			
			out.println("<script>");
			out.println("alert('Customer not exists in Database That's why it can't create account in Bank !');");
			out.println("window.location.href='AdminDashboard.jsp';");
			out.println("</script>");
		}
	%>
	<form action="save-account.jsp" method="post">

    <input type="hidden" name="customer_id"
           value="<%= customerId %>">

    <label>Account Number</label>
    <input type="text" name="account_number"
           required>

    <label>Account Type</label>
    <select name="account_type" required>
        <option value="">Select Account Type</option>
        <option value="Savings">Savings</option>
        <option value="Current">Current</option>
    </select>

    <label>Initial Balance</label>
    <input type="number" name="balance"
           min="0" step="0.01" required>

    <label>Opening Date</label>
    <input type="date" name="opening_date"
           required>

    <button type="submit">Create Account</button>

	</form>


</body>
</html>