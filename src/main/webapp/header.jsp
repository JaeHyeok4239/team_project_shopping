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
            <li><a href="shopping_main.jsp">홈</a></li>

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
            <li><a href="#">고객게시판</a></li>
        </ul>
   		<div></div>
    </nav>
</header>
