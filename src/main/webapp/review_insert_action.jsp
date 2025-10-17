<%@page import="com.itwill.shopping.review.Review"%>
<%@page import="com.itwill.shopping.review.ReviewService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
ReviewService reviewService = new ReviewService();

int rowCountInsert = 0;
int p_no = 0; // product 번호 저장용

try {
    String re_noStr = request.getParameter("re_no");
    int re_no = Integer.parseInt(re_noStr);

    String re_name = request.getParameter("re_name");
    String re_content = request.getParameter("re_content");

    String re_ratingStr = request.getParameter("re_rating");
    int re_rating = Integer.parseInt(re_ratingStr);

    String p_noStr = request.getParameter("p_no");
    p_no = Integer.parseInt(p_noStr);

    rowCountInsert = reviewService.reviewInsert(
        new Review(re_no, re_name, re_content, re_rating, p_no)
    );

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
    </style>
</head>
<body>

    <div class="review-result-container">
        <h2>리뷰 등록 결과</h2>
        <p>
            <%
                if (rowCountInsert > 0) {
            %>
                리뷰가 정상적으로 등록되었습니다.
            <%
                } else {
            %>
                리뷰 등록에 실패했습니다.
            <%
                }
            %>
        </p>
        <a href="product_detail.jsp?p_no=<%= p_no %>" class="btn">상품 상세로 돌아가기</a>
    </div>

</body>
</html>
