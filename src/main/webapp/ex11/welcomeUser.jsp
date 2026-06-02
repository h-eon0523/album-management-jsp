<%@ page contentType="text/html; charset=utf-8"%>
<html>
<head>
	<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
	<title>관리자 페이지</title>
</head>
<body>
	<jsp:include page="menu.jsp"/>
	<div class="jumbotron">
		<div class="container">
			<h2 class="display-3"><span style="color: blue">${sessionId}</span>님 환영합니다!</h2>
		</div>
	</div>
	<div class="container">
		<div class="text-center">
			<h4>음반 관리 시스템 관리자 페이지입니다.</h4>
			<%!
				int pageCount = 0;
				void addCount() {
					pageCount++;
				}
			%>
			<% addCount(); %>
			<p>로그인 사용자 방문 횟수: <span style="color:red"><%=pageCount%></span></p>
		</div>
		<hr>
	</div>
	<jsp:include page="footer.jsp" />
</body>
</html>
