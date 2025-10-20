
<%@page import="com.itwill.shopping.board.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
	Integer boardno = null;
	try {
		boardno = Integer.valueOf(request.getParameter("boardno"));
	} catch (Exception ex) {
	}
	//글번호가 없다면
	if (boardno == null) {
		//목록으로 이동
		response.sendRedirect("board_list.jsp");
		return;
	}
	Board board = new BoardService().findBoard(boardno);
	if (board == null) {
		response.sendRedirect("board_list.jsp");
		return;
	}
	String pageno = "1";
	if (request.getParameter("pageno") != null) {
		pageno = request.getParameter("pageno");
	}
%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>게시글 수정</title>
    <link rel="stylesheet" href="css/board_replay_write.css">
    <!-- 구글 폰트를 사용하면 좀 더 세련된 느낌을 줄 수 있어요! (선택사항) -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&family=Montserrat:wght@500;700&display=swap" rel="stylesheet">
<script type="text/javascript">
	function boardUpdate() {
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

		f.action = "board_modify_action.jsp";
		f.submit();
	}

	function boardList() {
		f.action = "board_list.jsp";
		f.submit();
	}
</script>    
</head>
<body>
    </header>

    <main class="main-content">
        <h2 class="page-title">게시글 수정</h2>

        <div class="reply-container">
			<form name="f" method="post" class="reply-form">
				<input type="hidden" name="pageno" value="<%=pageno%>" /> 
				<input type="hidden" name="boardno" value="<%=board.getBoardNo()%>" />            
                <div class="input-group">
                    <label for="subject">제목</label>
                    <input type="text" id="title" name="title" placeholder="답글 제목을 입력하세요" value="<%=board.getTitle()%>" required>
                </div>            
                <div class="input-group">
                    <label for="author">작성자</label>
                    <input type="text" id="writer" name="writer" placeholder="닉네임을 입력하세요" value="<%=board.getWriter()%>" required>
                </div>
                <div class="input-group">
                    <label for="content">내용</label>
                    <textarea id="content" name="content" rows="10" placeholder="답글 내용을 입력하세요." required><%=board.getContent().replace("\n", ">>").trim()%></textarea>
                </div>
                <div class="button-group">
                    <button type="submit" class="btn-submit" onClick="boardUpdate()">등록</button>
                    <button type="button" class="btn-cancel" onClick="boardList()">목록</button>
                </div>
            </form>
        </div>
    </main>

    <footer class="main-footer">
        <p>&copy; 2025 DARK BOARD. All rights reserved.</p>
    </footer>
</body>
</html>