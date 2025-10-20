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
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<title>게시판</title>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  <link rel="stylesheet" href="css/board.css">
 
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

<div class="container">
  <section class="board-form-section">
    <h2>게시판 - 답글 쓰기</h2>

    <form name="f" method="post" class="board-form">
      <input type="hidden" name="pageno" value="<%=pageno%>" />
      <input type="hidden" name="boardno" value="<%=board.getBoardNo()%>" />

      <div class="form-group">
        <label for="title">제목</label>
        <input 
          type="text" 
          id="title" 
          name="title" 
          value="[RE]<%=board.getTitle()%>" 
          required
        >
      </div>

      <div class="form-group">
        <label for="writer">작성자</label>
        <input 
          type="text" 
          id="writer" 
          name="writer" 
          value="<%=board.getWriter()%>" 
          required
        >
      </div>

      <div class="form-group">
        <label for="content">내용</label>
        <textarea 
          id="content" 
          name="content" 
          rows="12" 
          required
        ><%=board.getContent().replace("\n",">>").trim()%></textarea>
      </div>

      <div class="button-group">
        <button type="button" class="btn-primary" onclick="boardReplayCreate()">답글 등록</button>
        <button type="button" class="btn-secondary" onclick="boardList()">목록으로</button>
      </div>
    </form>
  </section>
</div>

</body>
</html>