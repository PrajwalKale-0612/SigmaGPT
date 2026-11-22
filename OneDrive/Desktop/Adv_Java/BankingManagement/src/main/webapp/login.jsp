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

	String username=request.getParameter("username");
	String password=request.getParameter("password");

	if(username==null || username.trim().isEmpty() || password==null || password.trim().isEmpty() )
	{
		out.println("<script>");
		out.println("alert('Username and Password Field Check')");
		out.println("window.location.href='AdminLogin.html'");
		out.println("</script>");
	}
	else
	{
		
		
		PreparedStatement ps=con.prepareStatement("UPDATE AdminData SET a_status='Active' WHERE a_name='"+username+"' AND pass_hash='"+password+"';");
		ps.executeUpdate();
		
		PreparedStatement ps1=con.prepareStatement("SELECT * FROM AdminData WHERE a_name='"+username+"' AND pass_hash='"+password+"'");
		
		ResultSet rs=ps1.executeQuery();
		
		
		
		if(rs.next())
		{
			HttpSession hs=request.getSession();
			hs.setAttribute("temp", rs.getString(2));
			hs.setAttribute("temp1", rs.getString(4));
			out.println("<script>");
			out.println("alert('Login Succesfull')");
			out.println("window.location.href='AdminDashboard.jsp'");
			out.println("</script>");	
		}
		else
		{
			out.println("<script>");
			out.println("alert('Login Failed')");
			out.println("window.location.href='AdminLogin.html'");
			out.println("</script>");
		}
		rs.close();
		con.close();
	}
	
%>
</body>
</html>