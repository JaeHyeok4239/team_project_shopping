<%@page import="java.util.List"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="com.itwill.shopping.product.Product"%>
<%@page import="com.itwill.shopping.category.CategoryService"%>
<%@page import="com.itwill.shopping.category.Category"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.itwill.shopping.product.ProductService"%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
ProductService productService = new ProductService();
List<Product> productList = productService.productList();

CategoryService categoryService = new CategoryService();
List<Category> categoryList = categoryService.categoryList();

%>
<!DOCTYPE html>
<html lang="ko">

<head>
    <meta charset="UTF-8">
    <title>ELECTRONIC GOODS - 메인</title>
    <link rel="stylesheet" href="css/main.css">
</head>
<body>

<jsp:include page="header.jsp" />

<section class="main-banner">
    <div class="main-banner-content">
        <h1>Experience Innovation</h1>
        <p>최신 ELECTRONIC GOODS 제품으로 당신의 일상을 특별하게 만들어보세요.</p>
        <button class="btn-primary" onclick="location.href='product_list.jsp?Cg_no=1'">지금 쇼핑하기</button>
    </div>
</section>

<section class="categories">
	<% for (Category category : categoryList) { %>
    	<div class="category-card" onclick="location.href='product_list.jsp?Cg_no=<%=category.getCg_no() %>'">
        	<img src="images/<%=category.getCg_name() %>.png" alt="<%=category.getCg_name() %>">
        	<h3><%=category.getCg_name() %></h3>
    	</div>
   
    <% } %>
    
</section>

<section class="products-section">
    <h2>전체 상품</h2>
    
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


