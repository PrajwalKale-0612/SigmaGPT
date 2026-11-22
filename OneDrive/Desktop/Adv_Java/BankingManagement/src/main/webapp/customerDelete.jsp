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
		
	    
		PreparedStatement ps=con.prepareStatement("DELETE FROM Customer WHERE customer_id='"+id+"'");
		
		ps.executeUpdate();
		
		ps.close();
		con.close();
		
		 out.println("<script>");
	     out.println("alert('Delete Successfully!');");
	   	 out.println("window.location.href='customerList.jsp';");
	     out.println("</script>");
	%>
	
</body>
</html>