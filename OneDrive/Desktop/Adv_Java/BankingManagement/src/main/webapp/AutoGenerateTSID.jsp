<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>

<%@ page import="java.util.UUID"%>
<%@ page import="java.time.LocalDate"%>
<%@ page import="java.time.LocalTime"%>
<%@ page import="java.time.format.DateTimeFormatter"%>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%

	String date = LocalDate.now().format(
	    DateTimeFormatter.ofPattern("yyyyMMdd")
	);
	

	String time = LocalTime.now().format(
	    DateTimeFormatter.ofPattern("HHmmss")
	);


	String random = UUID.randomUUID()
	                   .toString()
	                   .substring(0, 6)
	                   .toUpperCase();
	
	String transactionId = "TXN-" + date + "-" + random;
	
	String RefId = "REF-" + time + "-" + random;
%>
</body>
</html>