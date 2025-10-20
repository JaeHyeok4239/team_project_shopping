<%@page import="com.itwill.shopping.user.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
/****************case1 script   *****************/
/****************case2 redirect *****************
String msg=request.getParameter("msg");
String userId = request.getParameter("userId");
String password = request.getParameter("password");
String name = request.getParameter("name");
String email = request.getParameter("email");
if(msg==null)msg="";
if(userId==null)userId="";
if(password==null)password="";
if(name==null)name="";
if(email==null)email="";
User fuser=new User(userId,password,name,email);
************************************************/
/****************case3 forward  *****************/
String msg=(String)request.getAttribute("msg");
if(msg==null)msg="";
User fuser=(User)request.getAttribute("fuser");
if(fuser==null)fuser = new User("","","","","",""); 
%>    
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<title>사용자 관리</title>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
   <link rel="stylesheet" href="css/register_style.css">
    <!-- 로그인 페이지처럼 구글 폰트를 사용하면 좀 더 세련된 느낌을 줄 수 있어요! (선택사항) -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
<style type="text/css" media="screen">
</style>
<script type="text/javascript">
	function userCreate() {
		if (document.f.user_id.value == "") {
			alert("사용자 아이디를 입력하십시요.");
			document.f.user_id.focus();
			return;
		}
		if (document.f.password.value == "") {
			alert("비밀번호를 입력하십시요.");
			document.f.password.focus();
			return;
		}
		if(document.f.password.value.length < 8) {
			alert("비밀번호는 8자리 이상 입력해야 합니다.");
			document.f.password.focus();
			return;
		}
		if (document.f.password2.value == "") {
			alert("비밀번호확인을 입력하십시요.");
			f.password2.focus();
			return;
		}
		if (document.f.name.value == "") {
			alert("이름을 입력하십시요.");
			f.name.focus();
			return;
		}
		if (document.f.birth.value == "") {
			alert("생년월일을 입력하십시요.");
			f.birth.focus();
			return;
		}
		if (document.f.phone_no.value == "") {
			alert("전화번호를 입력하십시요.");
			f.phone_no.focus();
			return;
		}
		if (document.f.gender.value == "") {
			alert("성별을 입력하십시요.");
			f.gender.focus();
			return;
		}
		if (document.f.password.value != f.password2.value) {
			alert("비밀번호와 비밀번호확인은 일치하여야합니다.");
			f.password.focus();
			f.password.select();
			return;
		}
		document.f.action = "user_write_action.jsp";
		document.f.method='POST';
		document.f.submit();
	}

	function userMain() {
		location.href='user_main.jsp';
	}
	
	function openIdCheck(){
		    var width = 400;
		    var height = 320;
		    var left = (window.screen.width / 2) - (width / 2);
		    var top = (window.screen.height / 2) - (height / 2);

		
		//let idCheckWindow = window.open("user_id_check_form.jsp","checkForm","width=430,height=200,resizable = no,location=no, directories=no, status=no, menubar=no, scrollbars=no,copyhistory=no");
		let idCheckWindow = window.open("user_id_check_form.jsp","checkForm","width=" + width + ",height=" + height + ",resizable = no,location=no, directories=no, status=no, menubar=no, scrollbars=no,copyhistory=no");
	}
</script>
</head>
<body>
    <div class="register-container">
        <h2 class="register-title">회원가입</h2>
        <form class="register-form" name="f">
            <div class="input-group">
                <label for="username">아이디</label>
                <input type="text"  onclick="openIdCheck();" style="width: 150px" name="user_id" value="" readonly="readonly">&nbsp;&nbsp;
				<input type="button"  class="id-check-button" onclick="openIdCheck();" value="아이디중복검사">
				<font color="red"><%=msg%></font>
            </div>
            <div class="input-group">
                <label for="password">비밀번호</label>
                <input type="password" id="password" name="password" placeholder="비밀번호를 입력하세요 (8자 이상)" value="<%=fuser.getPassword()%>">
            </div>
            <div class="input-group">
                <label for="password2">비밀번호 확인</label>
                <input type="password" id="password2" name="password2" placeholder="비밀번호를 다시 입력하세요" value="<%=fuser.getPassword()%>">
            </div>
            <div class="input-group">
                <label for="name">이름</label>
                <input type="text" id="name" name="name" placeholder="이름을 입력하세요" value="<%=fuser.getName()%>">
            </div>
            <div class="input-group">
                <label for="birth">생년월일</label>
                <input type="text" id="birth" name="birth" placeholder="생년월일을 입력하세요" value="<%=fuser.getBirth()%>">
            </div>
            <div class="input-group">
                <label for="birth">전화번호</label>
                <input type="text" id="phone_no" name="phone_no" placeholder="전화번호를 입력하세요" value="<%=fuser.getPhone_no()%>">
            </div>
            <div class="input-group">
                <label for="gender">성별</label>
                <input type="text" id="gender" name="gender" placeholder="성별을 입력하세요" value="<%=fuser.getGender()%>">
            </div>
            <input type="button" class="register-button" value="가입하기" onClick="userCreate();">
        </form>
        <div class="login-link">
            이미 계정이 있으신가요? <a href="user_login_form.jsp" class="go-to-login">로그인</a>
        </div>
    </div>
</body>
</html>
