<%@page import="com.itwill.shopping.review.Review"%>
<%@page import="com.itwill.shopping.review.ReviewService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="login_check.jsp" %>
<%
ReviewService reviewService = new ReviewService();

int rowCountInsert = 0;
int p_no = 0; // product 번호 저장용
boolean isSuccess = false;

try {

   	String re_name = (String) session.getAttribute("sUserId");
    String re_content = request.getParameter("re_content");

    String re_ratingStr = request.getParameter("re_rating");
    int re_rating = Integer.parseInt(re_ratingStr);

    String p_noStr = request.getParameter("p_no");
    p_no = Integer.parseInt(p_noStr);

    rowCountInsert = reviewService.reviewInsert(
        new Review(0, re_name, re_content, re_rating, p_no)
    );
    if (rowCountInsert > 0) isSuccess = true;

} catch(Exception e) {
    out.println("<p style='color:red;'>오류 발생: " + e.getMessage() + "</p>");
}
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>리뷰 등록 결과</title>
    <style>
        body {
            background-color: #121212;
            color: #f5f5f5;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            height: 100vh;
            margin: 0;
        }

        .review-result-container {
            background-color: #1e1e1e;
            border: 1px solid #333;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.6);
            text-align: center;
            max-width: 500px;
        }

        .review-result-container h2 {
            margin-bottom: 20px;
            color: #ffcc00;
        }

        .review-result-container p {
            font-size: 18px;
            margin-bottom: 30px;
        }

        .btn {
            background-color: #ffcc00;
            color: #121212;
            border: none;
            padding: 12px 24px;
            font-size: 16px;
            border-radius: 6px;
            cursor: pointer;
            transition: background-color 0.3s ease;
            text-decoration: none;
        }

        .btn:hover {
            background-color: #e6b800;
        }
        /* ✅ 로딩 스피너 */
    .spinner {
        width: 40px;
        height: 40px;
        border: 4px solid #333;
        border-top: 4px solid <%= isSuccess ? "#4CAF50" : "#ff5252" %>;
        border-radius: 50%;
        margin: 0 auto 15px;
        animation: spin 1s linear infinite;
    }

    @keyframes spin {
        0% { transform: rotate(0deg); }
        100% { transform: rotate(360deg); }
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .redirect-info {
        font-size: 14px;
        color: #888;
        margin-top: 10px;
    }
    </style>
    <script>
    setTimeout(() => {
        window.location.href = "product_detail.jsp?p_no=<%= p_no %>";
    }, 2000);
</script>
</head>
<body>



    <div class="review-result-container">
     <h2><%= isSuccess ? "리뷰 등록 완료!" : "리뷰 등록 실패" %></h2>
        
        <% if (isSuccess) { %>
            <div class="spinner"></div>
            <p>소중한 리뷰를 남겨주셔서 감사합니다 😊</p>
            <p class="redirect-info">2초 후 자동으로 상품 상세 페이지로 이동합니다...</p>
        <% } else { %>
            <p>리뷰 등록 중 문제가 발생했습니다. 다시 시도해주세요.</p>
            <a href="product_detail.jsp?p_no=<%= p_no %>" class="btn">상품 상세로 돌아가기</a>
        <% } %>
    </div>

</body>
</html>
