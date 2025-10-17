<%@page import="com.itwill.shopping.board.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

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
    <div class="container">
        <div class="wrapper">
            <div class="content">
                <h1>게시물 내용보기</h1>

                <form name="f" method="post">
                    <!-- 게시물 정보 표시 -->
                    <input type="hidden" name="boardno" value="1">
                    <input type="hidden" name="pageno" value="1">
                    
                    <table class="board-table">
                        <tr>
                            <td class="table-header">글쓴이</td>
                            <td class="table-data">홍길동</td>
                        </tr>
                        <tr>
                            <td class="table-header">제목</td>
                            <td class="table-data">게시물 제목</td>
                        </tr>
                        <tr>
                            <td class="table-header">내용</td>
                            <td class="table-data content">
                                이곳에 게시물 내용이 들어갑니다. 내용은 여러 줄로 작성할 수 있으며, HTML 태그도 포함될 수 있습니다.
                            </td>
                        </tr>
                    </table>
                </form>

                <div class="form-buttons">
                    <input type="button" value="글쓰기" onClick="window.location='board_write.html'">
                    <input type="button" value="답글쓰기" onClick="window.location='board_reply.html'">
                    <input type="button" value="수정" onClick="window.location='board_modify.html'">
                    <input type="button" value="삭제" onClick="window.location='board_remove.html'">
                    <input type="button" value="목록" onClick="window.location='board_list.html'">
                </div>
            </div>
        </div>
    </div>
</body>
</html>
