<%@page import="com.itwill.shopping.user.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
   pageEncoding="UTF-8"%>

<%
/********************case1[redirected]*************
String msg1 = request.getParameter("msg1");
String msg2 = request.getParameter("msg2");
if (msg1 == null)
   msg1 = "";
if (msg2 == null)
   msg2 = "";
**********************************************/
/********************case2[forwared]*************/
String msg1=(String)request.getAttribute("msg1");
if(msg1==null)msg1="";
String msg2=(String)request.getAttribute("msg2");
if(msg2==null)msg2="";
User fuser=(User)request.getAttribute("fuser");
if(fuser==null){
   fuser=new User("","","","","","");
}

String returnUrl = request.getParameter("returnUrl");
if(returnUrl == null) returnUrl = "";
/************************************************/
%>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link rel="stylesheet" href="css/login_style.css">
    <!-- 로그인 페이지처럼 구글 폰트를 사용하면 좀 더 세련된 느낌을 줄 수 있어요! (선택사항) -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
 
<script type="text/javascript">
   function userCreate() {
      f.action = "user_write_form.jsp";
      f.submit();
   }

   function login() {
      if (f.user_id.value == "") {
         alert("사용자 아이디를 입력하십시요.");
         f.user_id.focus();
         return false;
      }
      if (f.password.value == "") {
         alert("비밀번호를 입력하십시요.");
         f.password.focus();
         return false;
      }

      f.action = "user_login_action.jsp";
      f.submit();
   }
</script>
 <title>로그인 화면</title>

</head>
<body>
    <div class="login-container">
        <h2 class="login-title">로그인</h2>
        <form class="login-form" name="f" method="post">
        	<input type = "hidden" name = "returnUrl" value = "<%=returnUrl%>">
        	
            <div class="input-group">
                <label for="email">아이디 또는 이메일</label>
                <input type="text" id="user_id" name="user_id" value="<%=fuser.getUser_id()%>" placeholder="아이디 또는 이메일을 입력하세요">
                <%=msg1%>
            </div>
            <div class="input-group">
                <label for="password">비밀번호</label>
                <input type="password" id="password" name="password" value="<%=fuser.getPassword()%>" placeholder="비밀번호를 입력하세요">
                <%=msg2%>
            </div>
            <input type="button" class="login-button" value="로그인" onClick="login();">
        </form>
        <div class="login-links">
            <a href="javaScript:userCreate();" class="signup-link">회원가입</a>
        </div>
    </div>
</body>
</html>
