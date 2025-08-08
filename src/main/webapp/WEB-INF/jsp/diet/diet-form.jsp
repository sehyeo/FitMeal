<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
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
  
  <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
      <link rel="stylesheet"
            href="https://code.jquery.com/ui/1.13.2/themes/base/jquery-ui.css">
      <script src="https://code.jquery.com/ui/1.13.2/jquery-ui.min.js"></script>
      <script>
          $(function () {
              $("#date").datepicker({
                  dateFormat: "yy-mm-dd"
              });
          });
      </script>

  <!-- =======================================================
  * Template Name: Logis
  * Template URL: https://bootstrapmade.com/logis-bootstrap-logistics-website-template/
  * Updated: Aug 07 2024 with Bootstrap v5.3.3
  * Author: BootstrapMade.com
  * License: https://bootstrapmade.com/license/
  ======================================================== -->
</head>

<body class="diet-form-page">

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
        <h1>나만의 식단 기록</h1>
        <p>나만의 식단을 기록하세요.</p>
        <nav class="breadcrumbs">
          <ol>
            <li><a href="/">홈</a></li>
            <li class="current">나만의 식단 기록</li>
          </ol>
        </nav>
      </div>
    </div><!-- End Page Title -->

	<section class="container my-5">
	  <div class="row justify-content-center">
	    <div class="col-md-6">

	      <h3 class="mb-4 text-center">식단 등록</h3>

	      <form action="/submit-diet" method="post" class="border p-4 rounded shadow-sm bg-white">
	        <div class="mb-3">
	          <label for="foodName" class="form-label">🍽 음식 이름</label>
	          <input type="text" class="form-control" id="foodName" name="foodName" required>
	        </div>

	        <div class="mb-3">
	          <label for="calorie" class="form-label">🔥 칼로리 (kcal)</label>
			  <div class="input-group">
			      <input type="number" class="form-control" name="calorie" id="calorieInput" placeholder="직접 입력하거나 찾아보세요">
			      <button type="button" class="btn btn-outline-secondary" onclick="openFoodModal(event)">찾아보기</button>
				  <div id="foodModal" style="display:none; position:fixed; top:10%; left:50%; transform:translateX(-50%); background:#fff; border:1px solid #ccc; padding:20px; z-index:9999; max-height:80vh; overflow-y:auto;">
				    <h5 class="mb-3">음식 선택 (카테고리별)</h5>
				    <div class="mb-2">
				      <button class="btn btn-sm btn-outline-primary me-1" onclick="filterCategory('양식')">양식</button>
				      <button class="btn btn-sm btn-outline-success me-1" onclick="filterCategory('한식')">한식</button>
				      <button class="btn btn-sm btn-outline-warning me-1" onclick="filterCategory('중식')">중식</button>
				      <button class="btn btn-sm btn-outline-danger me-1" onclick="filterCategory('일식')">일식</button>
				    </div>
				    <ul id="foodList" class="list-group mb-3"></ul>
				    <div class="text-end">
						<button type="button" class="btn btn-secondary" onclick="closeFoodModal()">닫기</button>
				    </div>
				  </div>
			  </div>
	        </div>

	        <div class="mb-3">
	          <label for="date" class="form-label">📅 날짜</label>
	          <div class="input-group">
	            <input type="text" class="form-control" id="date" name="date" required readonly>
	            <span class="input-group-text" id="calendarIcon" style="cursor: pointer;">
	              <i class="bi bi-calendar-date"></i>
	            </span>
	          </div>
	        </div>
			
			<div class="mb-3">
			  <label for="mealTime" class="form-label">🍽 식사 시간</label>
			  <input type="time" class="form-control" id="mealTime" name="mealTime" required>
			</div>

	        <div class="text-center">
	          <button type="submit" class="btn btn-primary px-4">등록</button>
	        </div>
	      </form>

		  <div id="foodModal" style="display:none; position:fixed; top:10%; left:50%; transform:translateX(-50%); background:#fff; border:1px solid #ccc; padding:20px; z-index:9999; max-height:80vh; overflow-y:auto;">
		  	<h5 class="mb-3">음식 선택 (카테고리별)</h5>
		  	<div class="mb-2">
		  	<button class="btn btn-sm btn-outline-primary me-1" onclick="filterCategory('양식')">양식</button>
		  	<button class="btn btn-sm btn-outline-success me-1" onclick="filterCategory('한식')">한식</button>
		  	<button class="btn btn-sm btn-outline-warning me-1" onclick="filterCategory('중식')">중식</button>
		  	<button class="btn btn-sm btn-outline-danger me-1" onclick="filterCategory('일식')">일식</button>
		  </div>
		  <ul id="foodList" class="list-group mb-3"></ul>
		  <div class="text-end">
		  	<button type="button" class="btn btn-secondary" onclick="closeFoodModal()">닫기</button>
		  </div>
		  </div>
		  
	      <c:if test="${not empty message}">
	        <div class="alert alert-success mt-4 text-center">${message}</div>
			<div class="text-center mt-3">
			    <a href="/diet-report" class="btn btn-outline-success">식단 리포트 조회하기</a>
			 </div>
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
    const foodData = [
      { name: "파스타", kcal: 400, category: "양식" },
      { name: "스테이크", kcal: 550, category: "양식" },
	  { name: "피자(1조각)", kcal: 350, category: "양식" },
	  { name: "샐러드(닭가슴살)", kcal: 180, category: "양식" },
      { name: "된장찌개", kcal: 220, category: "한식" },
      { name: "김치찌개", kcal: 350, category: "한식" },
	  { name: "김밥(1줄)", kcal: 450, category: "한식" },
	  { name: "불고기", kcal: 500, category: "한식" },
	  { name: "비빔밥", kcal: 550, category: "한식" },
      { name: "짜장면", kcal: 750, category: "중식" },
      { name: "탕수육", kcal: 900, category: "중식" },
	  { name: "짬뽕", kcal: 650, category: "중식" },
	  { name: "마파두부", kcal: 400, category: "중식" },
      { name: "초밥", kcal: 300, category: "일식" },
      { name: "우동", kcal: 300, category: "일식" },
	  { name: "돈부리", kcal: 600, category: "일식" },
	  { name: "가츠동", kcal: 700, category: "일식" },
    ];

	function openFoodModal(event) {
	  event.preventDefault(); // 폼 제출 막기
	  event.stopPropagation(); // 이벤트 전파 막기

	  document.getElementById("foodModal").style.display = "block";
	  renderFoodList(foodData);
	}

    function closeFoodModal() {
      document.getElementById("foodModal").style.display = "none";
    }

    function filterCategory(category) {
      const filtered = foodData.filter(f => f.category === category);
      renderFoodList(filtered);
    }

	function renderFoodList(list) {
	  const ul = document.getElementById("foodList");
	  ul.innerHTML = "";

	  list.forEach(f => {
	    const li = document.createElement("li");
	    li.className = "list-group-item d-flex justify-content-between align-items-center";

	    const nameSpan = document.createElement("span");
	    nameSpan.innerText = f.name;

	    const btn = document.createElement("button");
	    btn.className = "btn btn-sm btn-outline-primary";
	    btn.innerText = `${f.kcal} kcal`;
	    btn.type = "button";
	    btn.onclick = () => selectFood(f.kcal, f.name);

	    li.appendChild(nameSpan);
	    li.appendChild(btn);
	    ul.appendChild(li);
	  });
	}

	function selectFood(kcal, name) {
	  const calorieInput = document.getElementById("calorieInput");
	  const foodNameInput = document.getElementById("foodName");

	  calorieInput.value = kcal.toString();
	  foodNameInput.value = name;

	  calorieInput.dispatchEvent(new Event('input', { bubbles: true }));
	  foodNameInput.dispatchEvent(new Event('input', { bubbles: true }));

	  foodNameInput.focus();
	  calorieInput.blur();

	  closeFoodModal();
	}
  </script>
  
</body>

</html>