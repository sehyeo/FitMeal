<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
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

  <link rel="stylesheet" href="https://code.jquery.com/ui/1.13.2/themes/base/jquery-ui.css">
  <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
  <script src="https://code.jquery.com/ui/1.13.2/jquery-ui.min.js"></script>
  
  <!-- =======================================================
  * Template Name: Logis
  * Template URL: https://bootstrapmade.com/logis-bootstrap-logistics-website-template/
  * Updated: Aug 07 2024 with Bootstrap v5.3.3
  * Author: BootstrapMade.com
  * License: https://bootstrapmade.com/license/
  ======================================================== -->
</head>

<body class="health-report-page">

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
        <h1>운동 보고서</h1>
        <p>사용자의 운동 보고서를 기록합니다.</p>
        <nav class="breadcrumbs">
          <ol>
            <li><a href="/">홈</a></li>
            <li class="current">운동 보고서</li>
          </ol>
        </nav>
      </div>
    </div><!-- End Page Title -->

	<section class="container my-5">
	  <div class="row justify-content-center">
	    <div class="col-md-6">

	      <h3 class="mb-4 text-center">운동 보고서</h3>

		  <div class="d-flex justify-content-between align-items-center mb-4">
		              <a href="?date=${prevDate}" class="btn btn-outline-secondary"><i class="bi bi-chevron-left"></i></a>
		              <h5 class="mb-0">${targetDate}</h5>
		              <a href="?date=${nextDate}" class="btn btn-outline-secondary"><i class="bi bi-chevron-right"></i></a>
		            </div>

		            <c:choose>
		              <c:when test="${not empty todayReport}">
		                <table class="table table-bordered">
		                  <thead>
		                    <tr>
		                      <th>운동 종류</th>
		                      <th>운동 시간</th>
		                      <th>걸음 수</th>
		                      <th>소모 칼로리</th>
		                      <th>걸은 거리</th>
		                    </tr>
		                  </thead>
		                  <tbody>
		                    <tr>
		                      <td>${todayReport.exerciseType}</td>
		                      <td>${todayReport.exerciseDuration}</td>
		                      <td>${todayReport.steps}</td>
		                      <td>${todayReport.caloriesBurned}</td>
		                      <td>${todayReport.distanceWalked}</td>
		                    </tr>
		                  </tbody>
		                </table>
		              </c:when>
		              <c:otherwise>
		                <div class="alert alert-info text-center">운동보고서를 기록해보세요!</div>
		              </c:otherwise>
		            </c:choose>

					<c:if test="${empty todayReport}">
					  <form action="/submit-health-report" method="post">
					      <input type="hidden" name="date" value="${targetDate}" />
					      <div class="mb-3">
					          <label for="exerciseType">운동 종류</label>
					          <input type="text" id="exerciseType" name="exerciseType" class="form-control" placeholder="예: 러닝, 자전거" required>
					      </div>
					      <div class="mb-3">
					          <label for="exerciseDuration">운동 시간 (시간 단위)</label>
					          <input type="number" step="0.1" id="exerciseDuration" name="exerciseDuration" class="form-control" required>
					      </div>
					      <div class="mb-3">
					          <label for="steps">걸음 수</label>
					          <input type="number" id="steps" name="steps" class="form-control" required>
					      </div>
					      <div class="mb-3">
					          <label for="caloriesBurned">소모 칼로리 (kcal)</label>
					          <input type="number" id="caloriesBurned" name="caloriesBurned" class="form-control" required>
					      </div>
					      <div class="mb-3">
					          <label for="distanceWalked">걸은 거리 (km)</label>
					          <input type="number" step="0.1" id="distanceWalked" name="distanceWalked" class="form-control" required>
					      </div>
					      <button type="submit" class="btn btn-primary">제출</button>
					  </form>
					</c:if>

					<c:if test="${not empty todayReport}">
					  <p class="text-center mt-4 fw-bold">✔ 오늘의 운동 보고서를 이미 작성하셨습니다!</p>

					  <div class="text-center">
					    <button id="showEditFormBtn" class="btn btn-outline-primary mt-2">수정하기</button>
					  </div>

					  <form id="editForm" action="/submit-health-report" method="post" style="display: none;" class="mt-4">
					      <input type="hidden" name="date" value="${targetDate}" />

					      <div class="mb-3">
					          <label for="exerciseType">운동 종류</label>
					          <input type="text" id="exerciseType" name="exerciseType" class="form-control"
					                 value="${todayReport.exerciseType}" required>
					      </div>
					      <div class="mb-3">
					          <label for="exerciseDuration">운동 시간 (시간 단위)</label>
					          <input type="number" step="0.1" id="exerciseDuration" name="exerciseDuration" class="form-control"
					                 value="${todayReport.exerciseDuration}" required>
					      </div>
					      <div class="mb-3">
					          <label for="steps">걸음 수</label>
					          <input type="number" id="steps" name="steps" class="form-control"
					                 value="${todayReport.steps}" required>
					      </div>
					      <div class="mb-3">
					          <label for="caloriesBurned">소모 칼로리 (kcal)</label>
					          <input type="number" id="caloriesBurned" name="caloriesBurned" class="form-control"
					                 value="${todayReport.caloriesBurned}" required>
					      </div>
					      <div class="mb-3">
					          <label for="distanceWalked">걸은 거리 (km)</label>
					          <input type="number" step="0.1" id="distanceWalked" name="distanceWalked" class="form-control"
					                 value="${todayReport.distanceWalked}" required>
					      </div>
					      <div class="text-center">
					        <button type="submit" class="btn btn-primary">수정 완료</button>
					      </div>
					  </form>
					</c:if>
					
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

  <!-- jQuery -->
  <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

  <!-- jQuery UI -->
  <link rel="stylesheet" href="https://code.jquery.com/ui/1.13.2/themes/base/jquery-ui.css">
  <script src="https://code.jquery.com/ui/1.13.2/jquery-ui.min.js"></script>
  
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
    $(document).ready(function () {
      $("#showEditFormBtn").on("click", function () {
        $("#editForm").slideToggle(); // 부드럽게 토글
      });
    });
  </script>

</body>

</html>