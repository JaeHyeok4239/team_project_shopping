<%@ page language="java" contentType="text/html; charset=UTF-8"
   pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.itwill.shopping.category.CategoryService"%>
<%@page import="com.itwill.shopping.category.Category"%>
<%
    CategoryService categoryService  = new CategoryService();
    List<Category> categoryList = categoryService.categoryList();
%>

<header>
    <div class="logo"><a href="shopping_main.jsp"><img width="88px" height="65px" src="https://store.sony.co.kr/static/media/logo.cae2c042.svg" border="0"></a></div>
    <nav>
        <ul>
            <li><a href="<%=request.getContextPath()%>/shopping_main.jsp">홈</a></li>

            <!-- ▼ 제품 드롭다운 -->
            <li class="dropdown">
                <div>제품</div>
                <ul class="dropdown-menu">
                    <% for(Category category : categoryList){ %>
                        <li>
                            <a href="product_list.jsp?Cg_no=<%=category.getCg_no()%>">
                                <%=category.getCg_name() %>
                            </a>
                        </li>
                    <% } %>
                </ul>
            </li>
            
            <li><a href="board_list.jsp">고객게시판</a></li>
        </ul>
      
    </nav>
       <div class="login_cart">
            <ul>
            <%
               String sUserId = (String)session.getAttribute("sUserId");
               if(sUserId == null) {
            %>
                  <li><a href="<%=request.getContextPath()%>/user_login_form.jsp">로그인</a></li>
            <%
               } else {
            %>            
                  <li><a href="<%=request.getContextPath()%>/user_view.jsp">내정보</a></li>

                  <li><a href="<%=request.getContextPath()%>/user_logout_action.jsp">로그아웃</a></li>
            <%
               }
            %>
            
            <% if (sUserId == null) { %>
                  <li><a href="<%=request.getContextPath()%>/user_login_form.jsp?redirect=<%= java.net.URLEncoder.encode(request.getContextPath() +"/cart_view.jsp","UTF-8") %>">
                  장바구니</a>
                  </li>
            <%
               } else {
            %>
               <li><a href = "<%=request.getContextPath()%>/cart_view.jsp">장바구니</a>
               </li>
               
               <li><a href = "<%=request.getContextPath()%>/order_list.jsp">주문내역</a>
               </li>
            <% } %>
            
            </ul>      
         </div>

</header>
