<%@page import="com.itwill.shopping.board.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
	//댓글의 대상글번호를 읽어서 변수에 저장
	if(request.getParameter("boardno")==null){
		response.sendRedirect("board_list.jsp");
		return;
	}
	int boardno = Integer.parseInt(request.getParameter("boardno"));
	Board board=new BoardService().findBoard(boardno);
	if(board==null){
		response.sendRedirect("board_list.jsp");
		return;
	}
	String pageno="1";
	if(request.getParameter("pageno")!=null){
		pageno = request.getParameter("pageno");
	}
%> 
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>답글 작성</title>
    <link rel="stylesheet" href="css/board_replay_write.css">
    <link rel="stylesheet" href="css/main.css">
    <!-- 구글 폰트를 사용하면 좀 더 세련된 느낌을 줄 수 있어요! (선택사항) -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&family=Montserrat:wght@500;700&display=swap" rel="stylesheet">
<script type="text/javascript">
	function boardReplayCreate() {
		if (f.title.value == "") {
			alert("제목을 입력하십시요.");
			f.title.focus();
			return false;
		}
		if (f.writer.value == "") {
			alert("작성자를 입력하십시요.");
			f.writer.focus();
			return false;
		}
		if (f.content.value == "") {
			alert("내용을 입력하십시요.");
			f.content.focus();
			return false;
		}
		f.action = "board_reply_write_action.jsp";
		f.method='POST';
		f.submit();
	}

	function boardList() {
		f.action = "board_list.jsp";
		f.submit();
	}
</script>
</head>
<body>
<jsp:include page="header.jsp" />
    <main class="main-content">
        <h2 class="page-title">답글 작성</h2>
        <div class="reply-container">
			<form name="f" method="post" "reply-form">
				<input type="hidden" name="pageno"  value="<%=pageno%>" />
      				<input type="hidden" name="boardno" value="<%=board.getBoardNo()%>"/>            
                <div class="input-group">
                    <label for="subject">제목</label>
                    <input type="text" id="title" name="title" placeholder="답글 제목을 입력하세요"  value="[RE]<%=board.getTitle()%>" required>
                </div>            
                <div class="input-group">
                    <label for="author">작성자</label>
                    <input type="text" id="writer" name="writer"  value="<%=board.getWriter()%>" placeholder="닉네임을 입력하세요" required>
                </div>
                <div class="input-group">
                    <label for="content">내용</label>
                    <textarea id="content" name="content" rows="10" placeholder="답글 내용을 입력하세요." required>>><%=board.getContent().replace("\n",">>").trim()%></textarea>
                </div>
                <div class="button-group">
                    <button type="submit" class="btn-submit" onClick="boardReplayCreate()">등록</button>
                    <button type="button" class="btn-cancel" onClick="boardList()">게시판 목록</button>
                </div>
            </form>
        </div>
    </main>
<jsp:include page="footer.jsp" />
</body>
</html>