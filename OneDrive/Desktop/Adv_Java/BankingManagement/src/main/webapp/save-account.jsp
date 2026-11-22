<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ include file="db.jsp" %>
<%@ page import="java.util.UUID" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<%
		String accId=request.getParameter("customer_id");
		String aNum=request.getParameter("account_number");
		String aType=request.getParameter("account_type");
		double aBalance=Double.parseDouble(request.getParameter("balance"));
		String aODate=request.getParameter("opening_date");
		
		PreparedStatement ps1=con.prepareStatement("SELECT * FROM Accounts WHERE account_number='"+aNum+"'");
		
		ResultSet rs=ps1.executeQuery();
		
		if(!rs.next())
		{
			if(accId == null || accId.trim().isEmpty() ||
				aNum == null || aNum.trim().isEmpty() ||
				aType == null || aType.trim().isEmpty() ||
				aODate == null || aODate.trim().isEmpty())
			{
				out.println("<script>alert('All fields are required!');</script>");
				return;
			}
			else if(aBalance<0)
			{
				out.println("<script>alert('Balance Never Negative!');</script>");
				return;
			}
			else
			{
				PreparedStatement ps=con.prepareStatement("INSERT INTO Accounts(account_id,account_number,account_type,opening_date,balance,acc_status,customer_id)VALUES(?,?,?,?,?,?,?);");
				
				String Id =UUID.randomUUID().toString();
				
				
				ps.setString(1,Id);
				ps.setString(2,aNum);
				ps.setString(3,aType);
				ps.setDate(4,java.sql.Date.valueOf(aODate));
				ps.setDouble(5,aBalance);
				ps.setString(6,"Active");
				ps.setString(7,accId);
				
				ps.executeUpdate();
				ps.close();
				
				
				out.println("<script>");
				out.println("alert('Add Account Succesfully!');");
				out.println("window.location.href='AdminDashboard.jsp';");
				out.println("</script>");
			}
			
			
		}
		else
		{
			out.println("<script>");
			out.println("alert('Account number is exists Please give other Account Number!');");
			out.println("window.location.href='Addaccount.jsp';");
			out.println("</script>");
		}
		
		rs.close();
		ps1.close();
		con.close();
		
		
	
	%>
	
</body>
</html>