<%@page import="com.itwill.shopping.review.ReviewService"%>
<%@page import="com.itwill.shopping.product.Product"%>
<%@page import="java.util.List"%>
<%@page import="com.itwill.shopping.product.ProductService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
 <%
 ProductService productService = new ProductService();
 List<Product> productList = productService.productList();
 
 
 ReviewService reviewService = new ReviewService();
 
 
 
    
  %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<%for(Product product : productList){ %>
	<h1><%=reviewService.reviewListByProductNo(product.getP_no()) %></h1>
	<%} %>
		
</body>
</html>