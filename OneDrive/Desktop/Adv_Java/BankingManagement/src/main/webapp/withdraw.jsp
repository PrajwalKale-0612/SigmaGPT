
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Deposit Money</title>

<style>
	body {
	    font-family: Arial;
	    background-color: #f2f4f7;
	    padding: 30px;
	}
	
	form {
	    width: 350px;
	    margin: 30px auto;
	    padding: 25px;
	    background-color: white;
	    border-radius: 8px;
	    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
	}
	
	h2 {
	    text-align: center;
	    color: #243B55;
	}
	
	label {
	    display: block;
	    margin-top: 15px;
	    margin-bottom: 6px;
	    font-weight: bold;
	}
	
	input {
	    width: 100%;
	    padding: 9px;
	    box-sizing: border-box;
	    border: 1px solid #ccc;
	    border-radius: 4px;
	}
	
	button {
	    width: 100%;
	    padding: 10px;
	    margin-top: 20px;
	    background-color: green;
	    color: white;
	    border: none;
	    border-radius: 4px;
	    cursor: pointer;
	}
	
	
	button:hover {
	    background-color: darkgreen;
	}
	
	a
	{
		padding-top:10px;
		font-size:10px;
		
	}
	a:hover {
	    color: darkred;
	}
</style>
</head>

<body>

<form action="save-withdrawal.jsp" method="post">

    <h2>Withrawal Money</h2>

    <label>Account Number</label>
    <input type="text" name="account_number"
           placeholder="Enter Account Number" required>

    <label>Withdrawal Amount</label>
    <input type="number" name="amount"
           placeholder="Enter Amount"
           min="0.01" step="0.01" required>

    <button type="submit">Withdrawal</button>
    <a href="AdminDashboard.jsp"><i>Back to Dashboard</i></a>

</form>

</body>
</html>
