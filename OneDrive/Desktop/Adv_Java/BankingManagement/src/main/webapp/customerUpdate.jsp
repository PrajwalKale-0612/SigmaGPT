<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@include file="db.jsp"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
		String id=request.getParameter("id");
		PreparedStatement ps=con.prepareStatement("SELECT * FROM Customer WHERE customer_id=?");
		
		ps.setString(1,id);
		
		ResultSet rs=ps.executeQuery();
		
		rs.next();
		
%>

<style>
	* 
	{
    	box-sizing: border-box;
    }

   html, body 
   {
    width: 100%;
    height: 100%;
    margin: 0;
    padding: 0;
    overflow: hidden !important;
   }

h2
{
	text-align:center;
}
body {
    font-family: Arial;
    background-color: #f2f2f2;
    font-size: 11px;
}

.form-box {
    width: 450px;
    margin: 5px auto;
    padding: 10px;
    background-color: white;
    font-size: 10px;
}

label {
    display: block;
    margin-top: 4px;
    font-size: 10px;
}

input, select, textarea {
    width: 100%;
    padding: 4px;
    margin-top: 2px;
    font-size: 10px;
}

button {
    width: 100%;
    padding: 6px;
    margin-top: 8px;
}

button:hover {
    background-color: #345b85;
}
</style>

</head>

<body>

<div class="form-box">

    <h2>Add Customer</h2>

    <form action="CustomerUpdateData.jsp?id=<%=rs.getString(1) %>" method="post">

		<label>Full Name</label>
		<input type="text" name="full_name"
		       placeholder="Enter Full Name"
		       pattern="[A-Za-z ]{3,100}" value="<%=rs.getString(2)%>" required>
		
		<label>Date of Birth</label>
		<input type="date" name="date_of_birth"
		       max="2008-12-31" value="<%=rs.getString(3)%>" required>
		
		<label>Gender</label>
		<select name="gender" required>
		    <option value="">Select Gender</option>
		    <option value="Male" <%=rs.getString(4).equals("Male") ? "selected" : "" %>> Male</option>
		    <option value="Female" <%=rs.getString(4).equals("Female")?"selected" : ""%>>Female</option>
		    <option value="Other" <%=rs.getString(4).equals("Other")?"selected":"" %>>Other</option>
		</select>
		
		<label>Email</label>
		<input type="email" name="email"
		       placeholder="Enter Email" value="<%=rs.getString(5)%>"
		       required>
		
		<label>Mobile Number</label>
		<input type="tel" name="mobile"
		       placeholder="Enter 10 Digit Mobile Number"
		       pattern="[6-9][0-9]{9}"
		       maxlength="10"
		       value="<%=rs.getString(6) %>"
		       required>
		
		<label>Address</label>
		<textarea name="address" rows="3"
		          placeholder="Enter Address"
		          
		          minlength="5"
		          maxlength="255"
		          required><%=rs.getString(7) %></textarea>
		
		<label>Identity Type</label>
		<select name="identity_type" required>
		    <option value="">Select Identity Type</option>
		    <option value="Aadhaar" <%=rs.getString(8).equals("Aadhaar")?"selected":"" %>>Aadhaar</option>
		    <option value="PAN" <%=rs.getString(8).equals("PAN")?"selected":"" %>>PAN Card</option>
		    <option value="Passport" <%=rs.getString(8).equals("Passport")?"selected":""%>>Passport</option>
		    <option value="Voter ID" <%=rs.getString(8).equals("Voter ID")?"selected":"" %>>Voter ID</option>
		</select>
		
		<label>Identity Number</label>
		<input type="text" name="identity_number"
		       placeholder="Enter Identity Number"
		       value="<%=rs.getString(9) %>"
		       minlength="5"
		       maxlength="20"
		       required>

        <button type="submit">Update Customer</button>

    </form>

</div>

</body>
</html>
	
	
</body>
</html>