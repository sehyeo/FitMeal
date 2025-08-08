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

  <style>
          body {
              font-family: Arial, sans-serif;
          }

          .mypage-container {
              display: flex;
              flex-direction: column;
              align-items: center;
              margin: 40px auto;
              width: 600px;
          }

          .info-box {
              width: 100%;
              background: #f9f9f9;
              border-radius: 10px;
              padding: 20px;
              margin-bottom: 20px;
          }

          .info-box h2 {
              margin-bottom: 15px;
          }

          .info-row {
              display: flex;
              justify-content: space-between;
              margin-bottom: 10px;
          }

          .info-label {
              font-weight: bold;
              color: #333;
          }

          .info-value {
              color: #555;
          }
      </style>
  <!-- =======================================================
  * Template Name: Logis
  * Template URL: https://bootstrapmade.com/logis-bootstrap-logistics-website-template/
  * Updated: Aug 07 2024 with Bootstrap v5.3.3
  * Author: BootstrapMade.com
  * License: https://bootstrapmade.com/license/
  ======================================================== -->
</head>

<body class="mypage-edit-page">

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
        <h1>마이페이지 - 정보 수정</h1>
        <p>회원님의 정보를 수정합니다.</p>
        <nav class="breadcrumbs">
          <ol>
            <li><a href="/">홈</a></li>
            <li class="current">마이페이지 - 정보 수정</li>
          </ol>
        </nav>
      </div>
    </div><!-- End Page Title -->

	<!-- MyPage Section -->
	<section id="mypage-edit" class="mypage edit section">
			<div class="container d-flex align-items-start gap-5" style="min-height: 80vh; padding-left: 150px;">
				<div style="min-width: 200px;">
				      <div class="card p-3">
				        <h5 class="fw-bold mb-3">마이메뉴</h5>
				        <ul class="list-unstyled">
				          <li><a href="/mypage" class="text-decoration-none d-block mb-2">기본 정보</a></li>
				          <li><a href="/mypage/mypage-teaching" class="text-decoration-none d-block mb-2">참여한 1:1 티칭</a></li>
				          <li><a href="/mypage/mypage-saved" class="text-decoration-none d-block mb-2">저장한 게시물</a></li>
						  <li><a href="/mypage/mypage-diet" class="text-decoration-none d-block mb-2">좋아요한 식단</a></li>
						  <li><a href="/mypage/mypage-contact" class="text-decoration-none d-block mb-2">문의 내역</a></li>
				        </ul>
				      </div>
				    </div>
							  
					<div class="card shadow p-5" style="max-width: 600px; width: 100%;">
			          <h2 class="text-center mb-4 text-primary fw-bold">마이페이지 - 정보 수정</h2>
				  
				  <form action="/mypage/edit" method="post" class="p-4 bg-light rounded">
				      <div class="mb-3">
				          <label>이름</label>
				          <input type="text" name="name" class="form-control" value="${user.name}" required>
				      </div>
					  <div class="mb-3">
					          <label>성별</label>
					          <select name="gender" class="form-select" required>
					              <option value="남자" ${user.gender == '남자' ? 'selected' : ''}>남자</option>
					              <option value="여자" ${user.gender == '여자' ? 'selected' : ''}>여자</option>
					          </select>
					  </div>
					  <div class="mb-3">
					          <label>연령대</label>
					          <select name="ageGroup" class="form-select" required>
					              <option value="10대" ${user.ageGroup == '10대' ? 'selected' : ''}>10대</option>
					              <option value="20대" ${user.ageGroup == '20대' ? 'selected' : ''}>20대</option>
					              <option value="30대" ${user.ageGroup == '30대' ? 'selected' : ''}>30대</option>
					              <option value="40대" ${user.ageGroup == '40대' ? 'selected' : ''}>40대</option>
					              <option value="50대 이상" ${user.ageGroup == '50대 이상' ? 'selected' : ''}>50대 이상</option>
					          </select>
					  </div>
				      <div class="mb-3">
				          <label>현재 키</label>
				          <input type="number" name="height" class="form-control" value="${user.height}" required>
				      </div>
				      <div class="mb-3">
				          <label>현재 몸무게</label>
				          <input type="number" name="weight" class="form-control" value="${user.weight}" required>
				      </div>
				      <div class="mb-3">
				          <label>목표 체중</label>
				          <input type="number" name="targetWeight" class="form-control" value="${user.targetWeight}" required>
				      </div>
				      <button type="submit" class="btn btn-primary w-100">저장하기</button>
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

</body>

</html>