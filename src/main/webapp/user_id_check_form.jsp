<%@page import="com.itwill.shopping.user.UserService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
	boolean isDuplicate=false;	
	String msg="";
	//request.setCharacterEncoding("UTF-8"); // JSP 페이지 인코딩 설정 시 일반적으로 불필요
	String user_id = request.getParameter("user_id");
	if(user_id==null|| user_id.equals("")){
		// 최초 윈도우를 띄울 때
		user_id="";
		msg="아이디를 입력 후 중복확인 해주세요."; // 초기 메시지 변경
		isDuplicate=true; // 처음에는 '사용' 버튼 비활성화 상태로 유지
	}else{
		UserService userService=new UserService();
		isDuplicate=userService.isDuplicateId(user_id);
		if(isDuplicate){
			msg="사용 불가능한 아이디입니다.";
		}else{
			msg="사용 가능한 아이디 입니다.";
		}
	}
%>	
	
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>아이디 중복 확인</title>
<link rel="stylesheet" href="css/user_id_check.css"> <!-- 외부 CSS 파일 링크 -->

<script type="text/javascript">
	// 아이디 중복체크
	function idCheck() {
		var user_id_input = document.getElementById("user_id");
		var user_id = user_id_input.value.trim(); // 공백 제거

		if (user_id === null || user_id === '') {
			alert('검색할 아이디를 입력하시고 중복체크를 하세요.');
			user_id_input.focus(); // 입력 필드로 포커스 이동
			return;
		}
		// 폼 액션과 메소드 설정 후 제출
		document.getElementById('checkForm').action = 'user_id_check_form.jsp';
		document.getElementById('checkForm').method = 'POST';
		document.getElementById('checkForm').submit();
		
	}

	// 사용하기 클릭 시 부모창으로 값 전달 
	function sendCheckValue() {
		// 중복체크 결과인 idCheck 값을 전달한다.
		// 회원가입 화면의 ID입력란에 값을 전달
		opener.document.f.user_id.value = document.getElementById('user_id').value;
		window.close();
	}
</script>

</head>
<body>
	<div class="id-check-container">
		<h1 class="id-check-title">아이디 중복 확인</h1>
		<hr>
		
		<div class="input-area">
			<form id="checkForm" style="display: flex; flex-direction: column;">
				<div class="id-input-group">
					<input type="text" name="user_id" id="user_id" class="id-input" value="<%=user_id%>" placeholder="아이디를 입력하세요"> 
					<input type="button" class="id-check-button" value="중복확인" onclick="idCheck()">
				</div>

				<%-- 메시지 출력 부분 --%>
				<div id="msg" class="message <%=(isDuplicate ? "error" : "success")%>">
				    <%=msg%>
				</div>

				<%-- 버튼 그룹 --%>
				<div class="action-button-group">
					<input id="useBtn" type="button" 
					       class="action-button" value="사용" 
					       <%=isDuplicate ? "disabled" : ""%> 
					       onclick="sendCheckValue()">
					<input id="cancelBtn" type="button" 
					       class="action-button" value="취소" 
					       onclick="window.close();">
				</div>
			</form>
		</div>
	</div>
</body>
</html>