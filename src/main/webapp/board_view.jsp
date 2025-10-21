<%@page import="com.itwill.shopping.board.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.net.URLEncoder" %>

<%
	String sUserId = (String)session.getAttribute("sUserId");
	
	if(sUserId == null) {
		String qs = request.getQueryString();
		String current = request.getRequestURI() + (qs != null ? ("?" + qs) : "");
		
		response.sendRedirect(
				request.getContextPath() + "/user_login_form.jsp?returnUrl=" + URLEncoder.encode(current, "UTF-8")
		);
		return;
	}
%>

<%
    Integer boardno = null;
    int pageno = 1;
    try {
        boardno = Integer.parseInt(request.getParameter("boardno"));
        pageno = Integer.parseInt(request.getParameter("pageno"));
    } catch (Exception e) {
        // 예외 처리
    }

    if (boardno == null) {
        // 목록으로 이동
        response.sendRedirect("board_list.jsp?pageno=" + pageno);
        return;
    }

    Board board = new BoardService().findBoard(boardno);
    if (board == null) {
        response.sendRedirect("board_list.jsp?pageno=" + pageno);
        return;
    }

    // 읽은 횟수 증가
    new BoardService().updateHitCount(boardno);
%>    

<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>게시판 - 글 내용</title>
    <link rel="stylesheet" href="css/board_view.css">
    <link rel="stylesheet" href="css/main.css">
    <script language="JavaScript">
        function boardCreate() {
            f.action = "board_write.jsp";
            f.submit();
        }

        function boardReplyCreate() { 	
            document.f.action = "board_reply_write.jsp";
            document.f.method = 'POST';
            document.f.submit();
        }

        function boardUpdate() {
            document.f.action = "board_modify.jsp";
            document.f.submit();
        }

        function boardRemove() {
            if (confirm("정말 삭제하시겠습니까?")) {
                document.f.action = "board_remove_action.jsp";
                document.f.submit();
            }
        }

        function boardList() {
            f.action = "board_list.jsp?pageno=" + <%= pageno %>;
            f.submit();
        }
    </script>
</head>
<body>
<jsp:include page="header.jsp" />
    <div class="container">
        <div class="wrapper">
            <div class="content">
                <h1>게시물 내용보기</h1>

                <form name="f" method="post">
                    <!-- 게시물 정보 표시 -->
                    <input type="hidden" name="boardno" value="<%= boardno %>">
                    <input type="hidden" name="pageno" value="<%= pageno %>">
                    
                    <table class="board-table">
                        <tr>
                            <td class="table-header">글쓴이</td>
                            <td class="table-data"><%=board.getWriter()%></td>
                        </tr>
                        <tr>
                            <td class="table-header">제목</td>
                            <td class="table-data"><%=board.getTitle()%></td>
                        </tr>
                        <tr>
                            <td class="table-header">내용</td>
                            <td class="table-data content">
                                <%=board.getContent().replace("\n","<br/>")%>
                            </td>
                        </tr>
                    </table>
                </form>
                
                <%
                	boolean isOwner = (sUserId != null) && sUserId.equals(board.getWriter());
                %>

                <div class="form-buttons">
                    <input type="button" value="답글쓰기" onClick="boardReplyCreate()">
                    <%if (isOwner) {
                    	
                    %>
                    <input type = "button" value = "수정" onClick = "boardUpdate()">
                    <input type = "button" value = "삭제" onClick = "boardRemove()">
                    <%
                    }
                    %>
                    <input type="button" value="목록" onClick="boardList()">
                </div>
            </div>
        </div>
    </div>
<jsp:include page="footer.jsp" />
</body>
</html>
