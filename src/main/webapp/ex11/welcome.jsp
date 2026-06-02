<%@ page contentType="text/html; charset=utf-8"%>
<html>
<head>
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
<title>음반 관리 시스템</title>
</head>
<body>
	<jsp:include page="menu.jsp"/>
	<div class="jumbotron">
		<div class="container">
			<h2 class="display-3">음반 관리 시스템</h2>
		</div>
	</div>
	<div class="container">
		<div class="text-center">
			<h3>Welcome to Album Management!</h3>
			<%!
				int pageCount = 0;
				void addCount() {
					pageCount++;
				}
			%>
			<% addCount(); %>
			<p>이 사이트 방문자로는 <span style="color:red"><%=pageCount%></span> 번째입니다.</p>
		</div>
		<hr>
	</div>
	<jsp:include page="footer.jsp" />
</body>
</html>
