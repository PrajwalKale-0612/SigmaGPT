
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Customer</title>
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

    <form action="AddCustomerData.jsp" method="post">

		<label>Full Name</label>
		<input type="text" name="full_name"
		       placeholder="Enter Full Name"
		       pattern="[A-Za-z ]{3,100}"
		       title="Enter name using letters only (minimum 3 characters)"
		       required>
		
		<label>Date of Birth</label>
		<input type="date" name="date_of_birth"
		       max="2008-12-31" required>
		
		<label>Gender</label>
		<select name="gender" required>
		    <option value="">Select Gender</option>
		    <option value="Male">Male</option>
		    <option value="Female">Female</option>
		    <option value="Other">Other</option>
		</select>
		
		<label>Email</label>
		<input type="email" name="email"
		       placeholder="Enter Email"
		       required>
		
		<label>Mobile Number</label>
		<input type="tel" name="mobile"
		       placeholder="Enter 10 Digit Mobile Number"
		       pattern="[6-9][0-9]{9}"
		       maxlength="10"
		       title="Enter a valid 10 digit mobile number"
		       required>
		
		<label>Address</label>
		<textarea name="address" rows="3"
		          placeholder="Enter Address"
		          minlength="5"
		          maxlength="255"
		          required></textarea>
		
		<label>Identity Type</label>
		<select name="identity_type" required>
		    <option value="">Select Identity Type</option>
		    <option value="Aadhaar">Aadhaar</option>
		    <option value="PAN">PAN Card</option>
		    <option value="Passport">Passport</option>
		    <option value="Voter ID">Voter ID</option>
		</select>
		
		<label>Identity Number</label>
		<input type="text" name="identity_number"
		       placeholder="Enter Identity Number"
		       minlength="5"
		       maxlength="20"
		       required>

        <button type="submit">Add Customer</button>

    </form>

</div>

</body>
</html>
