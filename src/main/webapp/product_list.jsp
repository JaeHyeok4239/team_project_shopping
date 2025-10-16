<%@page import="java.util.List"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="com.itwill.shopping.product.Product"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.itwill.shopping.product.ProductService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	
<%
ProductService productService = new ProductService();
List<Product> productList = productService.productList();
%>


<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Sony Store</title>
  <meta name="description" content="Sony 스타일의 카메라 제품 목록 페이지 - HTML/CSS 모형" />
  <link rel="stylesheet" href="css/sony_camera.css" type="text/css">
 
</head>
<body>
  <div class="container">
    <header class="site-header">
      <div class="logo">
        <div class="mark">SS</div>
        <div class="title">Sony Store</div>
      </div>

      <div class="search-box" style="margin-left:18px;min-width:320px;max-width:520px;flex:1">
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" aria-hidden style="opacity:0.7"><path d="M21 21l-4.35-4.35" stroke="#6b7280" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/><circle cx="11" cy="11" r="6" stroke="#6b7280" stroke-width="1.5"/></svg>
        <input id="q" placeholder="제품명, 모델번호로 검색하세요" />
        <button class="btn primary" onclick="onSearch()">검색</button>
      </div>

      <nav class="top-nav">
        <a href="#">로그인</a>
        <a href="#">장바구니</a>
      </nav>
    </header>

    <div class="layout">


      <main>
        <div class="mobile-filters" style="display:none">
          <button class="btn secondary" >필터</button>
          <button class="btn secondary">정렬</button>
          
        </div>

        <section class="products" id="productGrid">
          <!-- 반복되는 카드: 실제로는 서버/JS로 동적 생성 -->
          <%
			int product_size=productList.size();			
			for (int i=0;i<productList.size();i++) {
			Product product=productList.get(i);
			%>
          <article class="card">
            <div class="thumb">
             <a href="product_detail.jsp?p_no=<%=product.getP_no()%>">
             <img width="88px" height="65px" src="image/<%= product.getP_image()%>" border="0">
             </a>
            </div>
            <div class="meta">
              <div class="title"><%=product.getP_name()%></div>
              <div class="subtitle"><%=product.getP_desc()%></div>
              <div class="price">₩ <%=new DecimalFormat("#,##0").format(product.getP_price())%></div>
            </div>
            <div class="actions">
             <a href="product_detail.jsp?p_no=<%=product.getP_no()%>"> <button class="btn secondary">상세보기</button></a>
              <a href="product_detail.jsp?p_no=<%=product.getP_no()%>"><button class="btn primary">장바구니 담기</button></a>
            </div>
          </article>
 			<%}%>
        </section>

        <div class="space"></div>
        <footer>© Sony Store — 이 페이지는 모형(샘플)입니다. 실제 상점과는 다를 수 있습니다.</footer>
      </main>
    </div>
  </div>

  <script>
    // 간단한 검색/필터 동작(실제 데이터 연동시 API 콜로 대체)
    function onSearch(){
      const q = document.getElementById('q').value.trim().toLowerCase();
      const cards = document.querySelectorAll('#productGrid .card');
      cards.forEach(card => {
        const title = card.querySelector('.title').textContent.toLowerCase();
        const subtitle = card.querySelector('.subtitle').textContent.toLowerCase();
        const match = q === '' || title.includes(q) || subtitle.includes(q);
        card.style.display = match ? 'flex' : 'none';
      });
    }

    // 모바일에서 필터 토글 예시
    (function(){
      function updateMobile(){
        const mf = document.querySelector('.mobile-filters');
        if(window.innerWidth <= 900) mf.style.display = 'flex'; else mf.style.display = 'none';
      }
      window.addEventListener('resize', updateMobile);
      updateMobile();
    })();
  </script>
</body>
</html>
