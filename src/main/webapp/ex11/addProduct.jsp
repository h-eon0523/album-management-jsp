<%@ page contentType="text/html; charset=utf-8"%>
<html>
<head>
	<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
	<title>음반 등록</title>
</head>
<body>
	<jsp:include page="menu.jsp" />
	<div class="jumbotron">
		<div class="container">
			<h1 class="display-3">음반 등록</h1>
		</div>
	</div>
	<div class="container">
		<form name="newAlbum" action="/exercise/bm3control?action=processAddAlbum" enctype="multipart/form-data" class="form-horizontal" method="post">
			<div class="form-group row">
				<label class="col-sm-2">음반 코드</label>
				<div class="col-sm-3">
					<input type="text" name="albumId" class="form-control" required>
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">음반명</label>
				<div class="col-sm-5">
					<input type="text" name="albumName" class="form-control" required>
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">아티스트</label>
				<div class="col-sm-3">
					<input type="text" name="artist" class="form-control" required>
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">장르</label>
				<div class="col-sm-3">
					<input type="text" name="genre" class="form-control">
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">기획사</label>
				<div class="col-sm-3">
					<input type="text" name="agency" class="form-control">
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">유통사</label>
				<div class="col-sm-3">
					<input type="text" name="distributor" class="form-control">
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">발매일</label>
				<div class="col-sm-3">
					<input type="date" name="releaseDate" class="form-control">
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">가격</label>
				<div class="col-sm-3">
					<input type="number" name="price" class="form-control">
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">재고 수</label>
				<div class="col-sm-3">
					<input type="number" name="stock" class="form-control">
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">음반 상태</label>
				<div class="col-sm-5">
					<input type="radio" name="albumCondition" value="신규" checked> 신규
					<input type="radio" name="albumCondition" value="중고"> 중고
					<input type="radio" name="albumCondition" value="품절"> 품절
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">앨범 커버</label>
				<div class="col-sm-3">
					<input type="file" name="file" class="form-control">
				</div>
			</div>
			<div class="form-group row">
				<div class="col-sm-offset-2 col-sm-10">
					<input type="submit" class="btn btn-primary" value="등록">
					<a href="/exercise/bm3control?action=albumList" class="btn btn-secondary">목록</a>
				</div>
			</div>
		</form>
	</div>
</body>
</html>
