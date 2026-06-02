package ex11;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class AlbumDAO {
	Connection conn = null;
	PreparedStatement pstmt = null;

	final String JDBC_DRIVER = "org.h2.Driver";
	final String JDBC_URL = "jdbc:h2:tcp://localhost/~/albummarketdb";

	public void open() {
		try {
			Class.forName(JDBC_DRIVER);
			conn = DriverManager.getConnection(JDBC_URL, "user1", "1234");
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	public void close() {
		try {
			if (pstmt != null) pstmt.close();
			if (conn != null) conn.close();
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	public void insert(Album album) {
		open();

		String sql = "INSERT INTO album(album_id, album_name, artist, genre, agency, distributor, release_date, price, stock, album_condition, album_img) "
				+ "VALUES(?,?,?,?,?,?,?,?,?,?,?)";

		try {
			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, album.getAlbumId());
			pstmt.setString(2, album.getAlbumName());
			pstmt.setString(3, album.getArtist());
			pstmt.setString(4, album.getGenre());
			pstmt.setString(5, album.getAgency());
			pstmt.setString(6, album.getDistributor());
			pstmt.setDate(7, album.getReleaseDate());
			pstmt.setInt(8, album.getPrice() == null ? 0 : album.getPrice());
			pstmt.setInt(9, album.getStock() == null ? 0 : album.getStock());
			pstmt.setString(10, album.getAlbumCondition());
			pstmt.setString(11, album.getAlbumImg());
			pstmt.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			close();
		}
	}

	public List<Album> findAll() {
		open();
		List<Album> albums = new ArrayList<>();

		try {
			pstmt = conn.prepareStatement("SELECT * FROM album ORDER BY album_id");
			ResultSet rs = pstmt.executeQuery();

			while (rs.next()) {
				albums.add(mapAlbum(rs));
			}
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			close();
		}

		return albums;
	}

	public List<Album> findAlbums(String keyword, String genre, String sort) {
		open();
		List<Album> albums = new ArrayList<>();
		List<String> params = new ArrayList<>();

		StringBuilder sql = new StringBuilder("SELECT * FROM album WHERE 1=1");

		if (keyword != null && !keyword.trim().isEmpty()) {
			sql.append(" AND (album_name LIKE ? OR artist LIKE ? OR agency LIKE ? OR distributor LIKE ?)");
			String likeKeyword = "%" + keyword.trim() + "%";
			params.add(likeKeyword);
			params.add(likeKeyword);
			params.add(likeKeyword);
			params.add(likeKeyword);
		}

		if (genre != null && !genre.trim().isEmpty()) {
			sql.append(" AND genre LIKE ?");
			params.add("%" + genre.trim() + "%");
		}

		if ("priceAsc".equals(sort)) {
			sql.append(" ORDER BY price ASC");
		} else if ("priceDesc".equals(sort)) {
			sql.append(" ORDER BY price DESC");
		} else if ("latest".equals(sort)) {
			sql.append(" ORDER BY release_date DESC");
		} else {
			sql.append(" ORDER BY album_id ASC");
		}

		try {
			pstmt = conn.prepareStatement(sql.toString());
			for (int i = 0; i < params.size(); i++) {
				pstmt.setString(i + 1, params.get(i));
			}

			ResultSet rs = pstmt.executeQuery();
			while (rs.next()) {
				albums.add(mapAlbum(rs));
			}
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			close();
		}

		return albums;
	}

	public Album find(String albumId) {
		open();
		Album album = null;

		try {
			pstmt = conn.prepareStatement("SELECT * FROM album WHERE album_id = ?");
			pstmt.setString(1, albumId);
			ResultSet rs = pstmt.executeQuery();

			if (rs.next()) {
				album = mapAlbum(rs);
			}
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			close();
		}

		return album;
	}

	public void update(Album album) {
		open();

		String sql = "UPDATE album SET album_name = ?, artist = ?, genre = ?, agency = ?, distributor = ?, release_date = ?, "
				+ "price = ?, stock = ?, album_condition = ?, album_img = ? WHERE album_id = ?";

		try {
			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, album.getAlbumName());
			pstmt.setString(2, album.getArtist());
			pstmt.setString(3, album.getGenre());
			pstmt.setString(4, album.getAgency());
			pstmt.setString(5, album.getDistributor());
			pstmt.setDate(6, album.getReleaseDate());
			pstmt.setInt(7, album.getPrice() == null ? 0 : album.getPrice());
			pstmt.setInt(8, album.getStock() == null ? 0 : album.getStock());
			pstmt.setString(9, album.getAlbumCondition());
			pstmt.setString(10, album.getAlbumImg());
			pstmt.setString(11, album.getAlbumId());
			pstmt.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			close();
		}
	}

	public void delete(String albumId) {
		open();

		try {
			pstmt = conn.prepareStatement("DELETE FROM album WHERE album_id = ?");
			pstmt.setString(1, albumId);
			pstmt.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			close();
		}
	}

	private Album mapAlbum(ResultSet rs) throws SQLException {
		Album album = new Album();
		album.setAlbumId(rs.getString("album_id"));
		album.setAlbumName(rs.getString("album_name"));
		album.setArtist(rs.getString("artist"));
		album.setGenre(rs.getString("genre"));
		album.setAgency(rs.getString("agency"));
		album.setDistributor(rs.getString("distributor"));
		album.setReleaseDate(rs.getDate("release_date"));
		album.setPrice(rs.getInt("price"));
		album.setStock(rs.getInt("stock"));
		album.setAlbumCondition(rs.getString("album_condition"));
		album.setAlbumImg(rs.getString("album_img"));
		return album;
	}
}
