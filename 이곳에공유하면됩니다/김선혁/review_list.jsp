<%@page import="com.itwill.shopping.review.Review"%>
<%@page import="java.util.List"%>
<%@page import="com.itwill.shopping.review.ReviewService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%

ReviewService reviewService = new ReviewService();
List<Review> reviewList = reviewService.reviewList();

%>
    
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	 <%
    for(Review review : reviewList) {
%>
    <p><%= review.getRe_name() %> - <%= review.getRe_content() %></p>
<%
    }
%>
	 
		
	
</body>
</html>