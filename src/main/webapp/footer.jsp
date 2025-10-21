<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<link rel=stylesheet href="css/footer.css" type="text/css"> 
<footer class="footer">




  <!-- 하단 정보 -->
  <div class="footer-bottom">
    <p>&copy; 2025 ELECTRONIC GOODS Corporation. All rights reserved.</p>
    <p>서울특별시 강남구 테헤란로 123 | 사업자등록번호: 123-45-67890 | 고객센터: 1234-5678</p>
  </div>

</footer>
<!-- Back to Top 버튼 (푸터 밖) -->
<button id="backToTop" title="Top">↑</button>

<script>
  // DOM 로딩 후 실행
  document.addEventListener("DOMContentLoaded", function() {
    const backToTop = document.getElementById("backToTop");
    backToTop.style.display = "none"; // 초기 숨김

    window.addEventListener("scroll", function() {
      if (document.body.scrollTop > 200 || document.documentElement.scrollTop > 200) {
        backToTop.style.display = "flex";
      } else {
        backToTop.style.display = "none";
      }
    });

    backToTop.addEventListener("click", function() {
      window.scrollTo({ top: 0, behavior: "smooth" });
    });
  });
</script>