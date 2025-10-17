<%@ page contentType="text/html; charset=UTF-8" language="java" %>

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

<jsp:include page="footer.jsp" />

</body>
</html>
