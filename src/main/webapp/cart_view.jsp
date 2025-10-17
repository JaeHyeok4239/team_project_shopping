<%@page import="java.util.List"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="com.itwill.shopping.cart.Cart"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.itwill.shopping.cart.CartService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@include file="login_check.jsp" %>

<%
      CartService cartService=new CartService();
      List<Cart> cartList = cartService.getCartItemByUserId(sUserId);
%>    

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<title>장바구니</title>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<link rel=stylesheet href="css/styles.css" type="text/css">
<link rel=stylesheet href="css/shop.css" type="text/css">
 
<style>
    :root{
      --bg:#0B0F19;          /* 딥 블랙(배경) */
      --panel:#0F1526;       /* 카드 배경 */
      --line:#1c2440;        /* 라인 */
      --text:#E5EAF5;        /* 본문 텍스트 */
      --muted:#9FB0D9;       /* 보조 텍스트 */
      --blue:#2563EB;        /* 포인트 블루 */
      --blue-600:#1d4ed8;
      --danger:#ef4444;
      --danger-600:#dc2626;
      --ghost:#111522;
      --focus:#3b82f6;
    }
    *{box-sizing:border-box}
    html,body{margin:0}
    body{
      background:var(--bg);
      color:var(--text);
      font-family: "Noto Sans KR", system-ui, -apple-system, Segoe UI, Roboto, Arial, "Apple SD Gothic Neo", "Malgun Gothic", sans-serif;
      letter-spacing:-0.2px;
    }
    a{color:inherit;text-decoration:none}
    img{display:block;max-width:100%}

    .wrap{max-width:1120px;margin:0 auto;padding:0 20px}

    /* Topbar */
    .topbar{background:#000; border-bottom:1px solid #0d1322}
    .topbar .wrap{display:flex;align-items:center;justify-content:space-between;height:56px}
    .logo{font-weight:800;letter-spacing:3px}
    .crumb{font-size:13px;color:#aab3cc}

    /* Page head */
    .page-head{display:flex;align-items:flex-end;justify-content:space-between;gap:16px;padding:28px 0 10px}
    .title{font-size:28px;font-weight:800}
    .subtitle{font-size:14px;color:var(--muted)}
    .actions{display:flex;gap:10px;flex-wrap:wrap}

    /* Buttons */
    .btn{
      display:inline-flex;align-items:center;justify-content:center;gap:8px;
      padding:10px 14px;border-radius:10px;border:1px solid transparent;
      background:var(--ghost); color:var(--text); cursor:pointer; transition:.15s ease;
      font-weight:700; font-size:14px;
    }
    .btn:hover{filter:brightness(1.05)}
    .btn-primary{background:var(--blue); color:#fff}
    .btn-primary:hover{background:var(--blue-600)}
    .btn-outline{background:transparent;border-color:var(--line)}
    .btn-danger{background:var(--danger); color:#fff}
    .btn-danger:hover{background:var(--danger-600)}
    .btn-ghost{background:transparent;border-color:var(--line)}
    .btn:focus{outline:2px solid var(--focus); outline-offset:2px}

    /* Empty */
    .empty{
      background:var(--panel); border:1px solid var(--line); border-radius:16px;
      padding:40px 24px; text-align:center; margin:16px 0 24px;
    }
    .empty-title{font-size:20px;font-weight:800;margin:0 0 6px}
    .empty-desc{color:var(--muted);margin:0 0 16px}

    /* Cart list (cards) */
    .cart-grid{
      display:grid; grid-template-columns:1fr; gap:12px; margin:12px 0 20px;
    }
    @media(min-width:700px){
      .cart-grid{ grid-template-columns:1fr 1fr; }
    }
    .card{
      background:var(--panel); border:1px solid var(--line); border-radius:16px;
      padding:14px; display:grid; grid-template-columns:90px 1fr auto;
      gap:16px; align-items:center;
    }
    .thumb{
      width:90px;height:90px;border:1px solid var(--line);border-radius:12px;overflow:hidden;background:#0c1224;
    }
    .meta{display:flex;flex-direction:column;gap:8px}
    .name{font-weight:800}
    .muted{color:var(--muted);font-size:13px}
    .sku{letter-spacing:0}
    .price-col{display:flex;flex-direction:column;align-items:flex-end;gap:10px}
    .price{font-weight:900;font-size:16px}

    /* 수량 변경 UI */
    .qty-form{display:flex;align-items:center;gap:6px;flex-wrap:wrap}
    .qty-control{display:inline-flex;align-items:center;border:1px solid var(--line);border-radius:8px;overflow:hidden;background:#0c1224}
    .qty-btn{width:34px;height:34px;border:0;background:transparent;color:var(--text);cursor:pointer;font-size:18px;line-height:1}
    .qty-btn:hover{background:#121a32}
    .qty-input{width:56px;height:34px;border:0;text-align:center;font-weight:700;background:transparent;color:var(--text)}
    .qty-input:focus{outline:2px solid var(--focus);outline-offset:0}

    /* Summary bar */
    .summary{
      position:sticky; bottom:0;
      background:rgba(10,14,26,.9); backdrop-filter:saturate(160%) blur(8px);
      border-top:1px solid var(--line);
    }
    .sum-row{display:flex;align-items:center;justify-content:space-between;gap:16px;padding:14px 0}
    .chips{display:flex;gap:10px;flex-wrap:wrap}
    .chip{
      display:inline-flex;align-items:center;gap:6px;
      border:1px solid var(--line); border-radius:999px; padding:8px 12px;
      color:var(--muted); background:#0c1224; font-size:13px;
    }
    .chip b{color:#fff}
    .sum-actions{display:flex;gap:10px}
  </style>
<script type="text/javascript">
	/*
	장바구니 비우기 [anchor 클릭시 cart 전체삭제요청 서버로전송]
	*/
	function cart_delete_action() {
		document.cart_delete_form.method='POST';
		document.cart_delete_form.action='cart_delete_action.jsp';
		document.cart_delete_form.submit();
	}

	/*
	주문폼요청 [anchor클릭시 데이타베이스 카트전체의제품을 주문하기위한 주문폼을보여주기]    
	 */
	function cart_view_form_order_submit(){
		document.cart_view_form.method='POST';
		document.cart_view_form.buyType.value='cart';
		document.cart_view_form.action='order_create_form.jsp';
		document.cart_view_form.submit();
	}
	
</script>
</head>
<body>

  <!-- 상단 헤더 -->
  <header class="topbar">
    <div class="wrap">
      <h1 class="logo">SHOP</h1>
      <nav class="crumb">HOME / CART</nav>
    </div>
  </header>

  <!-- 전체 비우기/주문 폼 (PRG용) -->
  <form id="clearForm" action="cart_delete_action.jsp" method="post"></form>
  <form id="orderForm" action="order_create_form.jsp" method="post">
    <input type="hidden" name="buyType" value="cart">
  </form>

  <main class="wrap">
    <!-- 페이지 헤더 -->
    <section class="page-head">
      <div>
        <h2 class="title">장바구니</h2>
        <p class="subtitle">주문 전 담아둔 상품을 확인하세요.</p>
      </div>
      <div class="actions">
        <a href="product_list.jsp" class="btn btn-outline">계속 구경하기</a>
        <button type="button" class="btn btn-primary" onclick="submitOrder()">주문하기</button>
        <button type="button" class="btn btn-danger" onclick="clearCart()">비우기</button>
      </div>
    </section>

    <!-- ▼ 여기서는 샘플 2개 아이템을 넣었습니다. 서버에서 반복 렌더링하세요. -->
    <section class="cart-grid" id="cartGrid">
      <!-- 카드 1 -->
      <article class="card" data-cno="101">
        <div class="thumb">
          <img src="image/sample1.jpg" alt="무선 헤드폰 WH-1000XM5">
        </div>
        <div class="meta">
          <a class="name" href="product_detail.jsp?p_no=5001">무선 헤드폰 WH-1000XM5</a>
          <form class="qty-form" action="cart_update_item_action.jsp" method="post" onsubmit="return validateQty(this);">
            <input type="hidden" name="c_no" value="101">
            <div class="qty-control" data-min="1" data-max="99">
              <button type="button" class="qty-btn" onclick="changeQty(this,-1)">−</button>
              <input class="qty-input" type="number" name="qty" value="1" min="1" max="99" inputmode="numeric" pattern="[0-9]*" oninput="clampQty(this)">
              <button type="button" class="qty-btn" onclick="changeQty(this,1)">+</button>
            </div>
            <button type="submit" class="btn btn-outline">업데이트</button>
          </form>
          <p class="sku muted">상품번호 5001</p>
        </div>
        <div class="price-col">
          <div class="price" data-price="499000">499,000원</div>
          <form action="cart_delete_item_action.jsp" method="post">
            <input type="hidden" name="cart_no" value="101">
            <button type="submit" class="btn btn-ghost">삭제</button>
          </form>
        </div>
      </article>

      <!-- 카드 2 -->
      <article class="card" data-cno="102">
        <div class="thumb">
          <img src="image/sample2.jpg" alt="풀프레임 카메라 α7C II">
        </div>
        <div class="meta">
          <a class="name" href="product_detail.jsp?p_no=5002">풀프레임 카메라 α7C II</a>
          <form class="qty-form" action="cart_update_item_action.jsp" method="post" onsubmit="return validateQty(this);">
            <input type="hidden" name="c_no" value="102">
            <div class="qty-control" data-min="1" data-max="99">
              <button type="button" class="qty-btn" onclick="changeQty(this,-1)">−</button>
              <input class="qty-input" type="number" name="qty" value="2" min="1" max="99" inputmode="numeric" pattern="[0-9]*" oninput="clampQty(this)">
              <button type="button" class="qty-btn" onclick="changeQty(this,1)">+</button>
            </div>
            <button type="submit" class="btn btn-outline">업데이트</button>
          </form>
          <p class="sku muted">상품번호 5002</p>
        </div>
        <div class="price-col">
          <div class="price" data-price="2699000">2,699,000원</div>
          <form action="cart_delete_item_action.jsp" method="post">
            <input type="hidden" name="cart_no" value="102">
            <button type="submit" class="btn btn-ghost">삭제</button>
          </form>
        </div>
      </article>
    </section>

  </main>

  <!-- 요약 바 -->
  <footer class="summary">
    <div class="wrap sum-row">
      <div class="chips">
        <span class="chip">담긴 상품 <b id="sumCount">2</b>개</span>
        <span class="chip">총 주문금액 <b id="sumPrice">3,198,000</b>원</span>
      </div>
      <div class="sum-actions">
        <a href="product_list.jsp" class="btn btn-outline">더 담기</a>
        <button type="button" class="btn btn-primary" onclick="submitOrder()">주문하기</button>
        <button type="button" class="btn btn-danger" onclick="clearCart()">비우기</button>
      </div>
    </div>
  </footer>

  <script>
    /* 전체 비우기 / 주문 */
    function clearCart(){
      if(!confirm('장바구니를 모두 비우시겠어요?')) return;
      document.getElementById('clearForm').submit();
    }
    function submitOrder(){
      document.getElementById('orderForm').submit();
    }

    /* 수량 변경 유틸 */
    function clampQty(input){
      var min = parseInt(input.min||'1',10), max = parseInt(input.max||'99',10), v = parseInt(input.value||'0',10);
      if(isNaN(v)) v = min;
      if(v < min) v = min;
      if(v > max) v = max;
      input.value = v;
    }
    function changeQty(btn, delta){
      var wrap = btn.closest('.qty-control');
      var input = wrap.querySelector('.qty-input');
      input.value = (parseInt(input.value||'0',10) + delta);
      clampQty(input);
    }
    function validateQty(form){
      var input = form.querySelector('.qty-input');
      clampQty(input);
      if(parseInt(input.value,10) <= 0){
        alert('수량은 1 이상이어야 합니다.');
        return false;
      }
      return true;
    }

    /* (옵션) 프론트에서 합계 갱신 - 데모용 */
    function formatNumber(n){return n.toString().replace(/\B(?=(\d{3})+(?!\d))/g,',');}
    function recalc(){
      var cards = document.querySelectorAll('.card');
      var count = 0, total = 0;
      cards.forEach(function(card){
        var qty = card.querySelector('.qty-input') ? parseInt(card.querySelector('.qty-input').value,10) || 0 : 0;
        var price = parseInt(card.querySelector('.price').dataset.price,10) || 0;
        count += (qty>0?1:0);
        total += price;
      });
      document.getElementById('sumCount').textContent = cards.length;
      document.getElementById('sumPrice').textContent = formatNumber(total);
    }
    // 데모용 합계 계산 초기화
    recalc();
  </script>
</body>
</html>