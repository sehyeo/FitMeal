<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page session="true" %>
<%@ page language="java" contentType="text/html;charset=utf-8" %>

<%
  // 이전 페이지에서 받은 값 세션에 저장
  session.setAttribute("email", request.getParameter("email"));
  session.setAttribute("password", request.getParameter("password"));
  session.setAttribute("name", request.getParameter("name"));
  session.setAttribute("height", request.getParameter("height"));
  session.setAttribute("weight", request.getParameter("weight"));
%>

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
 
  
  <!-- =======================================================
  * Template Name: Logis
  * Template URL: https://bootstrapmade.com/logis-bootstrap-logistics-website-template/
  * Updated: Aug 07 2024 with Bootstrap v5.3.3
  * Author: BootstrapMade.com
  * License: https://bootstrapmade.com/license/
  ======================================================== -->
</head>

<body class="signup-onboarding-page">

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
        <h1>회원가입-온보딩</h1>
        <p>서비스를 사용하기 전 회원님의 목표를 설정해드릴게요. 마이페이지에서 언제든지 수정 가능합니다. </p>
        <nav class="breadcrumbs">
          <ol>
            <li><a href="/">홈</a></li>
            <li class="current">회원가입-온보딩</li>
          </ol>
        </nav>
      </div>
    </div><!-- End Page Title -->

	<!-- Signup-onboarding Section -->
	<section id="signup-onboarding" class="signup onboarding section">
	  <div class="container d-flex justify-content-center align-items-center" style="min-height: 80vh;">
	    <div class="card shadow p-5" style="max-width: 500px; width: 100%;">
	      <h3 class="text-center mb-2 text-primary fw-bold">🎯 목표 체중과 운동 빈도에</h2>
			<h3 class="text-center mb-2 text-primary fw-bold">답변해주세요!</h2>
		  		  
	      <form action="/signupAction" method="post">
			<div class="container d-flex justify-content-center align-items-center" style="min-height: 80vh;">
			  <div class="card shadow p-4" style="max-width: 500px; width: 100%;">

			    <form action="/signupAction" method="post">
					<div class="mb-3">
					  <label class="form-label">목표 체중이 어떻게 되시나요?</label>
					  <input type="number" class="form-control" id="targetWeight" name="targetWeight" required>
					</div>

					<div class="mb-3">
					  <label class="form-label">운동을 자주 하시나요?</label>
					  <div class="d-flex justify-content-between flex-wrap gap-2">
					    <input type="radio" class="btn-check" name="exerciseFrequency" id="rarely" value="거의 안함" autocomplete="off" required>
					    <label class="btn btn-outline-secondary" for="rarely">거의 안함</label>

					    <input type="radio" class="btn-check" name="exerciseFrequency" id="sometimes" value="가끔" autocomplete="off">
					    <label class="btn btn-outline-secondary" for="sometimes">가끔</label>

					    <input type="radio" class="btn-check" name="exerciseFrequency" id="often" value="자주" autocomplete="off">
					    <label class="btn btn-outline-secondary" for="often">자주</label>

					    <input type="radio" class="btn-check" name="exerciseFrequency" id="always" value="항상" autocomplete="off">
					    <label class="btn btn-outline-secondary" for="always">항상</label>
					  </div>
					</div>

				  <div id="exerciseMessage" class="mt-3 text-center fw-semibold text-success"></div>
			      <button type="submit" class="btn btn-success w-100 fw-bold">회원가입</button>
			    </form>
			  </div>
			</div>
	      </form>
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
  
  <script>
    // 운동 빈도에 따라 메시지를 설정
  	const messages = {
  	  "거의 안함": "💡 오늘부터 가볍게 시작해보는 건 어때요? 작은 습관이 큰 변화를 만들어요!",
  	  "가끔": "🙌 가끔이라도 운동하는 건 멋진 시작이에요. 꾸준함으로 이어가볼까요?",
  	  "자주": "🔥 자주 운동하시는 모습, 정말 대단해요! 계속해서 건강 챙겨요!",
  	  "항상": "🏆 항상 꾸준히 운동하는 당신, 이미 건강 챔피언이네요!"
  	};

      const radios = document.querySelectorAll("input[name='exerciseFrequency']");
      const messageBox = document.getElementById("exerciseMessage");

      radios.forEach(radio => {
        radio.addEventListener("change", (e) => {
          const value = e.target.value;
          messageBox.textContent = messages[value] || "";
        });
      });
    </script>
  
</body>

</html>