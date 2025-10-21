<%@page import="com.itwill.shopping.board.util.PageMaker"%>
<%@page import="com.itwill.shopping.board.BoardListPageMakerDto"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="com.itwill.shopping.board.Board"%>
<%@page import="com.itwill.shopping.board.BoardService"%>
<%@page import="com.itwill.shopping.board.PageInputDto"%>

<%!public String getTitleString(Board board) {
		StringBuilder title = new StringBuilder(128);
		String t = board.getTitle();
		if (t.length() > 15) {
			//t = t.substring(0,15);
			//t = t+"...";
			t = String.format("%s...", t.substring(0, 15));
		}
		//답글공백삽입
		
		for (int i = 0; i < board.getDepth(); i++) {
			title.append("&nbsp;&nbsp;");
		}
		
		if (board.getDepth() > 0) {
			title.append("<img border='0' src='images/re.gif'/>");
		}
		
		title.append(t.replace(" ", "&nbsp;"));
		
		return title.toString();
	}%>

<%
	//1.요청페이지번호	
String pageno=request.getParameter("pageno");
if(pageno==null||pageno.equals("")){
	pageno="1";
}	

//게시물조회

BoardListPageMakerDto boardListPage 
	=new BoardService().findBoardList(Integer.parseInt(pageno));
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<title>QNA</title>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<link rel=stylesheet href="css/board_list.css" type="text/css"> 
<link rel="stylesheet" href="css/main.css">
<script type="text/javascript">
	function boardCreate() {
		location.href = "board_write.jsp";
	}
</script>
</head>
<body>
<jsp:include page="header.jsp" />
    <!-- container start -->
    <div class="container">
        
        <!-- wrapper start -->
        <div class="wrapper">
            <!-- content start -->
            <div class="content">
                <div class="board-info">
                    <b>QNA & 공지사항</b>
                    <div class="board-stats">
                        ♠ 총 <span class="count"><%=boardListPage.pageMaker.getTotCount()%></span> 건 | 현재페이지 <span class="current-page"><%=boardListPage.pageMaker.getCurPage()%></span> / <span class="total-pages"><%=boardListPage.pageMaker.getTotPage()%></span>
                    </div>
                </div>

                <!-- 게시물 목록 -->
                <table class="board-table">
<%
	if(boardListPage.itemList.size()==0){
%>
                        <tr>
                            <td colspan='3'>게시물이 없습니다</td>
                        </tr>
<%		
	}
	else{
%>
                    <thead>
                        <tr>
                            <th>제목</th>
                            <th>글쓴이</th>
                            <th>작성일</th>
                            <th>조회수</th>
                        </tr>
                    </thead>
                    <tbody>
<%
	for (Board board : boardListPage.itemList) {
%>                    
                        <tr>
                            <td><a href='board_view.jsp?boardno=<%=board.getBoardNo()%>&pageno=<%=boardListPage.pageMaker.getCurPage()%>'>
								<%=this.getTitleString(board)%></a></td>
                            <td><%=board.getWriter()%></td>
                            <td><%=board.getRegDate().toString().substring(0, 10)%></td>
                            <td><%=board.getReadCount()%></td>
                        </tr>
<%
	}
	}
%>                        
                        <!-- 추가 게시물 -->
                    </tbody>
                </table>

                <!-- 페이지네이션 -->
                <div class="pagination">
							     		 <%if(boardListPage.pageMaker.getCurBlock() > 1) {%>    
											<a href="./board_list.jsp?pageno=<%=boardListPage.pageMaker.getPrevGroupStartPage()%>">◀◀</a>&nbsp;
										 <%}%>
										
										 <%if(boardListPage.pageMaker.getPrevPage()>0) {%>    
											<a href="./board_list.jsp?pageno=<%=boardListPage.pageMaker.getPrevPage()%>">◀</a>&nbsp;&nbsp;
										 <%}%>
										
										<%
											for (int i = boardListPage.pageMaker.getBlockBegin(); i <= boardListPage.pageMaker.getBlockEnd(); i++) {
										 	if (boardListPage.pageMaker.getCurPage() == i) {
										%>
										 <span class="current-page"><%= i %></span>&nbsp;
										<%} else {%>
										<a href="./board_list.jsp?pageno=<%=i%>"> <%= i %></a>&nbsp;
										<%
										   }
										  }%>
										  
										  
										 <%if(boardListPage.pageMaker.getNextPage()<=boardListPage.pageMaker.getTotPage()){%>
										  <a href="./board_list.jsp?pageno=<%=boardListPage.pageMaker.getNextPage()%>">▶</a>
										 <%}%>
										 <%if(boardListPage.pageMaker.getTotBlock() > boardListPage.pageMaker.getCurBlock()){%>
										  <a href="./board_list.jsp?pageno=<%=boardListPage.pageMaker.getNextGroupStartPage()%>">▶▶&nbsp;</a>
										 <%}%>                
                </div>
                <!-- 게시물 생성 버튼 -->
                <%
                	boolean isLogin = (session.getAttribute("sUserId") != null);
                %>
                
                <div class="board-create-btn">
                	<%if(isLogin) { %>
                    	<button onclick="location.href='board_write.jsp'">게시물 생성</button>
                    <%} else { %>
                    	<button onclick="location.href='user_login_form.jsp?returnUrl=' + encodeURIComponent('board_write.jsp')">게시물 생성</button>
                    <%} %>
                </div>
            </div>
            <!-- content end -->
        </div>
        <!-- wrapper end -->

    </div>
    <!-- container end -->
    <jsp:include page="footer.jsp" />
</body>
</html>