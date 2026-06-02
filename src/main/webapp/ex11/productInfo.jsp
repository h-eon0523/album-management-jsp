<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
	<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
	<title>음반 상세 정보</title>
	<script>
		function deleteAlbum(albumId) {
			if (confirm('정말 삭제하시겠습니까?')) {
				location.href = '/exercise/bm3control?action=processDeleteAlbum&albumId=' + albumId;
			}
		}
	</script>
</head>
<body>
	<jsp:include page="menu.jsp" />
	<div class="jumbotron">
		<div class="container">
			<h1 class="display-3">음반 정보</h1>
		</div>
	</div>

	<div class="container">
		<div class="row">
			<div class="col-md-6">
				<c:choose>
					<c:when test="${album.albumImg.startsWith('/img/')}">
						<img src="${album.albumImg}" style="width: 100%">
					</c:when>
					<c:otherwise>
						<img src="${pageContext.request.contextPath}${album.albumImg}" style="width: 100%">
					</c:otherwise>
				</c:choose>
			</div>
			<div class="col-md-6">
				<h3>${album.albumName}</h3>
				<p><b>음반 코드 : </b><span class="badge badge-danger">${album.albumId}</span></p>
				<p><b>아티스트</b> : ${album.artist}</p>
				<p><b>장르</b> : ${album.genre}</p>
				<p><b>기획사</b> : ${album.agency}</p>
				<p><b>유통사</b> : ${album.distributor}</p>
				<p><b>발매일</b> : ${album.releaseDate}</p>
				<p><b>재고 수</b> : ${album.stock}</p>
				<p><b>음반 상태</b> : ${album.albumCondition}</p>
				<h4><fmt:formatNumber value="${album.price}" pattern="#,###" />원</h4>
				<p>
					<a href="/exercise/bm3control?action=updateAlbum&albumId=${album.albumId}" class="btn btn-primary">수정</a>
					<a href="javascript:deleteAlbum('${album.albumId}')" class="btn btn-danger">삭제</a>
					<a href="/exercise/bm3control?action=albumList" class="btn btn-secondary">목록 &raquo;</a>
				</p>
			</div>
		</div>
		<hr>
	</div>
	<jsp:include page="footer.jsp" />
</body>
</html>