<%@page import="java.util.List"%>
<%@page import="com.itwill.shopping.category.CategoryService"%>
<%@page import="com.itwill.shopping.category.Category"%>
<%@page import="com.itwill.shopping.product.ProductService"%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>

<%

CategoryService categoryService  = new CategoryService();
List<Category> categoryList = categoryService.categoryList();



%>

<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>Sony Store - 메인</title>
    <style>
        /* Reset 및 기본 스타일 */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        body {
            background-color: #f5f5f7;
            color: #1a1a1a;
            line-height: 1.6;
        }
        a {
            color: #0072ce;
            text-decoration: none;
            
        }
        a:hover {
            text-decoration: underline;
        }
        /* 헤더 */
        header {
            background-color: #000000;
            padding: 15px 30px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        header .logo {
            font-size: 24px;
            font-weight: bold;
            color: white;
            letter-spacing: 3px;
        }
        nav ul {
            list-style: none;
            display: flex;
            gap: 25px;
        }
        nav ul li {
            font-weight: 600;
        }
        nav ul li a {
            color: white;
            font-size: 16px;
        }
        /* 메인 배너 */
        .main-banner {
            background: url('https://www.sony.com/image/sony-banner.jpg') no-repeat center center/cover;
            height: 450px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            text-align: center;
            padding: 0 20px;
            position: relative;
        }
        .main-banner::after {
            content: "";
            position: absolute;
            inset: 0;
            background: rgba(0,0,0,0.5);
            z-index: 1;
        }
        .main-banner-content {
            position: relative;
            z-index: 2;
            max-width: 700px;
        }
        .main-banner h1 {
            font-size: 48px;
            font-weight: 700;
            margin-bottom: 15px;
            letter-spacing: 2px;
        }
        .main-banner p {
            font-size: 20px;
            margin-bottom: 25px;
        }
        .btn-primary {
            background-color: #0072ce;
            color: white;
            padding: 12px 30px;
            font-size: 18px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: 600;
            transition: background-color 0.3s ease;
        }
        .btn-primary:hover {
            background-color: #005bb5;
        }
        /* 카테고리 섹션 */
        .categories {
            max-width: 1200px;
            margin: 50px auto;
            display: flex;
            justify-content: space-between;
            gap: 20px;
            padding: 0 20px;
        }
        .category-card {
            background: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 4px 10px rgb(0 0 0 / 0.1);
            flex: 1;
            text-align: center;
            cursor: pointer;
            transition: transform 0.3s ease;
        }
        .category-card:hover {
            transform: translateY(-8px);
        }
        .category-card img {
            width: 100%;
            height: 180px;
            object-fit: cover;
        }
        .category-card h3 {
            padding: 15px 0;
            font-weight: 700;
            font-size: 22px;
            color: #222;
        }
        /* 인기 상품 섹션 */
        .products-section {
            max-width: 1200px;
            margin: 0 auto 70px auto;
            padding: 0 20px;
        }
        .products-section h2 {
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 30px;
            text-align: center;
            color: #1a1a1a;
        }
        .product-list {
            display: flex;
            justify-content: space-between;
            gap: 20px;
            flex-wrap: wrap;
        }
        .product-card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 6px 15px rgb(0 0 0 / 0.1);
            flex: 1 1 calc(25% - 20px);
            max-width: calc(25% - 20px);
            display: flex;
            flex-direction: column;
            cursor: pointer;
            transition: transform 0.3s ease;
        }
        .product-card:hover {
            transform: translateY(-6px);
        }
        .product-card img {
            border-top-left-radius: 10px;
            border-top-right-radius: 10px;
            width: 100%;
            height: 180px;
            object-fit: contain;
            background: #f0f0f0;
        }
        .product-info {
            padding: 15px;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        .product-title {
            font-weight: 600;
            font-size: 18px;
            color: #333;
            margin-bottom: 8px;
        }
        .product-price {
            font-size: 16px;
            color: #0072ce;
            font-weight: 700;
        }
        /* 푸터 */
        footer {
            background-color: #000000;
            color: white;
            text-align: center;
            padding: 20px 10px;
            font-size: 14px;
        }

        /* 반응형 */
        @media(max-width: 1024px) {
            .categories {
                flex-direction: column;
                gap: 30px;
            }
            .category-card {
                max-width: 100%;
            }
            .product-card {
                flex: 1 1 calc(50% - 20px);
                max-width: calc(50% - 20px);
            }
        }
        @media(max-width: 600px) {
            .product-card {
                flex: 1 1 100%;
                max-width: 100%;
            }
            .main-banner h1 {
                font-size: 32px;
            }
            .main-banner p {
                font-size: 16px;
            }
        }
    </style>
</head>
<body>
<header>
    <div class="logo">SONY</div>
    <nav>
        <ul>
            <li><a href="#">홈</a></li>
            <li ><a href="#" >제품</a></li>
   <aside class="sidebar" >
        <div class="panel">
          <h4>카테고리</h4>
          <div class="filter-list">
          	 <%for(Category  category : categoryList){ %>
            <div><a href="product_list.jsp?Cg_no=<%=category.getCg_no()%>">
             <input type="button" checked value="<%=category.getCg_name() %>"/></a></div>
			<% } %>
          </div>
        </div>
	</aside>
            <li><a href="#">지원</a></li>
            <li><a href="#">이벤트</a></li>
            <li><a href="#">고객센터</a></li>
        </ul>
    </nav>
</header>

<section class="main-banner">
    <div class="main-banner-content">
        <h1>Experience Innovation</h1>
        <p>최신 Sony 제품으로 당신의 일상을 특별하게 만들어보세요.</p>
        <button class="btn-primary" onclick="location.href='#'">지금 쇼핑하기</button>
    </div>
</section>

<section class="categories">
    <div class="category-card" onclick="location.href='#'">
        <img src="https://cdn.sony.com/image/5fae8e8d-sony-headphones.jpg" alt="헤드폰">
        <h3>헤드폰 & 이어폰</h3>
    </div>
    <div class="category-card" onclick="location.href='#'">
        <img src="https://cdn.sony.com/image/4cfcad13-sony-cameras.jpg" alt="카메라">
        <h3>카메라 & 액세서리</h3>
    </div>
    <div class="category-card" onclick="location.href='#'">
        <img src="https://cdn.sony.com/image/sony-tv.jpg" alt="TV">
        <h3>TV & 홈시어터</h3>
    </div>
</section>

<section class="products-section">
    <h2>인기 상품</h2>
    <div class="product-list">
        <div class="product-card" onclick="location.href='#'">
            <img src="https://cdn.sony.com/image/sony-wh-1000xm4.jpg" alt="WH-1000XM4">
            <div class="product-info">
                <div class="product-title">WH-1000XM4 무선 노이즈 캔슬링 헤드폰</div>
                <div class="product-price">₩398,000</div>
            </div>
        </div>
        <div class="product-card" onclick="location.href='#'">
            <img src="https://cdn.sony.com/image/sony-a7c.jpg" alt="Alpha 7C">
            <div class="product-info">
                <div class="product-title">Alpha 7C 미러리스 카메라</div>
                <div class="product-price">₩2,800,000</div>
            </div>
        </div>
        <div class="product-card" onclick="location.href='#'">
            <img src="https://cdn.sony.com/image/sony-bravia-tv.jpg" alt="BRAVIA TV">
            <div class="product-info">
                <div class="product-title">BRAVIA 4K 스마트 TV</div>
                <div class="product-price">₩1,500,000</div>
            </div>
        </div>
        <div class="product-card" onclick="location.href='#'">
            <img src="https://cdn.sony.com/image/sony-playstation5.jpg" alt="PlayStation 5">
            <div class="product-info">
                <div class="product-title">PlayStation 5 콘솔</div>
                <div class="product-price">₩650,000</div>
            </div>
        </div>
    </div>
</section>

<footer>
    &copy; 2025 Sony Corporation. All rights reserved.
</footer>

</body>
</html>
