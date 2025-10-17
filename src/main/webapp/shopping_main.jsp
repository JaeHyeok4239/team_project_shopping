<%@page import="java.util.List"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="com.itwill.shopping.product.Product"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.itwill.shopping.product.ProductService"%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
ProductService productService = new ProductService();
List<Product> productList = productService.productList();

%>
<!DOCTYPE html>
<html lang="ko">

<head>
    <meta charset="UTF-8">
    <title>Sony Store - 메인</title>
    <link rel="stylesheet" href="css/main.css">
</head>
<body>

<jsp:include page="header.jsp" />

<section class="main-banner">
    <div class="main-banner-content">
        <h1>Experience Innovation</h1>
        <p>최신 Sony 제품으로 당신의 일상을 특별하게 만들어보세요.</p>
        <button class="btn-primary" onclick="location.href='#'">지금 쇼핑하기</button>
    </div>
</section>

<section class="categories">
    <div class="category-card" onclick="location.href='product_list.jsp?Cg_no=2'">
        <img src="images/헤드셋2.png" alt="헤드폰">
        <h3>헤드폰 & 이어폰</h3>
    </div>
    <div class="category-card" onclick="location.href='product_list.jsp?Cg_no=3'">
        <img src="images/카메라2.png" alt="카메라">
        <h3>카메라 & 액세서리</h3>
    </div>
    <div class="category-card" onclick="location.href='product_list.jsp?Cg_no=4'">
        <img src="images/TV2.png" alt="TV">
        <h3>오디오</h3>
    </div>
</section>

<section class="products-section">
    <h2>인기 상품</h2>
    
    <div class="product-list">
    <%
		for (int i=0;i<productList.size();i++) {
		Product product=productList.get(i);
	%>
        <div class="product-card" onclick="location.href='product_detail.jsp?p_no=<%=product.getP_no()%>'">
            <img src="images/<%=product.getP_image()%>" alt="WH-1000XM4">
            <div class="product-info">
                <div class="product-title"><%=product.getP_name()%></div>
                <div class="product-price">₩ <%=new DecimalFormat("#,##0").format(product.getP_price())%></div>
            </div>
        </div>
   
       <%}%> 
    </div>
</section>

<jsp:include page="footer.jsp" />

</body>
</html>


