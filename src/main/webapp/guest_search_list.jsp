<%@page import="java.text.SimpleDateFormat"%>
<%@page import="com.itwill.shopping.guest.GuestServiceImpl"%>
<%@page import="com.itwill.shopping.guest.Guest"%>
<%@page import="java.util.List"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
/*
 * 1.파라메타받기
 * 2.GuestService객체생성
 * 3.GuestService객체 guestList() 메쏘드호출
 * 4.List<Guest> 리스트 출력
 */
String searchType=request.getParameter("searchType");
String searchString=request.getParameter("searchString");
String searchDate1=request.getParameter("searchDate1");
String searchDate2=request.getParameter("searchDate2");

if(searchType==null)searchType="0";
if(searchString==null)searchString="";
List<Guest> guestList = new GuestServiceImpl().findByGuest(Integer.parseInt(searchType), searchString,searchDate1,searchDate2);

%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<title>방명록 관리</title>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<script src="js/guest.js"></script>
  <link rel="stylesheet" href="css/main.css">
</head>
<body  onload="searchTypeSelect(<%=searchType%>);" bgcolor=#FFFFFF text=#000000 leftmargin=0 topmargin=0
	marginwidth=0 marginheight=0>
	<!-- container start-->
	<div id="container">
		<jsp:include page="header.jsp" />
		<!-- wrapper content start -->
		<div id="wrapper">
			<div id="content">
				<table border=0 cellpadding=0 cellspacing=0>
					<tr>
						<td><br />
							<table style="padding-left: 10px" border=0 cellpadding=0
								cellspacing=0>
								<tr>
									<td 	bgcolor="f4f4f4" height="22px">&nbsp;&nbsp;<b>방명록 관리 -
											리스트</b>
									</td>
									
									<td 	bgcolor="f4f4f4" height="22px" style="box-sizing:border-box;align-items:center;display: flex;justify-content: flex-end;">
										<form name="searchform" style="margin: 0px;display: flex;gap:5px;justify-content: flex-end;" >
											
											<%if(searchType.equals("0")){%>
												<select name="searchType"  onchange="searchTypeSelect(this.selectedIndex);" style="outline: none;font-size: 11px">
													<option value="0" selected="selected">선택</option>
													<option value="1">이름</option>
													<option value="2">제목</option>
													<option value="3">내용</option>
													<option value="4">날짜</option>
												</select>
											<%}else if(searchType.equals("1")){ %>	
												<select name="searchType"  onchange="searchTypeSelect(this.selectedIndex);" style="outline: none;font-size: 11px">
													<option value="0">선택</option>
													<option value="1" selected="selected">이름</option>
													<option value="2">제목</option>
													<option value="3">내용</option>
													<option value="4">날짜</option>
												</select>
											<%}else if(searchType.equals("2")){ %>
												<select name="searchType"  onchange="searchTypeSelect(this.selectedIndex);" style="outline: none;font-size: 11px">
													<option value="0">선택</option>
													<option value="1">이름</option>
													<option value="2" selected="selected">제목</option>
													<option value="3">내용</option>	
													<option value="4">날짜</option>
												</select>
											<%}else if(searchType.equals("3")){ %>
											<select name="searchType"  onchange="searchTypeSelect(this.selectedIndex);" style="outline: none;font-size: 11px">
												<option value="0">선택</option>
												<option value="1">이름</option>
												<option value="2">제목</option>
												<option value="3" selected="selected">내용</option>
												<option value="4">날짜</option>	
											</select>	
											<%}else if(searchType.equals("4")){ %>
												<select name="searchType"  onchange="searchTypeSelect(this.selectedIndex);" style="outline: none;font-size: 11px">
													<option value="0">선택</option>
													<option value="1">이름</option>
													<option value="2">제목</option>
													<option value="3" >내용</option>
													<option value="4" selected="selected">날짜</option>	
												</select>
											<%} %>	
											
											
											<input type="text" value="<%=searchString%>" name="searchString" style="border: 0.3px solid black;margin:1px;outline: none;width:80px">
											<input type="date" name="searchDate1"  value="<%=searchDate1 %>" style="border: 0.3px solid black;margin:1px;outline: none;width:80px;display:none;"  >
											<input type="date" name="searchDate2"  value="<%=searchDate2 %>" style="border: 0.3px solid black;margin:1px;outline: none;width:80px;display:none"  >
											<img style="cursor: pointer;" src="image/search_image20.png" onclick="guestSearchList();" />
										</form>
									</td>
									
								</tr>
							</table>
							<form name="f" method="post">

								<table border="0" cellpadding="0" cellspacing="1" width="590"
									bgcolor="BBBBBB">
									<tr>
										<td width=50 align=center bgcolor="E6ECDE" height="22">번호</td>
										<td width=300 align=center bgcolor="E6ECDE">제목</td>
										<td width=120 align=center bgcolor="E6ECDE">이름</td>
										<td width=120 align=center bgcolor="E6ECDE">날짜</td>
									</tr>
									<%
									for (Guest guest : guestList) {
									%>
									<!-- guest start -->
									<tr>
										<td width=50 align=center bgcolor="ffffff" height="20"><%=guest.getGuestNo()%></td>
										<td width=300 bgcolor="ffffff" style="padding-left: 10">
											<a href="guest_view.jsp?guest_no=<%=guest.getGuestNo()%>"
											class="user"><%=guest.getGuestTitle()%></a>
										</td>
										<td width=120 align=center bgcolor="ffffff"><%=guest.getGuestName()%></td>
										<td width=120 align=center bgcolor="ffffff"><%=new SimpleDateFormat("yyyy-MM-dd").format(guest.getGuestDate())%></td>
									</tr>
									<!-- guest end -->
									<%
									}
									%>




								</table>
							</form> <br> <!-- button -->
							<table border="0" cellpadding="0" cellspacing="1" width="590">
								<tr>
									<td align="right"><input type="button"
										onclick="guestCreateForm();" value="방명록 쓰기" /></td>
								</tr>
							</table></td>
					</tr>
				</table>
			</div>
		</div>
		<!-- wrapper content end-->
	<jsp:include page="footer.jsp" />
	</div>
	<!--container end-->
</body>
</html>
