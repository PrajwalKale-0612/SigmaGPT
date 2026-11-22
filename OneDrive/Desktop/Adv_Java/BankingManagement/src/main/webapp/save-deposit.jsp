<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@include file="db.jsp" %>
<%@include file="AutoGenerateTSID.jsp" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<%
		String acNum=request.getParameter("account_number");
		double bal=Double.parseDouble(request.getParameter("amount"));
		
		if(bal<=0)
		{
			out.println("<script>alert('Balance Never Negative or Zero!');</script>");
			return;
		}
		else
		{
			PreparedStatement ps=con.prepareStatement("SELECT * FROM Accounts WHERE account_number='"+acNum+"'AND acc_status='Active'");
			ResultSet rs=ps.executeQuery();
			
			if(!rs.next())
			{
				out.println("<script>");
				out.println("alert('Either Account Number is wrong or Account Status is Deactive!');");
				out.println("window.location.href='viewAccount.jsp';");
				out.println("</script>");
			}
			else
			{
				con.setAutoCommit(false);
				try
				{
					
					PreparedStatement ps1=con.prepareStatement("UPDATE Accounts SET balance=? WHERE account_number=?");
					
					
					double updateBal=bal+rs.getDouble("balance");
					ps1.setDouble(1,updateBal);
					ps1.setString(2,acNum);
					ps1.executeUpdate();
					
					ps1.close();
					
					PreparedStatement ps2=con.prepareStatement("INSERT INTO Transactions(transaction_id,account_id,transaction_type,amount,transaction_date,descriptions,reference_number)VALUES(?,?,?,?,?,?,?);");
					
					String descp=bal+" Cash deposited in  Account Number : "+rs.getString("account_number");
					
					ps2.setString(1,transactionId);
					ps2.setString(2,rs.getString("account_id"));
					ps2.setString(3,"Deposit");
					ps2.setDouble(4,bal);
					ps2.setDate(5,java.sql.Date.valueOf(LocalDate.now()));
					ps2.setString(6,descp);
					ps2.setString(7,RefId);
					ps2.executeUpdate();
					
					con.commit();
					
					
					out.println("<script>");
					out.println("alert('Balance Successfully Upadate ! ');");
					out.println("window.location.href='viewAccount.jsp';");
					out.println("</script>");
				}
				catch(Exception e)
				{
					 con.rollback();
					 out.println("Deposit Failed!");
					e.printStackTrace();
				}
				finally 
				{

				    con.setAutoCommit(true);
				}
			}
			ps.close();
			con.close();
			rs.close();
		}
		
		
	
	%>
</body>
</html>