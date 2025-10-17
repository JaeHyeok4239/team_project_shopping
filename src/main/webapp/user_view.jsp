<%@page import="com.itwill.shopping.user.User"%>
<%@page import="com.itwill.shopping.user.UserService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="login_check.jsp" %>     
<%
	UserService userService=new UserService();
	User user = userService.findUser(sUserId);
	
%>    
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>내 정보</title>
<link rel="stylesheet" href="css/main.css">
<link rel="stylesheet" href="css/user_view.css">
<script>
function userModify() {
    document.f.action = "user_modify_form.jsp";
    document.f.submit();
}
function userRemove() {
    if (confirm("정말 삭제하시겠습니까?")) {
        document.f.action = "user_remove_action.jsp";
        document.f.submit();
    }
}
</script>
</head>
<body>
<jsp:include page="header.jsp" />

<main class="user-container">
    <section class="user-card">
        <h2>내 정보</h2>

        <form name="f" method="post" class="user-form">
            <dl class="user-info">
                <div class="info-row">
                    <dt>아이디</dt>
                    <dd><%= user.getUser_id() %></dd>
                </div>
                <div class="info-row">
                    <dt>이름</dt>
                    <dd><%= user.getName() %></dd>
                </div>
                <div class="info-row">
                    <dt>생년월일</dt>
                    <dd><%= user.getBirth() %></dd>
                </div>
                <div class="info-row">
                    <dt>전화번호</dt>
                    <dd><%= user.getPhone_no() %></dd>
                </div>
                <div class="info-row">
                    <dt>성별</dt>
                    <dd><%= user.getGender() %></dd>
                </div>
            </dl>

            <div class="btn-group">
                <button type="button" class="btn primary" onclick="userModify()">내정보 수정</button>
                <button type="button" class="btn danger" onclick="userRemove()">회원 탈퇴</button>
            </div>
        </form>
    </section>
</main>

<jsp:include page="footer.jsp" />
</body>
</html>