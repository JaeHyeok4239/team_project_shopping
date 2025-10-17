<%@page import="com.itwill.shopping.user.User"%>
<%@page import="com.itwill.shopping.user.UserService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="login_check.jsp" %>

<%
    UserService userService = new UserService();
    User user = userService.findUser(sUserId);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>내정보 수정</title>
<link rel="stylesheet" href="css/main.css">
<link rel="stylesheet" href="css/user_modify.css">
<script type="text/javascript">
    function userModifyAction() {
        document.f.action = "user_modify_action.jsp";
        document.f.method = "POST";
        document.f.submit();
    }
</script>
</head>

<body>
    <jsp:include page="header.jsp" />
 <div class="user-modify-page">
    <main class="user-modify-container">
        <section class="user-modify-card">
            <h2>내 정보 수정</h2>
            <p class="desc">회원님의 개인정보를 최신 상태로 유지하세요.</p>

            <form name="f" method="post" action="user_modify_action.jsp" class="modify-form">
                <div class="form-group">
                    <label>아이디</label>
                    <input type="text" class="form-input readonly" value="<%=user.getUser_id()%>" readonly>
                </div>

                <div class="form-group">
                    <label>비밀번호</label>
                    <input type="password" name="password" class="form-input" value="<%=user.getPassword()%>">
                </div>

                <div class="form-group">
                    <label>비밀번호 확인</label>
                    <input type="password" name="password2" class="form-input" value="<%=user.getPassword()%>">
                </div>

                <div class="form-group">
                    <label>이름</label>
                    <input type="text" name="name" class="form-input" value="<%=user.getName()%>">
                </div>

                <div class="form-group">
                    <label>생년월일</label>
                    <input type="text" name="birth" class="form-input" value="<%=user.getBirth()%>">
                </div>

                <div class="form-group">
                    <label>전화번호</label>
                    <input type="text" name="phone_no" class="form-input" value="<%=user.getPhone_no()%>">
                </div>

                <div class="form-group">
                    <label>성별</label>
                    <input type="text" name="gender" class="form-input" value="<%=user.getGender()%>">
                </div>

                <div class="btn-row">
                    <button type="submit" class="btn-primary">내정보 수정하기</button>
                </div>
            </form>
        </section>
    </main>
</div>
    <jsp:include page="footer.jsp" />
</body>
</html>