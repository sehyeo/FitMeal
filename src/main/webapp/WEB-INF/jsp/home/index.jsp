<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page session="true" %>
<%@ page language="java" contentType="text/html;charset=utf-8" %>
<%@ page import="java.time.LocalDate, java.time.temporal.ChronoUnit" %>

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

<body class="index-page">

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
          <li><a href="/" class="active">홈<br></a></li>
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

    <!-- Hero Section -->
    <section id="hero" class="hero section dark-background">

      <img src="/img/world-dotted-map.png" alt="" class="hero-bg" data-aos="fade-in">

      <div class="container">
        <div class="row gy-4 d-flex justify-content-between">
          <div class="col-lg-6 order-2 order-lg-1 d-flex flex-column justify-content-center">
            <h2 data-aos="fade-up">건강과 식사 조합</h2>
            <p data-aos="fade-up" data-aos-delay="100">나만의 식단을 기록하고 영양과 건강을 관리하세요.</p>

			<% 
			  String userName = (String) session.getAttribute("userName");
			  java.time.LocalDate registerDate = (java.time.LocalDate) session.getAttribute("registerDate");
			%>

			<div class="form-search d-flex align-items-stretch mb-3" data-aos="fade-up" data-aos-delay="200">
			  <% if (userName == null || registerDate == null) { %>
			    <div class="alert alert-warning w-100 text-center" role="alert">
			      로그인 후 서비스 이용 가능합니다.
			    </div>
			  <% } else { 
					long days = java.time.temporal.ChronoUnit.DAYS.between(registerDate, java.time.LocalDate.now());
			  %>
			    <div class="alert alert-success w-100 text-center" role="alert">
			      <strong><%= userName %></strong>님이 관리를 시작한 지 <strong>D+<%= days %></strong>일 지났습니다. 오늘도 파이팅하세요!!
			    </div>
			  <% } %>
			</div>

            <div class="row gy-4" data-aos="fade-up" data-aos-delay="300">

              <div class="col-lg-3 col-6">
                <div class="stats-item text-center w-100 h-100">
                  <img src="/img/icon-apple.png" alt="Diet Icon" class="icon-apple" />
                  <p>식단</p>
                </div>
              </div><!-- End Stats Item -->

              <div class="col-lg-3 col-6">
                <div class="stats-item text-center w-100 h-100">
				<img src="/img/icon-heart.png" alt="Heart Icon" class="icon-heart" />
                  <p>헬스</p>
                </div>
              </div><!-- End Stats Item -->

              <div class="col-lg-3 col-6">
                <div class="stats-item text-center w-100 h-100">
				<img src="/img/icon-planning.png" alt="Plan Icon" class="icon-planning" />
                  <p>계획</p>
                </div>
              </div><!-- End Stats Item -->

              <div class="col-lg-3 col-6">
                <div class="stats-item text-center w-100 h-100">
				<img src="/img/icon-exercise.png" alt="Exercise Icon" class="icon-exercise" />
                  <p>운동</p>
                </div>
              </div><!-- End Stats Item -->
            </div>
          </div>

          <div class="col-lg-5 order-1 order-lg-2 hero-img" data-aos="zoom-out">
            <img src="/img/hero-img.svg" class="img-fluid mb-3 mb-lg-0" alt="">
          </div>
        </div>
      </div>

    </section><!-- /Hero Section -->

    <!-- Featured Services Section -->
    <section id="featured-services" class="featured-services section">

      <div class="container">

        <div class="row gy-4">

          <div class="col-lg-4 col-md-6 service-item d-flex" data-aos="fade-up" data-aos-delay="100">
            <div class="icon flex-shrink-0"><i class="fa-solid fa-cart-flatbed"></i></div>
            <div>
              <h4 class="title">식단 관리</h4>
              <p class="description">식단을 기록하여 체중을 관리해보세요.</p>
              <a href="/diet-report" class="readmore stretched-link"><span>체중 관리</span><i class="bi bi-arrow-right"></i></a>
            </div>
          </div>

          <div class="col-lg-4 col-md-6 service-item d-flex" data-aos="fade-up" data-aos-delay="200">
            <div class="icon flex-shrink-0"><i class="fa-solid fa-truck"></i></div>
            <div>
              <h4 class="title">운동 관리</h4>
              <p class="description">운동 보고서를 작성하여 스스로 성취감을 느껴보세요.</p>
              <a href="/health-report" class="readmore stretched-link"><span>성취감 느끼기</span><i class="bi bi-arrow-right"></i></a>
            </div>
          </div>

          <div class="col-lg-4 col-md-6 service-item d-flex" data-aos="fade-up" data-aos-delay="300">
            <div class="icon flex-shrink-0"><i class="fa-solid fa-truck-ramp-box"></i></div>
            <div>
              <h4 class="title">사용자 맞춤 리포트 제공</h4>
              <p class="description">시간 기반 통계 및 사용자 맞춤 리포트를 제공합니다.</p>
              <a href="/statistics" class="readmore stretched-link"><span>통계 보기</span><i class="bi bi-arrow-right"></i></a>
            </div>
          </div>
        </div>
      </div>

    </section><!-- /Featured Services Section -->

    <!-- About Section -->
	<section id="about" class="about section">

	      <div class="container">
	        <div class="row gy-4">

	          <div class="col-lg-6 position-relative align-self-start order-lg-last order-first" data-aos="fade-up" data-aos-delay="200">
	            <img src="/img/about.jpg" class="img-fluid" alt="">
	            <a href="https://www.youtube.com/watch?v=Y7f98aduVJ8" class="glightbox pulsating-play-btn"></a>
	          </div>

	          <div class="col-lg-6 content order-last  order-lg-first" data-aos="fade-up" data-aos-delay="100">
	            <h3>당신의 식단, 운동, 건강 목표까지 한눈에!</h3>
	            <p>
	              이 웹서비스는 사용자가 일일 식단을 기록하고, 영양소와 칼로리 섭취량을 분석하며, 체중 감량/증량 목표를 설정하고 달성 여부를 확인할 수 있도록 도와주는 맞춤형 건강관리 플랫폼입니다.
	            </p>
	            <ul>
	              <li>
	                <i class="bi bi-diagram-3"></i>
	                <div>
	                  <h5>식단 등록</h5>
	                  <p>음식 이름, 칼로리, 섭취 날짜를 간편하게 입력</p>
	                </div>
	              </li>
	              <li>
	                <i class="bi bi-fullscreen-exit"></i>
	                <div>
	                  <h5>통계 리포트 제공</h5>
	                  <p>날짜별, 주간, 월간 리포트를 통해 총 섭취량 및 평균 확인</p>
	                </div>
	              </li>
	              <li>
	                <i class="bi bi-broadcast"></i>
	                <div>
	                  <h5>칼로리 목표 설정</h5>
	                  <p>감량/증량 목표를 설정하고 초과 시 알림 제공</p>
	                </div>
	              </li>
				  <li>
				  	<i class="bi bi-diagram-3"></i>
				  	<div>
				    <h5>시간대별 분석</h5>
				    <p>아침, 점심, 저녁 등 시간 기반 섭취 분석</p>
				    </div>
				  </li>
				  <li>
				  	<i class="bi bi-fullscreen-exit"></i>
				    <div>
				    <h5>운동 정보 관리</h5>
				    <p>운동 기록과 함께 건강보고서 생성</p>
				    </div>
				  </li>
	            </ul>
	          </div>
	        </div>
	      </div>

	    </section><!-- /About Section -->

	    <!-- Stats Section -->
	    <section id="stats" class="stats section">

	      <div class="container" data-aos="fade-up" data-aos-delay="100">

	        <div class="row gy-4">
	          <div class="col-lg-3 col-md-6">
	            <div class="stats-item text-center w-100 h-100">
	              <span data-purecounter-start="0" data-purecounter-end="120" data-purecounter-duration="1" class="purecounter"></span>
	              <p>건강을 관리중인 사용자 수</p>
	            </div>
	          </div><!-- End Stats Item -->

	          <div class="col-lg-3 col-md-6">
	            <div class="stats-item text-center w-100 h-100">
	              <span data-purecounter-start="0" data-purecounter-end="3200" data-purecounter-duration="1" class="purecounter"></span>
	              <p>등록된 전체 식단 수</p>
	            </div>
	          </div><!-- End Stats Item -->

	          <div class="col-lg-3 col-md-6">
	            <div class="stats-item text-center w-100 h-100">
	              <span data-purecounter-start="0" data-purecounter-end="85000" data-purecounter-duration="1" class="purecounter"></span>
	              <p>기록된 총 칼로리</p>
	            </div>
	          </div><!-- End Stats Item -->

	          <div class="col-lg-3 col-md-6">
	            <div class="stats-item text-center w-100 h-100">
	              <span data-purecounter-start="0" data-purecounter-end="240" data-purecounter-duration="1" class="purecounter"></span>
	              <p>등록된 운동 기록 수</p>
	            </div>
	          </div><!-- End Stats Item -->
	        </div>
	      </div>

	    </section><!-- /Stats Section -->

		<!-- Recommendation Section -->
		<section id="recommend" class="team section">
		  <div class="container section-title" data-aos="fade-up">
		    <h2>이런 분께 추천드려요!</h2>
		    <p>FitMeal은 아래와 같은 목표를 가진 분들에게 특히 유용합니다.</p>
		  </div>

		  <div class="container">
		    <div class="row">

		      <div class="col-lg-4 col-md-6 d-flex" data-aos="fade-up" data-aos-delay="100">
		        <div class="member">
		          <div class="member-content">
		            <h4>체중 감량/증량 목표가 있는 분</h4>
		            <p>하루 식단과 운동량을 기록하고, 목표 칼로리 초과 여부를 확인하며 건강한 변화 시작!</p>
		          </div>
		        </div>
		      </div>

		      <div class="col-lg-4 col-md-6 d-flex" data-aos="fade-up" data-aos-delay="200">
		        <div class="member">
		          <div class="member-content">
		            <h4>식습관을 체계적으로 관리하고 싶은 분</h4>
		            <p>날짜별/시간대별 통계를 통해 나의 식사 패턴을 파악하고 개선할 수 있어요.</p>
		          </div>
		        </div>
		      </div>

		      <div class="col-lg-4 col-md-6 d-flex" data-aos="fade-up" data-aos-delay="300">
		        <div class="member">
		          <div class="member-content">
		            <h4>운동과 영양을 함께 관리하고 싶은 분</h4>
		            <p>운동 정보도 함께 기록하고 분석해 더욱 효과적인 건강 관리를 실현해보세요!</p>
		          </div>
		        </div>
		      </div>

		    </div>
		  </div>
		</section>


	    <!-- Testimonials Section -->
	    <section id="testimonials" class="testimonials section dark-background">

	      <img src="/img/testimonials-bg.jpg" class="testimonials-bg" alt="">

	      <div class="container" data-aos="fade-up" data-aos-delay="100">

	        <div class="swiper init-swiper">
	          <script type="application/json" class="swiper-config">
	            {
	              "loop": true,
	              "speed": 600,
	              "autoplay": {
	                "delay": 5000
	              },
	              "slidesPerView": "auto",
	              "pagination": {
	                "el": ".swiper-pagination",
	                "type": "bullets",
	                "clickable": true
	              }
	            }
	          </script>
	          <div class="swiper-wrapper">

	            <div class="swiper-slide">
	              <div class="testimonial-item">
	                <img src="/img/testimonials/testimonials-1.jpg" class="testimonial-img" alt="">
	                <h3>이민호</h3>
	                <h4>30대 직장인</h4>
	                <div class="stars">
	                  <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i>
	                </div>
	                <p>
	                  <i class="bi bi-quote quote-icon-left"></i>
	                  <span>감량 목표를 설정해두면 하루 목표 칼로리를 넘었을 때 알림이 와서 정신이 번쩍 들어요. 덕분에 야식 줄이기 성공했고, 현재 3kg 감량 중입니다!</span>
	                  <i class="bi bi-quote quote-icon-right"></i>
	                </p>
	              </div>
	            </div><!-- End testimonial item -->

	            <div class="swiper-slide">
	              <div class="testimonial-item">
	                <img src="/img/testimonials/testimonials-2.jpg" class="testimonial-img" alt="">
	                <h3>김수진</h3>
	                <h4>20대 취업 준비생</h4>
	                <div class="stars">
	                  <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i>
	                </div>
	                <p>
	                  <i class="bi bi-quote quote-icon-left"></i>
	                  <span>아침에 뭘 먹었는지 적기만 하면 자동으로 칼로리 계산이 되니까 너무 편해요. 하루 단위뿐 아니라 주간 리포트로 얼마나 먹었는지도 확인할 수 있어서 식습관을 돌아보게 돼요.</span>
	                  <i class="bi bi-quote quote-icon-right"></i>
	                </p>
	              </div>
	            </div><!-- End testimonial item -->

	            <div class="swiper-slide">
	              <div class="testimonial-item">
	                <img src="/img/testimonials/testimonials-3.jpg" class="testimonial-img" alt="">
	                <h3>정소연</h3>
	                <h4>40대 주부</h4>
	                <div class="stars">
	                  <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i>
	                </div>
	                <p>
	                  <i class="bi bi-quote quote-icon-left"></i>
	                  <span>식단을 꾸준히 기록했더니 주간 리포트에서 평균 칼로리랑 영양 비율이 딱 보여서 너무 좋아요. 잘했을 땐 칭찬 메시지도 떠서 동기부여도 됩니다.</span>
	                  <i class="bi bi-quote quote-icon-right"></i>
	                </p>
	              </div>
	            </div><!-- End testimonial item -->

	            <div class="swiper-slide">
	              <div class="testimonial-item">
	                <img src="/img/testimonials/testimonials-4.jpg" class="testimonial-img" alt="">
	                <h3>박재훈</h3>
	                <h4>20대 헬스인</h4>
	                <div class="stars">
	                  <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i>
	                </div>
	                <p>
	                  <i class="bi bi-quote quote-icon-left"></i>
	                  <span>운동은 따로 메모앱에 적고 있었는데, 이젠 여기서 날짜별로 운동량과 식단을 함께 관리할 수 있어서 완전 편해요. 보고서로 요약해주니 PT 트레이너한테 제출하기도 좋네요.</span>
	                  <i class="bi bi-quote quote-icon-right"></i>
	                </p>
	              </div>
	            </div><!-- End testimonial item -->

	            <div class="swiper-slide">
	              <div class="testimonial-item">
	                <img src="/img/testimonials/testimonials-5.jpg" class="testimonial-img" alt="">
	                <h3>박재원</h3>
	                <h4>50대 남성, 건강관리 목적</h4>
	                <div class="stars">
	                  <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i>
	                </div>
	                <p>
	                  <i class="bi bi-quote quote-icon-left"></i>
	                  <span>저는 아침에만 많이 먹고 점심 저녁은 대충 먹는 타입인데, 시간대별 통계로 그런 패턴이 보이더라고요. 거기에 맞춘 영양 보완 팁도 주니까 맞춤형 코치 같아요!</span>
	                  <i class="bi bi-quote quote-icon-right"></i>
	                </p>
	              </div>
	            </div><!-- End testimonial item -->

	          </div>
	          <div class="swiper-pagination"></div>
	        </div>
	      </div>

	    </section><!-- /Testimonials Section -->

	    <!-- Faq Section -->
	    <section id="faq" class="faq section">

	      <!-- Section Title -->
	      <div class="container section-title" data-aos="fade-up">
	        <span>자주 묻는 질문 (FAQ)</span>
	        <h2>자주 묻는 질문 (FAQ)</h2>
	        <p>자주 묻는 질문 (FAQ) 5개를 이용자 관점에서 작성하였습니다.</p>
	      </div><!-- End Section Title -->

	      <div class="container">

	        <div class="row justify-content-center">

	          <div class="col-lg-10">

	            <div class="faq-container">

	              <div class="faq-item faq-active" data-aos="fade-up" data-aos-delay="200">
	                <i class="faq-icon bi bi-question-circle"></i>
	                <h3>식단은 어떻게 등록하나요?</h3>
	                <div class="faq-content">
	                  <p>상단 메뉴에서 '식단 등록'을 클릭한 후, 음식명과 섭취량을 입력하면 칼로리가 자동 계산됩니다. 날짜는 기본적으로 오늘로 설정되며, 원하는 날짜로 변경도 가능합니다.</p>
	                </div>
	                <i class="faq-toggle bi bi-chevron-right"></i>
	              </div><!-- End Faq item-->

	              <div class="faq-item" data-aos="fade-up" data-aos-delay="300">
	                <i class="faq-icon bi bi-question-circle"></i>
	                <h3>리포트는 어디서 확인할 수 있나요?</h3>
	                <div class="faq-content">
	                  <p>상단 메뉴에서 '통계'' 또는 '건강 리포트'를 클릭하면 일별/주간/월간 리포트를 확인할 수 있습니다. 총합, 평균, 시간대별 섭취 패턴 등 다양한 시각화 자료를 제공합니다.</p>
	                </div>
	                <i class="faq-toggle bi bi-chevron-right"></i>
	              </div><!-- End Faq item-->

	              <div class="faq-item" data-aos="fade-up" data-aos-delay="400">
	                <i class="faq-icon bi bi-question-circle"></i>
	                <h3>칼로리 목표는 어떻게 설정하나요?</h3>
	                <div class="faq-content">
	                  <p>'목표 설정'에서 감량/증량 목표를 입력하시면, 자동으로 하루 권장 칼로리가 계산되며, 초과 시 알림을 받을 수 있습니다.</p>
	                </div>
	                <i class="faq-toggle bi bi-chevron-right"></i>
	              </div><!-- End Faq item-->

	              <div class="faq-item" data-aos="fade-up" data-aos-delay="500">
	                <i class="faq-icon bi bi-question-circle"></i>
	                <h3>운동 정보도 함께 기록할 수 있나요?</h3>
	                <div class="faq-content">
	                  <p>네. '운동 보고서' 메뉴에서 날짜별로 운동 종류, 소모 칼로리, 시간 등을 입력하면 식단과 함께 통합 분석이 가능합니다. 주간 리포트에도 포함됩니다.</p>
	                </div>
	                <i class="faq-toggle bi bi-chevron-right"></i>
	              </div><!-- End Faq item-->

	              <div class="faq-item" data-aos="fade-up" data-aos-delay="600">
	                <i class="faq-icon bi bi-question-circle"></i>
	                <h3>데이터는 저장되나요? 다른 기기에서도 사용 가능한가요?</h3>
	                <div class="faq-content">
	                  <p>모든 기록은 서버에 안전하게 저장되며, 로그인만 하면 PC와 모바일 등 모든 기기에서 동일하게 이용하실 수 있습니다.</p>
	                </div>
	                <i class="faq-toggle bi bi-chevron-right"></i>
	              </div><!-- End Faq item-->

	            </div>

	          </div>

	        </div>

	      </div>

	    </section><!-- /Faq Section -->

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