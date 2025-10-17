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
    <div class="logo">SONY</div>
    <nav>
        <ul>
            <li><a href="shopping_main.jsp">홈</a></li>

            <!-- ▼ 제품 드롭다운 -->
            <li class="dropdown">
                <a href="#">제품</a>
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

            <li><a href="#">지원</a></li>
            <li><a href="#">이벤트</a></li>
            <li><a href="#">고객센터</a></li>
        </ul>
    </nav>
</header>
