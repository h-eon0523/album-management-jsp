# Album Management JSP Project

JSP/Servlet 기반 MVC 패턴을 활용하여 개발한 음반 관리 웹 애플리케이션입니다.

기존 Book Market 프로젝트를 음반 관리 시스템으로 확장하였으며, 음반 등록, 조회, 수정, 삭제(CRUD) 기능과 검색, 정렬, 장르 필터 기능을 제공합니다.

---

## Features

### 관리자 기능
- 관리자 로그인
- 음반 등록
- 음반 수정
- 음반 삭제

### 음반 관리 기능
- 음반 목록 조회
- 음반 상세 조회
- 음반 이미지 출력
- 음반 검색

### 검색 및 필터 기능
- 음반명 검색
- 아티스트 검색
- 기획사 검색
- 유통사 검색
- 낮은 가격순 정렬
- 높은 가격순 정렬
- 최신순 정렬
- 장르별 필터링

---

## Tech Stack

### Backend
- Java 17
- JSP
- Servlet
- JDBC

### Database
- H2 Database

### Build Tool
- Maven

### Server
- Apache Tomcat 9

### Frontend
- HTML
- CSS
- Bootstrap 4
- JSTL

---

## Project Structure

```text
album
 ├─ src/main/java/ex11
 │   ├─ Album.java
 │   ├─ AlbumDAO.java
 │   └─ AlbumController.java
 │
 ├─ src/main/webapp/ex11
 │   ├─ welcome.jsp
 │   ├─ login.jsp
 │   ├─ welcomeUser.jsp
 │   ├─ productInfoList.jsp
 │   ├─ productInfo.jsp
 │   ├─ addProduct.jsp
 │   ├─ updateAlbum.jsp
 │   └─ img
 │       ├─ album1.jpg
 │       ├─ album2.jpg
 │       └─ ...
 │
 ├─ pom.xml
 └─ album.sql
```

---

## Database Schema

### users

| Column | Type |
|----------|----------|
| user_id | INT |
| login_id | VARCHAR |
| password | VARCHAR |
| name | VARCHAR |
| role | VARCHAR |

### album

| Column | Type |
|----------|----------|
| album_id | VARCHAR |
| album_name | VARCHAR |
| artist | VARCHAR |
| genre | VARCHAR |
| agency | VARCHAR |
| distributor | VARCHAR |
| release_date | DATE |
| price | INT |
| stock | INT |
| album_condition | VARCHAR |
| album_img | VARCHAR |

---

## Default Admin Account

```text
ID : admin
PW : 1234
```

---

# Installation & Execution

## 1. Clone Repository

```bash
git clone https://github.com/h-eon0523/album-management-jsp.git
```

---

## 2. Import Project

Eclipse 실행

```text
File
 └ Import
    └ Maven
       └ Existing Maven Projects
```

프로젝트 경로 선택

```text
C:\Users\사용자명\eclipse-workspace\album
```

Finish 클릭

---

## 3. Update Maven

프로젝트 우클릭

```text
Maven
 └ Update Project
```

---

## 4. Create H2 Database

H2 Console 실행

Database 생성

```text
Database Path : ~/albummarketdb
Username      : user1
Password      : 1234
```

---

## 5. Connect H2

```text
JDBC URL : jdbc:h2:tcp://localhost/~/albummarketdb
User Name : user1
Password : 1234
```

---

## 6. Execute SQL Script

프로젝트에 포함된

```text
album.sql
```

파일 전체 실행

실행 확인

```sql
SELECT COUNT(*) FROM album;
```

정상 결과

```text
21
```

---

## 7. Configure Tomcat

Tomcat 9 추가

```text
Window
 └ Show View
    └ Servers
```

프로젝트 추가

```text
Tomcat
 └ Add and Remove
```

album 프로젝트 추가

---

## 8. Run Server

Tomcat Start

---

## Access URL

### Main

```text
http://localhost:8080/exercise/bm3control?action=welcome
```

### Album List

```text
http://localhost:8080/exercise/bm3control?action=albumList
```

### Album Detail

```text
http://localhost:8080/exercise/bm3control?action=albumInfo&albumId=A001
```

### Album Registration

```text
http://localhost:8080/exercise/bm3control?action=addAlbum
```

---

## Search Examples

### Search Artist

```text
/exercise/bm3control?action=albumList&keyword=SHINee
```

### Low Price Order

```text
/exercise/bm3control?action=albumList&sort=priceAsc
```

### High Price Order

```text
/exercise/bm3control?action=albumList&sort=priceDesc
```

### Latest Order

```text
/exercise/bm3control?action=albumList&sort=latest
```

### Genre Filter

```text
/exercise/bm3control?action=albumList&genre=댄스
```

---

## Sample Data

총 21개의 음반 데이터가 포함되어 있습니다.

예시:

- SHINee - Atmos
- YERIN - REACH YOU
- STAYC - 2:LOVE
- JAY B - TR.EE
- ROY KIM - Bloom Again
- RIIZE - II
- ITZY - Motto

---

## Troubleshooting

### H2 Connection Error

확인 사항

```text
H2 Console 실행 여부
```

```text
jdbc:h2:tcp://localhost/~/albummarketdb
```

---

### Image Not Displayed

이미지 위치 확인

```text
src/main/webapp/ex11/img
```

DB 경로 확인

```text
/ex11/img/album1.jpg
```

브라우저 테스트

```text
http://localhost:8080/exercise/ex11/img/album1.jpg
```
