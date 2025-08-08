<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page session="true" %>
<%@ page language="java" contentType="text/html;charset=utf-8" %>

<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="utf-8">
  <meta content="width=device-width, initial-scale=1.0" name="viewport">
  <title>FitMeal - 건강과 식사 조합</title>
  <meta name="description" content="">
  <meta name="keywords" content="">

  <!-- Favicons -->
  <link href="/img/favicon.png" rel="icon">
  <link href="/img/apple-touch-icon.png" rel="apple-touch-icon">

  <!-- Fonts -->
  <link href="https://fonts.googleapis.com" rel="preconnect">
  <link href="https://fonts.gstatic.com" rel="preconnect" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Roboto:ital,wght@0,100;0,300;0,400;0,500;0,700;0,900;1,100;1,300;1,400;1,500;1,700;1,900&family=Poppins:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&display=swap" rel="stylesheet">

  <!-- Vendor CSS Files -->
  <link href="/vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">
  <link href="/vendor/bootstrap-icons/bootstrap-icons.css" rel="stylesheet">
  <link href="/vendor/aos/aos.css" rel="stylesheet">
  <link href="/vendor/fontawesome-free/css/all.min.css" rel="stylesheet">
  <link href="/vendor/glightbox/css/glightbox.min.css" rel="stylesheet">
  <link href="/vendor/swiper/swiper-bundle.min.css" rel="stylesheet">

  <!-- Main CSS File -->
  <link href="/css/main.css" rel="stylesheet">
  
  <script>
      function checkAllAgree() {
        const requiredCheckboxes = [
          document.getElementById('term1'),
          document.getElementById('term2')
        ];
        const button = document.getElementById('nextBtn');
        const allChecked = requiredCheckboxes.every(cb => cb.checked);
        button.disabled = !allChecked;
      }
    </script>

  <!-- =======================================================
  * Template Name: Logis
  * Template URL: https://bootstrapmade.com/logis-bootstrap-logistics-website-template/
  * Updated: Aug 07 2024 with Bootstrap v5.3.3
  * Author: BootstrapMade.com
  * License: https://bootstrapmade.com/license/
  ======================================================== -->
</head>

<body class="term-page">

  <header id="header" class="header d-flex align-items-center fixed-top">
    <div class="container-fluid container-xl position-relative d-flex align-items-center">

      <a href="/" class="logo d-flex align-items-center me-auto">
        <!-- Uncomment the line below if you also wish to use an image logo -->
        <!-- <img src="/img/logo.png" alt=""> -->
        <h1 class="sitename">FitMeal</h1>
      </a>

      <nav id="navmenu" class="navmenu">
        <ul>
			<c:if test="${sessionScope.loginUser != null && sessionScope.loginUser.admin}">
				<li>
					<a href="/adminpage" style="color: red; font-weight: bold;">관리자 페이지</a>
				</li>
			</c:if>
          <li><a href="/">홈<br></a></li>
		  <li><a href="/plan-setting">목표 설정</a></li>
		  <li><a href="/statistics">통계</a></li>
		  <li class="dropdown"><a href="#"><span>식단 관리</span> <i class="bi bi-chevron-down toggle-dropdown"></i></a>
		  	<ul>
		  		<li><a href="/diet-report">식단 리포트</a></li>
				<li><a href="/diet-share">식단 공유</a></li>
		  	</ul>
		  </li>
		  <li class="dropdown"><a href="#"><span>운동 관리</span> <i class="bi bi-chevron-down toggle-dropdown"></i></a>
		  	<ul>
		  		<li><a href="/health-report">운동 보고서</a></li>
		  		<li><a href="/health-community">운동 커뮤니티</a></li>
		  		<li><a href="/health-teaching">1:1 티칭</a></li>
		  	</ul>
		  </li>
          <li><a href="/contact">문의</a></li>
		  <li><a href="/mypage">마이페이지</a></li>
        </ul>
        <i class="mobile-nav-toggle d-xl-none bi bi-list"></i>
      </nav>

	  <c:choose>
	    <c:when test="${not empty sessionScope.loginUser}">
	      <a class="btn-getstarted" href="/logout">로그아웃</a>
	    </c:when>
	    <c:otherwise>
	      <a class="btn-getstarted" href="/login">로그인</a>
	    </c:otherwise>
	  </c:choose>

    </div>
  </header>

  <main class="main">

    <!-- Page Title -->
    <div class="page-title dark-background" data-aos="fade" style="background-image: url(/img/page-title-bg.jpg);">
      <div class="container position-relative">
        <h1>약관 동의</h1>
        <p>회원가입하기 위해 약관에 동의해주세요.</p>
        <nav class="breadcrumbs">
          <ol>
            <li><a href="/">홈</a></li>
            <li class="current">약관 동의</li>
          </ol>
        </nav>
      </div>
    </div><!-- End Page Title -->

	<!-- Term Section -->
	<section id="term" class="term section">
		<div class="container d-flex justify-content-center align-items-center" style="min-height: 80vh;">
		        <div class="card shadow p-5" style="max-width: 600px; width: 100%;">
		          <h2 class="text-center mb-4 text-primary fw-bold">약관에 동의해주세요</h2>
				  
				  <div class="text-center mb-3">
				    <span>이미 계정이 있으신가요?</span>
				    <a href="/login" class="text-decoration-none text-primary fw-semibold">로그인하러 가기</a>
				  </div>

		          <div class="mb-3">
		            <h5>이용약관</h5>
		            <div class="border p-3 mb-2" style="height: 120px; overflow-y: auto; font-size: 0.9rem;">
						[제1조 목적]
						이 약관은 FitMeal(이하 '회사')가 제공하는 서비스를 이용함에 있어 회사와 이용자 간의 권리, 의무 및 책임사항을 규정함을 목적으로 합니다.

						[제2조 서비스 이용]
						이용자는 본 약관에 동의함으로써 회사가 제공하는 모든 서비스를 이용할 수 있습니다. 단, 회사는 사전 고지 없이 서비스의 일부를 변경하거나 중단할 수 있습니다.

						[제3조 이용자의 의무]
						이용자는 회사의 사전 서면 동의 없이 서비스의 일부 또는 전부를 제3자에게 제공, 재판매할 수 없습니다. 또한 타인의 정보를 도용하거나 허위 정보를 제공할 수 없습니다.

						[제4조 계약 해지]
						이용자는 언제든지 서비스 탈퇴를 요청할 수 있으며, 회사는 관련 법령에 따라 필요한 정보를 보관할 수 있습니다.

						(이하 생략)
		            </div>
		            <div class="form-check">
		              <input class="form-check-input term-check" type="checkbox" id="term1" onchange="checkAllAgree()">
		              <label class="form-check-label" for="term1">이용약관에 동의합니다.</label>
		            </div>
		          </div>

		          <div class="mb-3">
		            <h5>개인정보 수집 및 이용</h5>
		            <div class="border p-3 mb-2" style="height: 120px; overflow-y: auto; font-size: 0.9rem;">
						[수집 항목]
						- 필수: 이메일, 비밀번호, 이름, 키, 몸무게
						- 선택: 마케팅 수신 여부

						[수집 목적]
						- 회원 관리: 본인확인, 회원제 서비스 제공
						- 건강관리 정보 분석 및 맞춤형 리포트 제공

						[보유 및 이용기간]
						- 회원 탈퇴 시까지 보관하며, 관련 법령에 따라 최대 5년간 보관될 수 있습니다.

						※ 위 개인정보 제공에 동의하지 않으실 경우, 회원가입이 제한될 수 있습니다.
		            </div>
		            <div class="form-check">
		              <input class="form-check-input term-check" type="checkbox" id="term2" onchange="checkAllAgree()">
		              <label class="form-check-label" for="term2">개인정보 수집 및 이용에 동의합니다.</label>
		            </div>
		          </div>

		          <div class="mb-3">
		            <h5>마케팅 수신 동의 (선택)</h5>
		            <div class="border p-3 mb-2" style="height: 100px; overflow-y: auto; font-size: 0.9rem;">
						[수신 항목]
						- 이메일, 문자(SMS)를 통한 광고성 정보 수신

						[활용 목적]
						- 이벤트 및 혜택 정보 안내
						- 신규 서비스 출시 정보 제공

						[수신 거부 안내]
						- 회원은 언제든지 마케팅 수신 동의를 철회할 수 있습니다.

						※ 본 항목은 선택사항이며, 동의하지 않더라도 서비스 이용에는 제한이 없습니다.
		            </div>
		            <div class="form-check">
		              <input class="form-check-input term-check" type="checkbox" id="term3" onchange="checkAllAgree()">
		              <label class="form-check-label" for="term3">마케팅 정보 수신에 동의합니다. (선택)</label>
		            </div>
		          </div>

		          <div class="text-center mt-4">
		            <button id="nextBtn" class="btn btn-primary w-100 fw-bold" onclick="location.href='/signup'" disabled>다음</button>
		          </div>
		        </div>
		      </div>
	</section>

  </main>

  <footer id="footer" class="footer dark-background">
      <div class="container footer-top">
        <div class="row gy-4 justify-content-between">

          <div class="col-lg-4 col-md-12 footer-about">
            <a href="/" class="logo d-flex align-items-center">
              <span class="sitename">FitMeal</span>
            </a>
            <p>회원가입하고 사이트에서 유용한 정보를 얻어가세요.</p>
  		  <p>도움이 필요하면 언제든지 문의해주세요.</p>
            <div class="social-links d-flex mt-4">
              <a href="/contact"><i class="bi bi-twitter-x"></i></a>
              <a href="/contact"><i class="bi bi-facebook"></i></a>
              <a href="/contact"><i class="bi bi-instagram"></i></a>
              <a href="/contact"><i class="bi bi-linkedin"></i></a>
            </div>
          </div>

		  <div class="col-lg-4 col-md-6 footer-links">
		    <h4>관리자가 추천하는 페이지</h4>
		    <ul>
		      <li><a href="/diet-report">식단 리포트</a></li>
		      <li><a href="/diet-share">식단 공유</a></li>
		      <li><a href="/health-report">운동 보고서</a></li>
		      <li><a href="/health-community">운동 커뮤니티</a></li>
		      <li><a href="/statistics">통계</a></li>
		    </ul>
		  </div>

          <div class="col-lg-4 col-md-6 footer-contact text-md-start">
            <h4>궁금하신 점은 문의주세요</h4>
            <p>북악관 6층</p>
            <p>성북구 서경로 124</p>
            <p>서울시, 대한민국</p>
            <p class="mt-4"><strong>Phone:</strong> <span>02-940-7114</span></p>
            <p><strong>Email:</strong> <span>icomksh@skuniv.ac.kr</span></p>
          </div>

      <div class="container copyright text-center mt-4">
        <p>© <span>Copyright</span> <strong class="px-1 sitename">Logis</strong> <span>All Rights Reserved</span></p>
        <div class="credits">
          <!-- All the links in the footer should remain intact. -->
          <!-- You can delete the links only if you've purchased the pro version. -->
          <!-- Licensing information: https://bootstrapmade.com/license/ -->
          <!-- Purchase the pro version with working PHP/AJAX contact form: [buy-url] -->
          Designed by <a href="https://bootstrapmade.com/">BootstrapMade</a>
        </div>
      </div>

    </footer>

  <!-- Scroll Top -->
  <a href="#" id="scroll-top" class="scroll-top d-flex align-items-center justify-content-center"><i class="bi bi-arrow-up-short"></i></a>

  <!-- Preloader -->
  <div id="preloader"></div>

  <!-- Vendor JS Files -->
  <script src="/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
  <script src="/vendor/php-email-form/validate.js"></script>
  <script src="/vendor/aos/aos.js"></script>
  <script src="/vendor/purecounter/purecounter_vanilla.js"></script>
  <script src="/vendor/glightbox/js/glightbox.min.js"></script>
  <script src="/vendor/swiper/swiper-bundle.min.js"></script>

  <!-- Main JS File -->
  <script src="/js/main.js"></script>

</body>

</html>