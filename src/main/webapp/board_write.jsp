<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
    <title>게시판 - 글쓰기</title>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link rel="stylesheet" href="css/board_write.css" type="text/css">
<link rel="stylesheet" href="css/main.css">
</head>
<body>
<jsp:include page="header.jsp" />
    <!-- container start -->
    <div class="container">
        <!-- wrapper start -->
        <div class="wrapper">
            <!-- content start -->
            <div class="content">
                <h1>게시판 글쓰기</h1>

                <!-- 게시판 글쓰기 폼 -->
                <form name="f" method="post">
                    <table>
                        <tr>
                            <td align="center" style="background-color: #444;">제목</td>
                            <td style="background-color: #333; padding-left: 10px;">
                                <input type="text" name="title" placeholder="제목을 입력하세요">
                            </td>
                        </tr>
                        <tr>
                            <td align="center" style="background-color: #444;">작성자</td>
                            <td style="background-color: #333; padding-left: 10px;">
                                <input type="text" name="writer" placeholder="작성자를 입력하세요">
                            </td>
                        </tr>
                        <tr>
                            <td align="center" style="background-color: #444;">내용</td>
                            <td style="background-color: #333; padding-left: 10px;">
                                <textarea name="content" class="textarea" rows="10" placeholder="내용을 입력하세요"></textarea>
                            </td>
                        </tr>
                    </table>

                    <!-- 버튼들 -->
                    <div class="form-buttons">
                        <input type="button" value="게시물 작성" onclick="boardCreate()">
                        <input type="button" value="게시판 목록" onclick="boardList()">
                    </div>
                </form>
            </div>
            <!-- content end -->
        </div>
        <!-- wrapper end -->
    </div>
    <!-- container end -->

    <script type="text/javascript">
        function boardCreate() {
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

            f.action = "board_write_action.jsp";
            f.method="POST";
            f.submit();
        }

        function boardList() {
            f.action = "board_list.jsp";
            f.submit();
        }
    </script>
    <jsp:include page="footer.jsp" />
</body>
</html>
