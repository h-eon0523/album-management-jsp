<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html>
<head>
	<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
	<title>음반 목록</title>
</head>
<body>
	<jsp:include page="menu.jsp" />
	<div class="jumbotron">
		<div class="container">
			<h1 class="display-3">음반 목록</h1>
		</div>
	</div>

	<div class="container">
		<form action="${pageContext.request.contextPath}/bm3control" method="get" class="mb-3">
			<input type="hidden" name="action" value="albumList">
			<input type="hidden" name="sort" value="${sort}">
			<div class="form-row align-items-center">
				<div class="col-md-6 mb-2">
					<input type="text" name="keyword" class="form-control" value="${keyword}" placeholder="음반명, 아티스트, 기획사, 유통사 검색">
				</div>
				<div class="col-md-3 mb-2">
					<select name="genre" class="form-control">
						<option value="">전체 장르</option>
						<option value="댄스" ${genre == '댄스' ? 'selected' : ''}>댄스</option>
						<option value="발라드" ${genre == '발라드' ? 'selected' : ''}>발라드</option>
						<option value="힙합" ${genre == '힙합' ? 'selected' : ''}>힙합</option>
					</select>
				</div>
				<div class="col-md-3 mb-2">
					<button type="submit" class="btn btn-primary btn-block">검색</button>
				</div>
			</div>
		</form>

		<c:url var="genreAllUrl" value="/bm3control">
			<c:param name="action" value="albumList" />
			<c:param name="keyword" value="${keyword}" />
			<c:param name="sort" value="${sort}" />
		</c:url>
		<c:url var="genreDanceUrl" value="/bm3control">
			<c:param name="action" value="albumList" />
			<c:param name="keyword" value="${keyword}" />
			<c:param name="genre" value="댄스" />
			<c:param name="sort" value="${sort}" />
		</c:url>
		<c:url var="genreBalladUrl" value="/bm3control">
			<c:param name="action" value="albumList" />
			<c:param name="keyword" value="${keyword}" />
			<c:param name="genre" value="발라드" />
			<c:param name="sort" value="${sort}" />
		</c:url>
		<c:url var="genreHipHopUrl" value="/bm3control">
			<c:param name="action" value="albumList" />
			<c:param name="keyword" value="${keyword}" />
			<c:param name="genre" value="힙합" />
			<c:param name="sort" value="${sort}" />
		</c:url>

		<c:url var="sortDefaultUrl" value="/bm3control">
			<c:param name="action" value="albumList" />
			<c:param name="keyword" value="${keyword}" />
			<c:param name="genre" value="${genre}" />
		</c:url>
		<c:url var="sortPriceAscUrl" value="/bm3control">
			<c:param name="action" value="albumList" />
			<c:param name="keyword" value="${keyword}" />
			<c:param name="genre" value="${genre}" />
			<c:param name="sort" value="priceAsc" />
		</c:url>
		<c:url var="sortPriceDescUrl" value="/bm3control">
			<c:param name="action" value="albumList" />
			<c:param name="keyword" value="${keyword}" />
			<c:param name="genre" value="${genre}" />
			<c:param name="sort" value="priceDesc" />
		</c:url>
		<c:url var="sortLatestUrl" value="/bm3control">
			<c:param name="action" value="albumList" />
			<c:param name="keyword" value="${keyword}" />
			<c:param name="genre" value="${genre}" />
			<c:param name="sort" value="latest" />
		</c:url>

		<div class="d-flex flex-wrap justify-content-between mb-4">
			<div class="btn-group mb-2" role="group" aria-label="장르 필터">
				<a href="${genreAllUrl}" class="btn btn-sm btn-outline-primary ${empty genre ? 'active' : ''}">전체</a>
				<a href="${genreDanceUrl}" class="btn btn-sm btn-outline-primary ${genre == '댄스' ? 'active' : ''}">댄스</a>
				<a href="${genreBalladUrl}" class="btn btn-sm btn-outline-primary ${genre == '발라드' ? 'active' : ''}">발라드</a>
				<a href="${genreHipHopUrl}" class="btn btn-sm btn-outline-primary ${genre == '힙합' ? 'active' : ''}">힙합</a>
			</div>
			<div class="btn-group mb-2" role="group" aria-label="정렬">
				<a href="${sortDefaultUrl}" class="btn btn-sm btn-outline-secondary ${empty sort ? 'active' : ''}">기본순</a>
				<a href="${sortPriceAscUrl}" class="btn btn-sm btn-outline-secondary ${sort == 'priceAsc' ? 'active' : ''}">낮은가격순</a>
				<a href="${sortPriceDescUrl}" class="btn btn-sm btn-outline-secondary ${sort == 'priceDesc' ? 'active' : ''}">높은가격순</a>
				<a href="${sortLatestUrl}" class="btn btn-sm btn-outline-secondary ${sort == 'latest' ? 'active' : ''}">최신순</a>
			</div>
		</div>

		<c:if test="${empty albums}">
			<div class="alert alert-light text-center">검색 결과가 없습니다.</div>
		</c:if>

		<div class="row" align="center">
			<c:forEach var="album" items="${albums}">
				<div class="col-md-4">
					<c:choose>
					    <c:when test="${album.albumImg.startsWith('/img/')}">
					        <img src="${album.albumImg}" style="width: 100%">
					    </c:when>
					    <c:otherwise>
					        <img src="${pageContext.request.contextPath}${album.albumImg}" style="width: 100%">
					    </c:otherwise>
					</c:choose>
					<h3>${album.albumName}</h3>
					<p>${album.artist}</p>
					<p><fmt:formatNumber value="${album.price}" pattern="#,###" />원</p>
					<p><a href="${pageContext.request.contextPath}/bm3control?action=albumInfo&albumId=${album.albumId}" class="btn btn-secondary" role="button">상세 정보 &raquo;</a></p>
				</div>
			</c:forEach>
		</div>
		<hr>
	</div>
	<jsp:include page="footer.jsp" />
</body>
</html>
