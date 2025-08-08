<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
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
  
  <style>
    .tab {
      display: flex;
      justify-content: center;
      margin-bottom: 1.5rem;
    }

    .tab button {
      background-color: #f1f1f1;
      border: 2px solid #007bff;
      color: #007bff;
      padding: 10px 20px;
      cursor: pointer;
      margin-right: 10px;
      font-size: 16px;
      border-radius: 25px;
      transition: all 0.3s ease;
    }

    .tab button:hover {
      background-color: #007bff;
      color: white;
    }

    .tab button.active {
      background-color: #007bff;
      color: white;
      font-weight: bold;
    }
	
	.tab-content {
	  display: none;
	}
	
	.tab-content.active {
	  display: block;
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

<body class="statistics-page">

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
        <h1>시간 기반 통계 및 사용자 맞춤 리포트</h1>
        <p>시간 기반 통계 및 사용자 맞춤 리포트를 조회합니다.</p>
        <nav class="breadcrumbs">
          <ol>
            <li><a href="/">홈</a></li>
            <li class="current">시간 기반 통계 및 사용자 맞춤 리포트</li>
          </ol>
        </nav>
      </div>
    </div><!-- End Page Title -->

	<section class="container my-5">
	  <div class="row justify-content-center">
	    <div class="col-md-6">

	      <h3 class="mb-4 text-center">시간 기반 통계 및 사용자 맞춤 리포트</h3>

		  <div class="tab">
		  	<button class="tab-btn" id="timeStatsBtn" onclick="openTab('timeStats')">시간 기반 통계</button>
		    <button class="tab-btn" id="customReportBtn" onclick="openTab('customReport')">사용자 맞춤 리포트</button>
		  </div>

		  <div id="timeStats" class="tab-content active">
		  	<canvas id="lineChart" width="600" height="300"></canvas>
		  </div>

		  <div id="customReport" class="tab-content">
		  	<div class="card p-3 mb-3">
		    	<h4>😀 ${sessionScope.loginUser.name}님 맞춤 리포트</h4>
		    	<p>이번 주 평균 섭취 칼로리는 <strong><fmt:formatNumber value="${averageKcal}" type="number" maxFractionDigits="2" /></strong> kcal입니다.</p>
		    </div>
		    <div class="card p-3 mb-3">
		    	<h5>🎯 식단 목표 달성률</h5>
		        	<p>목표 섭취량 <strong>${plan.targetCalorie} kcal</strong> 기준, 평균 달성률은 <strong>${achievementRate}%</strong> 입니다.</p>
		    </div>
		    <div class="card p-3 mb-3">
		    	<h5>💡 맞춤 팁</h5>
		    	<p>${customTip}</p>
		    </div>
		    	<div class="text-center">
		        	<button onclick="alert('PDF 다운로드 기능은 추후 구현됩니다.')" class="btn btn-outline-primary">📥 PDF 다운로드</button>
		        </div>
		  </div>
					
		  <c:choose>
		  	<c:when test="${achievementRate > 100}">
				<p class="text-danger">※ 평균 섭취량이 목표보다 <strong>${achievementRate - 100}%</strong> 더 많습니다.</p>
			</c:when>
			<c:when test="${achievementRate < 80}">
				<p class="text-warning">※ 평균 섭취량이 목표의 <strong>80%</strong> 이하입니다. 영양 불균형에 주의하세요.</p>
			</c:when>
		  </c:choose>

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
  
  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/chartjs-adapter-date-fns"></script>

  <script>
        function openTab(tabId) {
          const tabs = document.querySelectorAll(".tab-content");
          const buttons = document.querySelectorAll(".tab-btn");
  		
          tabs.forEach(tab => tab.classList.remove("active"));
          buttons.forEach(btn => btn.classList.remove("active"));
  		
          document.getElementById(tabId).classList.add("active");
          document.getElementById(tabId + "Btn").classList.add("active");
		  
		  if (tabId === "timeStats") {
		      renderChart();
		    }
        }

        window.onload = function () {
          openTab("timeStats");
        };

		function renderChart() {
		      const ctx = document.getElementById("lineChart").getContext("2d");
		      const data = ${kcalPerSlotJson};
		      new Chart(ctx, {
		        type: 'line',
		        data: {
		          labels: ["0시", "3시", "6시", "9시", "12시", "15시", "18시", "21시"],
		          datasets: [{
		            label: '시간대별 섭취 칼로리(kcal)',
		            data: data,
		            borderColor: '#42a5f5',
		            backgroundColor: 'rgba(66,165,245,0.1)',
		            fill: true,
		            tension: 0.3
		          }]
		        },
		        options: {
		          responsive: true,
		          scales: {
					y: {
					  beginAtZero: true,
					  suggestedMax: 1200,
					  title: {
					    display: true,
					    text: '섭취 칼로리(kcal)'
					  }
					}
		          }
		        }
		      });
		    }
      </script>
  
</body>

</html>