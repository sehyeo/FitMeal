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

  <!-- =======================================================
  * Template Name: Logis
  * Template URL: https://bootstrapmade.com/logis-bootstrap-logistics-website-template/
  * Updated: Aug 07 2024 with Bootstrap v5.3.3
  * Author: BootstrapMade.com
  * License: https://bootstrapmade.com/license/
  ======================================================== -->
</head>

<body class="contact-page">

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
          <li><a href="/contact" class="active">문의</a></li>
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
        <h1>문의</h1>
        <p>궁금하신 점이 있으면 언제든지 문의해주세요. 신속하게 답변 드리겠습니다.</p>
		<p>(영업 시간 - 9:00 ~ 18:00)</p>
        <nav class="breadcrumbs">
          <ol>
            <li><a href="/">홈</a></li>
            <li class="current">문의</li>
          </ol>
        </nav>
      </div>
    </div><!-- End Page Title -->

    <!-- Contact Section -->
    <section id="contact" class="contact section">

      <div class="container" data-aos="fade-up" data-aos-delay="100">

        <div class="mb-4" data-aos="fade-up" data-aos-delay="200">
          <iframe style="border:0; width: 100%; height: 270px;" src="https://www.google.com/maps/embed?pb=!1m14!1m8!1m3!1d3162.0531964383126!2d127.0117119!3d37.6142367!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x357cbcb0a1a8a03d%3A0x956fd7c99109ac58!2z7ISc6rCV64yA7ZWZ6rWQIO2DgOyepeuPmeu2gA!5e0!3m2!1sko!2skr!4v1716887000000" frameborder="0" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
        </div><!-- End Google Maps -->

		<c:choose>
		  <c:when test="${not empty sessionScope.loginUser}">
		    <div class="alert alert-info text-center mb-4" style="font-weight: bold;">
		      마이페이지 - 문의 내역에서 제출 내역을 확인할 수 있습니다.
		    </div>
		  </c:when>
		  <c:otherwise>
		    <div class="alert alert-warning text-center mb-4" style="font-weight: bold;">
		      로그인하지 않은 상태에서는 제출 내역을 확인할 수 없습니다.
		    </div>
		  </c:otherwise>
		</c:choose>
		
        <div class="row gy-4">

          <div class="col-lg-4">
            <div class="info-item d-flex" data-aos="fade-up" data-aos-delay="300">
              <i class="bi bi-geo-alt flex-shrink-0"></i>
              <div>
                <h3>주소</h3>
                <p>서울 성북구 서경로 124</p>
              </div>
            </div><!-- End Info Item -->

            <div class="info-item d-flex" data-aos="fade-up" data-aos-delay="400">
              <i class="bi bi-telephone flex-shrink-0"></i>
              <div>
                <h3>전화번호</h3>
                <p>02-940-7114</p>
              </div>
            </div><!-- End Info Item -->

            <div class="info-item d-flex" data-aos="fade-up" data-aos-delay="500">
              <i class="bi bi-envelope flex-shrink-0"></i>
              <div>
                <h3>이메일 주소</h3>
                <p>service@skuniv.ac.kr</p>
              </div>
            </div><!-- End Info Item -->

          </div>

          <div class="col-lg-8">
            <form action="/contact/send" method="post" data-aos="fade-up" data-aos-delay="200">
              <div class="row gy-4">

				<div class="col-md-6">
				  <c:choose>
				    <c:when test="${not empty sessionScope.loginUser}">
				      <input type="text" class="form-control" name="name"
				             value="${sessionScope.loginUser.name}" readonly>
				    </c:when>

				    <c:otherwise>
				      <input type="text" class="form-control" name="name"
				             placeholder="이름" required>
				    </c:otherwise>
				  </c:choose>
				</div>

				<div class="col-md-6">
				  <c:choose>
				    <c:when test="${not empty sessionScope.loginUser}">
				      <input type="email" class="form-control" name="email"
				             value="${sessionScope.loginUser.email}" readonly>
				    </c:when>
				    
				    <c:otherwise>
				      <input type="email" class="form-control" name="email"
				             placeholder="이메일" required>
				    </c:otherwise>
				  </c:choose>
				</div>

                <div class="col-md-12">
                  <input type="text" class="form-control" name="subject" placeholder="제목" required="">
                </div>

                <div class="col-md-12">
                  <textarea class="form-control" name="message" rows="6" placeholder="메시지" required=""></textarea>
                </div>

				<div class="col-md-12 text-center">
				  <button type="submit" class="btn btn-primary px-4 py-2">
				    메시지 보내기
				  </button>
				</div>

				<c:if test="${param.sent eq 'true'}">
				    <div class="alert alert-success text-center mb-4">
				      메시지가 전송되었습니다. 감사합니다!
				    </div>
				</c:if>
              </div>
            </form>
          </div><!-- End Contact Form -->
        </div>
      </div>

    </section><!-- /Contact Section -->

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