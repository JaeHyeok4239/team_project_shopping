<%@page import="java.util.*"%>
<%@page import="com.itwill.shopping.product.Product"%>
<%@page import="com.itwill.shopping.product.ProductService"%>
<%@page import="com.itwill.shopping.review.Review"%>
<%@page import="com.itwill.shopping.review.ReviewService"%>
<%@page import="com.itwill.shopping.product_option.ProductOption"%>
<%@page import="com.itwill.shopping.product_option.ProductOptionService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%-- ===== 유틸 ===== --%>
<%!
  // XSS 방지
  public static String esc(String s){
    if(s==null) return "";
    return s.replace("&","&amp;").replace("<","&lt;")
            .replace(">","&gt;").replace("\"","&quot;")
            .replace("'","&#39;");
  }
  // Java 11 미만 호환 blank
  public static boolean blank(String s){
    return s==null || s.trim().isEmpty();
  }
%>

<%
/* ===================== 파라미터/로그인 ===================== */
String p_noStr = request.getParameter("p_no");
if (blank(p_noStr)) {
  response.sendRedirect("product_list.jsp");
  return;
}
boolean isLogin = (session.getAttribute("sUserId") != null);

/* ===================== 상품 조회 ===================== */
ProductService productService = new ProductService();
Product product = null;
try {
  product = productService.productDetail(Integer.parseInt(p_noStr));
} catch(Exception e){ product = null; }

if (product == null) {
  out.println("<script>alert('매진된 상품이거나 존재하지 않는 상품입니다.');location.href='product_list.jsp';</script>");
  return;
}

/* ===================== 리뷰 조회(서비스 메서드 충돌 없는 안전 버전) ===================== */
ReviewService reviewService = new ReviewService();
List<Review> reviews = new ArrayList<Review>();
try {
  List<Review> all = reviewService.reviewList();   // 프로젝트에 기본으로 있을 확률이 높은 메서드
  if (all != null) {
    for (Review rv : all) {
      try {
        if (rv != null && rv.getP_no() == product.getP_no()) {
          reviews.add(rv);
        }
      } catch(Throwable ig){}
    }
  }
} catch(Throwable ig){
  // 실패 시에도 reviews는 빈 리스트 유지
}

/* ===================== 집계/썸네일 ===================== */
int[] bins = new int[6]; // 1~5 사용
int sum = 0;
for (Review r : reviews) {
  if (r == null) continue;
  int rt = 0;
  try { rt = r.getRe_rating(); } catch(Throwable ig){ rt = 0; }
  if (rt < 1) rt = 1;
  if (rt > 5) rt = 5;
  bins[rt]++; sum += rt;
}
int total = reviews.size();
double avg = (total==0) ? 0.0 : (double)sum/total;

// 썸네일(VO에 메서드 유무 몰라도 동작: getImageUrls() 반사 호출 시도)
List<String> thumbList = new ArrayList<String>();
for (Review r : reviews) {
  if (r == null) continue;
  try {
    java.lang.reflect.Method gm = r.getClass().getMethod("getImageUrls");
    Object res = gm.invoke(r);
    if (res instanceof java.util.List) {
      List<?> imgs = (List<?>)res;
      for (Object uo : imgs) {
        String u = (uo==null)? null : String.valueOf(uo);
        if (!blank(u)) thumbList.add(u);
        if (thumbList.size()>=8) break;
      }
    }
  } catch(Throwable ig){}
  if (thumbList.size()>=8) break;
}
%>
<% 
ProductOptionService productOptionService = new ProductOptionService();
ProductOption productOption = null;
try {
  productOption = productOptionService.productDetail(product.getP_no());
} catch (Exception e) {
  productOption = null;
}
%>
<!DOCTYPE html>
<html>
<head>
  <title>쇼핑몰</title>
  <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">

  <link rel="stylesheet" href="css/product_detail_style.css">
  <link rel="stylesheet" href="css/review_nav_dark.css"><%-- 없으면 생략해도 동작 --%>
  <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&family=Montserrat:wght@500;700&display=swap" rel="stylesheet">

   <link rel="stylesheet" href="css/main.css">
  <script type="text/javascript">
    // JSP/JS 혼용 최소화
    var IS_LOGIN = <%= isLogin ? "true" : "false" %>;

    function add_cart(){
      if (!IS_LOGIN) {
        alert('로그인 하세요');
        location.href = 'user_login_form.jsp';
        return false;
      }
      return true;
    }
    function add_cart_popup_window(){
      if (!IS_LOGIN) {
        alert('로그인 하세요');
        location.href = 'user_login_form.jsp';
      } else {
        var left = Math.ceil(( window.screen.width)/5);
        var top = Math.ceil(( window.screen.height)/3);
        var feat = "width=500px,height=500px,top="+top+",left="+left+",location=no,directories=no,status=no,menubar=no,scrollbars=no,copyhistory=no";
        window.open("about:blank","cartForm", feat);
        document.add_cart_form.action = 'cart_add_action_popup_window.jsp';
        document.add_cart_form.target = 'cartForm';
        document.add_cart_form.method = 'POST';
        document.add_cart_form.submit();
      }
    }
    function order_create_form() {
      if (!IS_LOGIN) {
        alert('로그인 하세요');
        location.href = 'user_login_form.jsp';
      } else {
        document.product_detail_form.p_qty.value =
          document.add_cart_form.cart_qty.options[document.add_cart_form.cart_qty.selectedIndex].text;
        document.product_detail_form.method = 'POST';
        document.product_detail_form.action = 'order_create_form.jsp';
        document.product_detail_form.submit();
      }
    }

    function productList() {
      location.href = 'product_list.jsp?Cg_no=1';
   }
   
   function changeValue(){
      var price = <%=product.getP_price()%>;
      if(price==null|| price== "" || price==undefined)
         price = 0;
      var selectedQty = document.add_cart_form.cart_qty.value;
      document.all.price.innerHTML = price * selectedQty;   
   }

</script>

</head>

<body>
 

<jsp:include page="header.jsp" />
  
	<form name="product_detail_form">
		<input type="hidden" name="p_no" value="<%=product.getP_no()%>">
		<input type="hidden" name="p_qty" value="1"> <input
			type="hidden" name="buyType" value="direct">
	</form>

    <main class="main-content">
        <div class="product-detail-wrapper">
            <div class="product-image-gallery">
                <div class="thumbnail-images">
                    <img src="images/<%= product.getP_image()%>" alt="썸네일 1" class="thumbnail active">
                </div>
            </div>


  
        </div>
   

    <div class="product-info">
                <h2 class="product-name"><%=product.getP_name()%></h2>
                <div class="product-price">
                    <span class="discount-price" id="price"><%=product.getP_price()%></span>
                </div>
                    <form name="add_cart_form" method="post" onsubmit="return add_cart();" action="cart_add_action.jsp">                    
                    <div class="option-group">
                  
					  <label for="color-select">색상:</label>
					  <select name="p_option" id="color-select" required>
					    <option value="">색상을 선택하세요</option>
					    <% if (productOption != null) { 
					         if (productOption.getOp1() != null && !productOption.getOp1().isEmpty()) { %>
					           <option value="<%= esc(productOption.getOp1()) %>"><%= esc(productOption.getOp1()) %></option>
					    <%   } 
					         if (productOption.getOp2() != null && !productOption.getOp2().isEmpty()) { %>
					           <option value="<%= esc(productOption.getOp2()) %>"><%= esc(productOption.getOp2()) %></option>
					    <%   } 
					         if (productOption.getOp3() != null && !productOption.getOp3().isEmpty()) { %>
					           <option value="<%= esc(productOption.getOp3()) %>"><%= esc(productOption.getOp3()) %></option>
					    <%   } 
					         if (productOption.getOp4() != null && !productOption.getOp4().isEmpty()) { %>
					           <option value="<%= esc(productOption.getOp4()) %>"><%= esc(productOption.getOp4()) %></option>
					    <%   } 
					       } else { %>
					       <option disabled>옵션 정보 없음</option>
					    <% } %>
					  </select>
						<input type="hidden" name="selected_option" value="<%=productOption. %>">
                        <label for="quantity-input">수량:</label>
                  <select name="cart_qty" onChange="javaScript:changeValue();">
                     <option value="1">1
                     <option value="2">2
                     <option value="3">3
                     <option value="4">4
                     <option value="5">5
                     <option value="6">6
                     <option value="7">7 
                     <option value="8">8
                     <option value="9">9
                     <option value="10">10
                  </select>                          
                    </div>
                  
                    
        </div>
            <div class="action-buttons">
               <input type="hidden" name=p_no value="<%=product.getP_no()%>"> 
                <button type="button" class="btn-add-to-cart" onClick="javascript:add_cart_popup_window(this.parentElement);">장바구니 담기</button>
                
                <button type="button" class="btn-buy-now" onClick="order_create_form();">주문하기</button>
                
                <button type="button" class="btn-wishlist" onClick="productList();">상품 리스트</button>
            </div>
           </form>
       </main>


        <!-- ===================== 리뷰 섹션 ===================== -->
        <section class="rv-wrap" id="reviewRoot" data-pno="<%=product.getP_no()%>">
          <div class="rv-summary">
            <div class="rv-score">
              <div class="rv-stars">
                <% for(int i=1;i<=5;i++){ %>
                  <span class='<%= (avg >= i) ? "on" : "" %>'>★</span>
                <% } %>
              </div>
              <div class="rv-total"><%= (total==0) ? "-" : String.format("%.1f", avg) %></div>
              <div class="rv-count"><%= total %>건 리뷰</div>
            </div>

            <div class="rv-histo">
              <% for(int s=5;s>=1;s--){ int cnt=bins[s]; int pct=(total==0)?0:(int)Math.round(cnt*100.0/total); %>
                <div class="bar-row">
                  <div class="label"><%= (s==5?"최고":s==4?"좋음":s==3?"보통":s==2?"별로":"나쁨") %></div>
                  <div class="bar"><span style="width:<%=pct%>%"></span></div>
                  <div class="val"><%= pct %>%</div>
                </div>
              <% } %>
              <div class="rv-tip">동일한 상품에 대한 리뷰로, 판매자마다 다를 수 있습니다.</div>
            </div>

            <div class="rv-thumbs">
              <% if (thumbList.isEmpty()) { %>
                <div class="thumb-empty">등록된 포토 리뷰가 없습니다.</div>
              <% } else { for (String u : thumbList) { %>
                <button class="thumb" type="button" data-img="<%=u%>"><img src="<%=u%>" alt="리뷰 사진"></button>
              <% } } %>
              <div class="thumb-more"><%= thumbList.size() %>+</div>
            </div>
          </div>

          <div class="rv-toolbar">
            <div class="left">
              <button class="btn small is-active" type="button" data-sort="best">베스트순</button>
              <button class="btn small" type="button" data-sort="new">최신순</button>
            </div>
            <div class="right">
              <input type="text" class="rv-search" placeholder="검색어를 입력하세요" />
              <select class="rv-filter">
                <option value="all">모든 별점</option>
                <option value="5">5점만</option>
                <option value="4">4점 이상</option>
                <option value="3">3점 이상</option>
                <option value="2">2점 이상</option>
                <option value="1">1점만</option>
              </select>
            </div>
          </div>

<div class="rv-list" id="rvList">
  <% if (total == 0) { %>
    <div class="rv-empty">아직 등록된 리뷰가 없습니다.</div>
  <% } else {
       for (Review r : reviews) {
         int rating = 1; 
         try { rating = Math.max(1, Math.min(5, r.getRe_rating())); } catch(Throwable ig){}
         String name    = (r.getRe_name()!=null)    ? r.getRe_name()    : "익명";
         String content = (r.getRe_content()!=null) ? r.getRe_content() : "";

         // reNo 안전 추출
         int reNo = 0; 
         try { reNo = r.getRe_no(); } catch(Throwable ig){}

         // 날짜 문자열 안전 추출 (리플렉션: 여러 후보 메서드 시도)
         String dateStr = "";
         try {
           String[] dateMethods = {"getRe_date","getReDate","getDate","getCreatedAt","getRegDate"};
           for (int di=0; di<dateMethods.length; di++) {
             try {
               java.lang.reflect.Method dm = r.getClass().getMethod(dateMethods[di]);
               Object dv = dm.invoke(r);
               if (dv != null) { dateStr = String.valueOf(dv); break; }
             } catch (Exception ignoreInner) {}
           }
         } catch (Exception ignoreOuter) {}

         // 이미지 리스트 안전 추출
         java.util.List<String> imgs = new java.util.ArrayList<String>();
         try {
           java.lang.reflect.Method gm = r.getClass().getMethod("getImageUrls");
           Object res = gm.invoke(r);
           if (res instanceof java.util.List) {
             for (Object uo : (java.util.List<?>)res) {
               if (uo != null) imgs.add(String.valueOf(uo));
             }
           }
         } catch(Throwable ig){}

         // 태그 문자열 안전 추출 (문자열 or 리스트 모두 대응)
         String tags = null;
         try {
           String[] tagMethods = {"getTags","getRe_tags","getTagString","getTagList"};
           for (int ti=0; ti<tagMethods.length; ti++) {
             try {
               java.lang.reflect.Method tm = r.getClass().getMethod(tagMethods[ti]);
               Object tv = tm.invoke(r);
               if (tv != null) {
                 if (tv instanceof java.util.List) {
                   StringBuilder sb = new StringBuilder();
                   for (Object o : (java.util.List<?>) tv) {
                     if (o != null) { if (sb.length()>0) sb.append(","); sb.append(String.valueOf(o)); }
                   }
                   tags = sb.toString();
                 } else {
                   tags = String.valueOf(tv);
                 }
                 break;
               }
             } catch (Exception ignoreInner) {}
           }
         } catch (Exception ignoreOuter) {}
  %>

    <article class="rv-card" data-rating="<%=rating%>">
      <div class="rv-meta">
        <div class="user"><%= esc(name) %></div>
        <div class="badge">TOP10</div>
        <div class="date"><%= esc(dateStr) %></div>
      </div>

      <div class="rv-starline">
        <span class="stars">
          <% for (int i=1;i<=5;i++){ %>
            <span class='<%= (i<=rating) ? "on" : "off" %>'>★</span>
          <% } %>
        </span>
      </div>

      <% if(!imgs.isEmpty()){ %>
      <div class="rv-photos">
        <% for(String u : imgs){ %>
          <a href="<%=u%>" target="_blank" class="ph"><img src="<%=u%>" alt="리뷰 이미지"></a>
        <% } %>
      </div>
      <% } %>

      <div class="rv-text"><%= esc(content).replace("\n","<br/>") %></div>

      <div class="rv-tags">
        <% 
          if (tags != null && tags.trim().length() > 0) {
            String[] parts = tags.split(",");
            for (int ti=0; ti<parts.length; ti++) {
              String t = parts[ti];
        %>
          <span class="tag"><%= esc(t.trim()) %></span>
        <%   }
          } 
        %>
      </div>

      <div class="rv-actions">
        <form method="post" action="review_helpful_action.jsp" class="help-form">
          <input type="hidden" name="re_no" value="<%=reNo%>"/>
        </form>
      </div>
    </article>

  <%   } // end for
     } // end else %>
</div>

        </section>
        <!-- =================== /리뷰 섹션 =================== -->



  <script type="text/javascript">
    // 간단 정렬/검색/필터 (백틱/템플릿리터럴 사용 안 함)
    (function(){
      var root = document.getElementById('reviewRoot'); if(!root) return;
      var list = document.getElementById('rvList');
      var btns = root.querySelectorAll('.rv-toolbar .btn');
      var search = root.querySelector('.rv-search');
      var filter = root.querySelector('.rv-filter');

      function items(){ return Array.prototype.slice.call(list.querySelectorAll('.rv-card')); }
      function apply(){
        var q = (search && search.value) ? search.value.toLowerCase() : '';
        var f = (filter && filter.value) ? filter.value : 'all';
        items().forEach(function(it){
          var rating = parseInt(it.getAttribute('data-rating')||'0',10);
          var txtEl = it.querySelector('.rv-text');
          var text = (txtEl ? txtEl.innerText : '').toLowerCase();
          var ok = true;
          if(q && text.indexOf(q) === -1) ok = false;
          if(f !== 'all'){
            if (f === '1') ok = ok && (rating === 1);
            else ok = ok && (rating >= parseInt(f,10));
          }
          it.style.display = ok ? '' : 'none';
        });
      }
      function sort(by){
        var arr = items();
        arr.sort(function(a,b){
          if(by === 'new'){
            var da = (a.querySelector('.date')||{}).innerText || '';
            var db = (b.querySelector('.date')||{}).innerText || '';
            return db.localeCompare(da);
          }else{
            var ra = parseInt(a.getAttribute('data-rating')||'0',10);
            var rb = parseInt(b.getAttribute('data-rating')||'0',10);
            return rb - ra;
          }
        });
        arr.forEach(function(n){ list.appendChild(n); });
      }
      Array.prototype.forEach.call(btns,function(b){
        b.addEventListener('click',function(){
          Array.prototype.forEach.call(btns,function(x){ x.classList.remove('is-active'); });
          b.classList.add('is-active');
          sort(b.getAttribute('data-sort'));
          apply();
        });
      });
      if (search) search.addEventListener('input', apply);
      if (filter) filter.addEventListener('change', apply);
      sort('best'); apply();
    })();
  </script>
   <div class="product-description">
                    <div>상품 상세 설명</div>
                    <div class="images_box_detail"><img src="images/<%= product.getP_desc()%>" alt="썸네일 1" >
                 </div>
                  </div>
                 <jsp:include page="footer.jsp" />
</body>
</html>
