<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@include file="db.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<%
		String username = (String)session.getAttribute("temp");
		
		
		if(username !=null)
		{
			
			PreparedStatement ps=con.prepareStatement("UPDATE AdminData SET a_status='Deactive' WHERE a_name='"+username+"';");
			ps.executeUpdate();
			ps.close();
			session.invalidate();
			response.sendRedirect("index.jsp");
		}
		else
		{
			out.println("<script>");
			out.println("alert('Please cheack Login !');");
			out.println("window.location.href='index.jsp'");
			out.println("</script>");

		}

		
	%>
	
	
</body>
</html>