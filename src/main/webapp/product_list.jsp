<%@page import="com.itwill.shopping.review.Review"%>
<%@page import="com.itwill.shopping.review.ReviewService"%>
<%@page import="com.itwill.shopping.category.Category"%>
<%@page import="java.util.List"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="com.itwill.shopping.product.Product"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.itwill.shopping.product.ProductService"%>
<%@page import="com.itwill.shopping.category.CategoryService" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	
<%
CategoryService categoryService  = new CategoryService();
ProductService productService = new ProductService();
String cg_no1=request.getParameter("Cg_no");

List<Product> productList = productService.productList();
List<Product> findbyFK = productService.findbyFK(Integer.parseInt(cg_no1));

%>
<%
boolean isLogin = false;
if (session.getAttribute("sUserId") != null) {
	isLogin = true;
}
%>

<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Sony Store</title>
  <meta name="description" content="Sony 스타일의 카메라 제품 목록 페이지 - HTML/CSS 모형" />
  <link rel="stylesheet" href="css/product_list.css" type="text/css">
  <link rel="stylesheet" href="css/main.css">
 	<script type="text/javascript">
 	function add_cart_popup_window(f){
 		if (<%=!isLogin%>) {
 			alert('로그인 하세요');
 			location.href = 'user_login_form.jsp';
 			return;
 		} else {
 			var left = Math.ceil(( window.screen.width)/5);
 			var top = Math.ceil(( window.screen.height)/3); 
 			console.log(left);
 			console.log(top);
 			var cartWin = window.open("about:blank","cartForm","width=500px,height=500px,top="+top+",left="+left+",location=no, directories=no, status=no, menubar=no, scrollbars=no,copyhistory=no");
 			f.action = 'cart_add_action_popup_window.jsp';
 			f.target = 'cartForm';
 			f.method = 'POST';
 			f.submit();
 		}
 	}

</script>
</head>

<body>
<jsp:include page="header.jsp" />
<!-- ===== 카테고리 배너 시작 ===== -->
<section class="category-banner" style="background-image: url('images/banner_<%=cg_no1%>.jpg');">
    <div class="banner-overlay"></div>
    <div class="banner-content">
        <h1>
            <%
                Category category = categoryService.categoryDetail(Integer.parseInt(cg_no1));
                out.print(category.getCg_name());
            %>
        </h1>
        <p>
            <%
                if (category.getCg_name().equals("Camera")) {
                    out.print("프로처럼 촬영하는 순간을 경험하세요.");
                } else if (category.getCg_name().equals("Audio")) {
                    out.print("풍부한 사운드로 음악을 새롭게 느껴보세요.");
                } else if (category.getCg_name().equals("TV")) {
                    out.print("화면을 넘어선 몰입감, Sony 디스플레이 기술.");
                } else {
                    out.print("최신 Sony 제품을 만나보세요.");
                }
            %>
        </p>
    </div>
</section>
<!-- ===== 카테고리 배너 끝 ===== -->
  <div class="container">
    <div class="layout">
      <main>
        <section class="products" id="productGrid">
          <!-- 반복되는 카드: 실제로는 서버/JS로 동적 생성 -->
          <%
          int product_size=findbyFK.size();			
			for (int i=0;i<findbyFK.size();i++) {
			Product product=findbyFK.get(i);
			%>
          <article class="card">
            <div class="thumb">
             <a href="product_detail.jsp?p_no=<%=product.getP_no()%>">
             <img width="88px" height="65px" src="images/<%= product.getP_image()%>" border="0">
             </a>
            </div>
            <div class="meta">
              <div class="title"><%=product.getP_name()%></div>
              <div class="subtitle"><%=product.getP_desc()%></div>
              <div class="price">₩ <%=new DecimalFormat("#,##0").format(product.getP_price())%></div>
            </div>
            <div class="actions">
             <a href="product_detail.jsp?p_no=<%=product.getP_no()%>"> <button class="btn secondary">상세보기</button></a>
            <form style="display: inline;" onsubmit="alert('submit');">
				<input type="hidden" name="p_no" value="<%=product.getP_no()%>">
				<input type="hidden" name="cart_qty" value="1">
				<input type="hidden" name="Cg_no" value="<%=cg_no1%>">	
				<button type="button" class="btn primary" onclick="add_cart_popup_window(this.parentElement);">장바구니 담기</button>
         	</form>
            
               </div>
          </article>
 			<%}%>
        </section>

        <div class="space"></div>
       
       
       
       
      </main>
    </div>
  </div>



</body>
</html>
