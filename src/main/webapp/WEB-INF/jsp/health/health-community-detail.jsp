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

<body class="health-community-detail-page">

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
        <h1>운동 커뮤니티 상세페이지</h1>
        <p>게시물의 상세 내용을 확인하세요.</p>
        <nav class="breadcrumbs">
          <ol>
            <li><a href="/">홈</a></li>
            <li class="current">운동 커뮤니티 상세페이지</li>
          </ol>
        </nav>
      </div>
    </div><!-- End Page Title -->

	<section class="container my-5">
	  <div class="row justify-content-center">
	    <div class="col-md-6">

	      <h3 class="mb-4 text-center">운동 커뮤니티 상세페이지</h3>

		  <div class="card p-4 shadow">
		      <h3 class="fw-bold mb-3">${post.title}</h3>
		      <div class="d-flex justify-content-between text-muted mb-3">
		        <span>작성자: ${post.writer}</span>
		        <span>작성일: ${post.createdDate}</span>
		        <span>조회수: ${post.viewCount}</span>
		      </div>
		      <div class="border rounded p-3" style="white-space: pre-line; background-color: #f9f9f9;">
		        ${post.content}
		      </div>
			  <div class="text-end mt-3">
			    <div class="d-flex justify-content-end gap-2">
			    
			      <c:choose>
			        <c:when test="${sessionScope.loginUser.id == post.userId}">
			          <button class="btn btn-outline-primary" id="editToggleBtn">수정하기</button>

			          <form method="post" action="/health-community/${post.id}/delete"
			                onsubmit="return confirm('정말 삭제하시겠습니까?');" class="d-inline">
			            <button type="submit" class="btn btn-outline-danger">삭제하기</button>
			          </form>
			        </c:when>
			        <c:otherwise>
			          <form method="post" action="/health-community/${post.id}/save" class="d-inline">
			            <button type="submit" class="btn btn-outline-primary">저장하기</button>
			          </form>

			          <button type="button" class="btn btn-outline-danger" data-bs-toggle="modal" data-bs-target="#reportModal">
			            신고하기
			          </button>
			        </c:otherwise>
			      </c:choose>

			      <a href="/health-community" class="btn btn-outline-secondary">목록으로</a>
			    </div>
			  </div>
			  <c:if test="${sessionScope.loginUser.id == post.userId}">
			    <form method="post" action="/health-community/${post.id}/edit" id="editForm" style="display: none;" class="mt-4">
			      <div class="mb-3">
			        <label for="editTitle">제목</label>
			        <input type="text" id="editTitle" name="title" class="form-control" value="${post.title}" required>
			      </div>
			      <div class="mb-3">
			        <label for="editContent">내용</label>
			        <textarea id="editContent" name="content" class="form-control" rows="5" required>${post.content}</textarea>
			      </div>
			      <div class="text-end">
			        <button type="submit" class="btn btn-primary">수정 완료</button>
			      </div>
			    </form>
			  </c:if>

			  <div class="modal fade" id="reportModal" tabindex="-1" aria-labelledby="reportModalLabel" aria-hidden="true">
			    <div class="modal-dialog">
					<form id="reportForm" method="post" action="/health-community/${post.id}/report" class="needs-validation" novalidate>
			        <div class="modal-content">
			          <div class="modal-header">
			            <h5 class="modal-title" id="reportModalLabel">게시물 신고</h5>
			            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
			          </div>
			          <div class="modal-body">
			            <p>게시물에 문제가 있나요?</p>
			            <input type="hidden" name="postId" value="${post.id}" />
			            <input type="hidden" name="title" value="${post.title}" />
			            <select class="form-select" name="reason" required>
			              <option value="">신고 사유 선택</option>
			              <option value="욕설/비방">욕설/비방</option>
			              <option value="음란물">음란물</option>
			              <option value="도배/스팸">도배/스팸</option>
			              <option value="기타">기타</option>
			            </select>
			          </div>
			          <div class="modal-footer">
			            <button type="submit" class="btn btn-danger">신고하기</button>
			          </div>
			        </div>
			      </form>
			    </div>
			  </div>

	    </div>
	  </div>
	</section>

	<c:if test="${reportSuccess}">
	  <script>
	    window.addEventListener('DOMContentLoaded', () => {
	      alert("신고가 정상적으로 접수되었습니다.");
	    });
	  </script>
	</c:if>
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
      $('#editToggleBtn').click(function () {
        $('#editForm').slideToggle();
      });
    });
  </script>

</body>

</html>