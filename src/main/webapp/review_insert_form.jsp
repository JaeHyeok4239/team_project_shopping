<%@page import="com.itwill.shopping.product.Product"%>
<%@page import="com.itwill.shopping.review.Review"%>
<%@page import="com.itwill.shopping.review.ReviewService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
 
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<form action="review_insert_action.jsp"method="post">
	번호 : <input type="hidden" name="re_no"><br>
	이름 : <input type="text" name="re_name"><br>
	내용 : <input type="text" name="re_content"><br>
	별점 : <input type="text" name="re_rating"><br>
	상품 : <input type="text" name="p_no"><br>

	<input type="submit" value="리뷰 등록">

</form>


</body>
</html>