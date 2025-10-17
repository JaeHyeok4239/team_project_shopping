<%@page import="com.itwill.shopping.review.Review"%>
<%@page import="com.itwill.shopping.review.ReviewService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%

ReviewService reviewService = new ReviewService();

try {
    String re_noStr = request.getParameter("re_no");
    int re_no = Integer.parseInt(re_noStr);

    String re_name = request.getParameter("re_name");
    String re_content = request.getParameter("re_content");

    String re_ratingStr = request.getParameter("re_rating");
    int re_rating = Integer.parseInt(re_ratingStr);

    String p_noStr = request.getParameter("p_no");
    int p_no = Integer.parseInt(p_noStr);

    int rowCountInsert = reviewService.reviewInsert(new Review(re_no, re_name, re_content, re_rating, p_no));

    if(rowCountInsert > 0) {
        out.println("리뷰가 정상적으로 등록되었습니다.");
    } else {
        out.println("리뷰 등록에 실패했습니다.");
    }
} catch(Exception e) {
    out.println("오류 발생: " + e.getMessage());
   
}

%>

