<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@include file="db.jsp" %>
<%@ page import="java.time.LocalDateTime" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<%
		String id=request.getParameter("id");
		String name=request.getParameter("full_name");
	
	    String dob=request.getParameter("date_of_birth");
	    
	    String gender=request.getParameter("gender");
	    
	    String email=request.getParameter("email");
	    
	    String mob=request.getParameter("mobile");
	    
	    String address=request.getParameter("address");
	    
	    String IdType=request.getParameter("identity_type");
	    
	    String IdNum=request.getParameter("identity_number");
	    
		PreparedStatement ps=con.prepareStatement("UPDATE Customer SET customer_id=? ,full_name=?,date_of_birth=?,gender=?,email=?,mobile=?,address=?,identity_type=?,identity_number=?, updated_at=? WHERE customer_id=?;");
		
		
		ps.setString(1,id);
		ps.setString(2,name);
		ps.setString(3,dob);
		ps.setString(4,gender);
		ps.setString(5,email);
		ps.setString(6,mob);
		ps.setString(7,address);
		ps.setString(8,IdType);
		ps.setString(9,IdNum);
		ps.setTimestamp(10, java.sql.Timestamp.valueOf(LocalDateTime.now()));
		ps.setString(11,id);
		
		ps.executeUpdate();
		
		ps.close();
		con.close();
		
		 out.println("<script>");
	     out.println("alert('Update Successfully!');");
	   	 out.println("window.location.href='customerList.jsp';");
	     out.println("</script>");
	%>
	
</body>
</html>