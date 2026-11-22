<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 
<%@include file="db.jsp"%>
<%@page import="java.util.UUID" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
	String name=request.getParameter("full_name");

    String dob=request.getParameter("date_of_birth");
    
    String gender=request.getParameter("gender");
    
    String email=request.getParameter("email");
    
    String mob=request.getParameter("mobile");
    
    String address=request.getParameter("address");
    
    String IdType=request.getParameter("identity_type");
    
    String IdNum=request.getParameter("identity_number");
    

    
    
    if(name == null || name.trim().isEmpty() || dob == null || dob.trim().isEmpty() ||
       gender == null || gender.trim().isEmpty() ||email == null || email.trim().isEmpty() ||
	   mob == null || mob.trim().isEmpty() || address == null || address.trim().isEmpty() ||
       IdType == null || IdType.trim().isEmpty() ||IdNum == null || IdNum.trim().isEmpty())
    {
    		    out.println("<script>");
    		    out.println("alert('All Fields Are Required');");
    		    out.println("window.location.href='addCustomer.jsp';");
    		    out.println("</script>");
    }
    else if(!name.matches("[A-Za-z ]{0,300}")) 
    {
    	 out.println("<script>alert('Enter Valid Name');");
    	 out.println("window.location.href='addCustomer.jsp';</script>");
    }
    
    else if(!email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9+_.-]+$")) 
    {
    	 out.println("<script>alert('Enter Valid Email');");
    	 out.println("window.location.href='addCustomer.jsp';</script>");
    }
    else if(!mob.matches("[6-9][0-9]{9}"))
    {
    	out.println("<script>alert('Enter Valid Mobile Number');");
        out.println("window.location.href='addCustomer.jsp';</script>");
    }
    else if(address.trim().length()<5)
    {
    	 out.println("<script>alert('Address Must Be At Least 5 Characters');");
    	 out.println("window.location.href='addCustomer.jsp';</script>");
    }
    
    else if(IdNum.trim().length()<5 || IdNum.trim().length()>20)
    {
    	 out.println("<script>alert('Enter Valid Identity Number');");
    	 out.println("window.location.href='addCustomer.jsp'</script>");
    }
    else
    {
    	PreparedStatement ps = con.prepareStatement("INSERT INTO Customer(customer_id,full_name,date_of_birth,gender,email,mobile,address,identity_type,identity_number) VALUES(?,?,?,?,?,?,?,?,?)");

    		String id=UUID.randomUUID().toString();
    		ps.setString(1, id);
    		ps.setString(2, name);
    		ps.setString(3, dob);
    		ps.setString(4, gender);
    		ps.setString(5, email);
    		ps.setString(6, mob);
    		ps.setString(7, address);
    		ps.setString(8, IdType);
    		ps.setString(9, IdNum);

        ps.executeUpdate();
        out.println("<script>");
        out.println("alert('Add Successfully!');");
        out.println("window.location.href='AdminDashboard.jsp';");
        out.println("</script>");
    }
    
    
    
    
    
	
 %>
</body>
</html>