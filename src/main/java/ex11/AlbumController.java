package ex11;

import java.io.File;
import java.io.IOException;
import java.sql.Date;
import javax.servlet.ServletConfig;
import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

@WebServlet("/bm3control")
@MultipartConfig(
		fileSizeThreshold = 1024 * 1024,
		maxFileSize = 1024 * 1024 * 10,
		maxRequestSize = 1024 * 1024 * 20
)
public class AlbumController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private AlbumDAO dao;
	private ServletContext ctx;

	public void init(ServletConfig config) throws ServletException {
		super.init(config);
		dao = new AlbumDAO();
		ctx = getServletContext();
	}

	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("utf-8");
		String action = request.getParameter("action");
		String view = "";

		if (action == null) {
			getServletContext().getRequestDispatcher("/bm3control?action=welcome").forward(request, response);
			return;
		}

		switch (action) {
			case "welcome": view = welcome(request, response); break;
			case "login": view = login(request, response); break;
			case "welcomeUser": view = welcomeUser(request, response); break;
			case "albumList":
			case "productInfoList": view = albumList(request, response); break;
			case "albumInfo":
			case "productInfo": view = albumInfo(request, response); break;
			case "addAlbum":
			case "addProduct": view = addAlbum(request, response); break;
			case "updateAlbum": view = updateAlbum(request, response); break;
			case "processLogin": view = processLogin(request, response); break;
			case "processLogout": view = processLogout(request, response); break;
			case "processAddAlbum":
			case "processAddProduct": view = processAddAlbum(request, response); break;
			case "processUpdateAlbum": view = processUpdateAlbum(request, response); break;
			case "processDeleteAlbum": view = processDeleteAlbum(request, response); break;
			default: view = welcome(request, response); break;
		}

		getServletContext().getRequestDispatcher("/ex11/" + view).forward(request, response);
	}

	private String welcome(HttpServletRequest request, HttpServletResponse response) {
		return "welcome.jsp";
	}

	private String login(HttpServletRequest request, HttpServletResponse response) {
		return "login.jsp";
	}

	private String welcomeUser(HttpServletRequest request, HttpServletResponse response) {
		return "welcomeUser.jsp";
	}

	private String albumList(HttpServletRequest request, HttpServletResponse response) {
		String keyword = request.getParameter("keyword");
		String genre = request.getParameter("genre");
		String sort = request.getParameter("sort");

		request.setAttribute("albums", dao.findAlbums(keyword, genre, sort));
		request.setAttribute("keyword", keyword);
		request.setAttribute("genre", genre);
		request.setAttribute("sort", sort);
		return "productInfoList.jsp";
	}

	private String albumInfo(HttpServletRequest request, HttpServletResponse response) {
		String albumId = getAlbumId(request);
		request.setAttribute("album", dao.find(albumId));
		return "productInfo.jsp";
	}

	private String addAlbum(HttpServletRequest request, HttpServletResponse response) {
		return "addProduct.jsp";
	}

	private String updateAlbum(HttpServletRequest request, HttpServletResponse response) {
		String albumId = getAlbumId(request);
		request.setAttribute("album", dao.find(albumId));
		return "updateAlbum.jsp";
	}

	private String processLogin(HttpServletRequest request, HttpServletResponse response) {
		String id = request.getParameter("id");
		String password = request.getParameter("password");

		if ("admin".equals(id) && "1234".equals(password)) {
			HttpSession session = request.getSession();
			session.setAttribute("sessionId", id);
			return "welcomeUser.jsp";
		}

		request.setAttribute("error", "관리자 계정 정보가 올바르지 않습니다.");
		return "login.jsp";
	}

	private String processLogout(HttpServletRequest request, HttpServletResponse response) {
		HttpSession session = request.getSession();
		session.invalidate();
		return "welcome.jsp";
	}

	public String processAddAlbum(HttpServletRequest request, HttpServletResponse response) {
		try {
			Album album = buildAlbum(request, null);
			dao.insert(album);
		} catch (Exception e) {
			e.printStackTrace();
			ctx.log("음반 등록 과정에서 문제가 발생했습니다. : " + e.getMessage());
		}

		return albumList(request, response);
	}

	public String processUpdateAlbum(HttpServletRequest request, HttpServletResponse response) {
		String albumId = request.getParameter("albumId");

		try {
			Album oldAlbum = dao.find(albumId);
			Album album = buildAlbum(request, oldAlbum == null ? null : oldAlbum.getAlbumImg());
			dao.update(album);
		} catch (Exception e) {
			e.printStackTrace();
			ctx.log("음반 수정 과정에서 문제가 발생했습니다. : " + e.getMessage());
		}

		request.setAttribute("album", dao.find(albumId));
		return "productInfo.jsp";
	}

	public String processDeleteAlbum(HttpServletRequest request, HttpServletResponse response) {
		dao.delete(getAlbumId(request));
		return albumList(request, response);
	}

	private Album buildAlbum(HttpServletRequest request, String oldImage) throws IOException, ServletException {
		Album album = new Album();
		album.setAlbumId(request.getParameter("albumId"));
		album.setAlbumName(request.getParameter("albumName"));
		album.setArtist(request.getParameter("artist"));
		album.setGenre(request.getParameter("genre"));
		album.setAgency(request.getParameter("agency"));
		album.setDistributor(request.getParameter("distributor"));
		album.setReleaseDate(parseDate(request.getParameter("releaseDate")));
		album.setPrice(parseInt(request.getParameter("price")));
		album.setStock(parseInt(request.getParameter("stock")));
		album.setAlbumCondition(request.getParameter("albumCondition"));
		album.setAlbumImg(saveImage(request.getPart("file"), oldImage));
		return album;
	}

	private String saveImage(Part part, String oldImage) throws IOException {
		String fileName = getFilename(part);

		if (fileName == null || fileName.isEmpty()) {
			return oldImage;
		}

		File dir = new File("C:/Temp/img");
		if (!dir.exists()) {
			dir.mkdirs();
		}

		part.write("C:/Temp/img/" + fileName);
		return "/img/" + fileName;
	}

	private String getAlbumId(HttpServletRequest request) {
		String albumId = request.getParameter("albumId");
		if (albumId == null || albumId.isEmpty()) {
			albumId = request.getParameter("id");
		}
		return albumId;
	}

	private Integer parseInt(String value) {
		if (value == null || value.trim().isEmpty()) {
			return 0;
		}
		return Integer.parseInt(value);
	}

	private Date parseDate(String value) {
		if (value == null || value.trim().isEmpty()) {
			return null;
		}
		return Date.valueOf(value);
	}

	private String getFilename(Part part) {
		if (part == null) {
			return null;
		}

		String header = part.getHeader("content-disposition");
		if (header == null) {
			return null;
		}

		for (String content : header.split(";")) {
			if (content.trim().startsWith("filename")) {
				return content.substring(content.indexOf('=') + 1).trim().replace("\"", "");
			}
		}

		return null;
	}
}
