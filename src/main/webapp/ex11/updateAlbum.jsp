<%@ page contentType="text/html; charset=utf-8"%>
<html>
<head>
	<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
	<title>음반 수정</title>
</head>
<body>
	<jsp:include page="menu.jsp" />
	<div class="jumbotron">
		<div class="container">
			<h1 class="display-3">음반 수정</h1>
		</div>
	</div>
	<div class="container">
		<form name="updateAlbum" action="/exercise/bm3control?action=processUpdateAlbum" enctype="multipart/form-data" class="form-horizontal" method="post">
			<div class="form-group row">
				<label class="col-sm-2">음반 코드</label>
				<div class="col-sm-3">
					<input type="text" name="albumId" class="form-control" value="${album.albumId}" readonly>
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">음반명</label>
				<div class="col-sm-5">
					<input type="text" name="albumName" class="form-control" value="${album.albumName}" required>
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">아티스트</label>
				<div class="col-sm-3">
					<input type="text" name="artist" class="form-control" value="${album.artist}" required>
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">장르</label>
				<div class="col-sm-3">
					<input type="text" name="genre" class="form-control" value="${album.genre}">
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">기획사</label>
				<div class="col-sm-3">
					<input type="text" name="agency" class="form-control" value="${album.agency}">
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">유통사</label>
				<div class="col-sm-3">
					<input type="text" name="distributor" class="form-control" value="${album.distributor}">
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">발매일</label>
				<div class="col-sm-3">
					<input type="date" name="releaseDate" class="form-control" value="${album.releaseDate}">
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">가격</label>
				<div class="col-sm-3">
					<input type="number" name="price" class="form-control" value="${album.price}">
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">재고 수</label>
				<div class="col-sm-3">
					<input type="number" name="stock" class="form-control" value="${album.stock}">
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">음반 상태</label>
				<div class="col-sm-5">
					<input type="text" name="albumCondition" class="form-control" value="${album.albumCondition}">
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">현재 앨범 커버</label>
				<div class="col-sm-3">
					<img src="${album.albumImg}" style="width: 100%">
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">새 앨범 커버</label>
				<div class="col-sm-3">
					<input type="file" name="file" class="form-control">
				</div>
			</div>
			<div class="form-group row">
				<div class="col-sm-offset-2 col-sm-10">
					<input type="submit" class="btn btn-primary" value="수정">
					<a href="/exercise/bm3control?action=albumInfo&albumId=${album.albumId}" class="btn btn-secondary">취소</a>
				</div>
			</div>
		</form>
	</div>
</body>
</html>
