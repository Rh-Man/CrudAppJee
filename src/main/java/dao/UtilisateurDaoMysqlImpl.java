package dao;

import java.io.IOException;
import java.io.InputStream;
import java.sql.*;
import java.util.ArrayList;
import java.util.Properties;

import beans.Utilisateur;

public class UtilisateurDaoMysqlImpl implements IUtilisateurDao {

	private static final String URL;
	private static final String USER;
	private static final String PASSWORD;

	// Chargement de la configuration depuis db.properties au démarrage
	static {
		Properties props = new Properties();
		try (InputStream is = UtilisateurDaoMysqlImpl.class
				.getClassLoader()
				.getResourceAsStream("db.properties")) {

			if (is == null) {
				throw new RuntimeException("Fichier db.properties introuvable dans le classpath");
			}
			props.load(is);
		} catch (IOException e) {
			throw new RuntimeException("Erreur lors du chargement de db.properties", e);
		}

		URL      = props.getProperty("db.url");
		USER     = props.getProperty("db.user");
		PASSWORD = props.getProperty("db.password");

		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
		} catch (ClassNotFoundException e) {
			throw new RuntimeException("Driver MySQL introuvable", e);
		}
	}

	private Connection getConnection() throws SQLException {
		return DriverManager.getConnection(URL, USER, PASSWORD);
	}

	@Override
	public boolean ajouter(Utilisateur utilisateur) {
		String sql = "INSERT INTO utilisateurs (nom, prenom, login, password) VALUES (?, ?, ?, ?)";
		try (Connection conn = getConnection();
			 PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

			ps.setString(1, utilisateur.getNom());
			ps.setString(2, utilisateur.getPrenom());
			ps.setString(3, utilisateur.getLogin());
			ps.setString(4, utilisateur.getPassword());
			int rows = ps.executeUpdate();

			if (rows > 0) {
				try (ResultSet keys = ps.getGeneratedKeys()) {
					if (keys.next()) utilisateur.setId(keys.getInt(1));
				}
				return true;
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return false;
	}

	@Override
	public boolean modifier(Utilisateur utilisateur) {
		String sql = "UPDATE utilisateurs SET nom=?, prenom=?, login=?, password=? WHERE id=?";
		try (Connection conn = getConnection();
			 PreparedStatement ps = conn.prepareStatement(sql)) {

			ps.setString(1, utilisateur.getNom());
			ps.setString(2, utilisateur.getPrenom());
			ps.setString(3, utilisateur.getLogin());
			ps.setString(4, utilisateur.getPassword());
			ps.setInt(5, utilisateur.getId());
			return ps.executeUpdate() > 0;

		} catch (SQLException e) {
			e.printStackTrace();
		}
		return false;
	}

	@Override
	public boolean supprimer(int id) {
		String sql = "DELETE FROM utilisateurs WHERE id=?";
		try (Connection conn = getConnection();
			 PreparedStatement ps = conn.prepareStatement(sql)) {

			ps.setInt(1, id);
			return ps.executeUpdate() > 0;

		} catch (SQLException e) {
			e.printStackTrace();
		}
		return false;
	}

	@Override
	public ArrayList<Utilisateur> lister() {
		ArrayList<Utilisateur> liste = new ArrayList<>();
		String sql = "SELECT id, nom, prenom, login, password FROM utilisateurs";
		try (Connection conn = getConnection();
			 PreparedStatement ps = conn.prepareStatement(sql);
			 ResultSet rs = ps.executeQuery()) {

			while (rs.next()) {
				liste.add(new Utilisateur(
					rs.getInt("id"),
					rs.getString("nom"),
					rs.getString("prenom"),
					rs.getString("login"),
					rs.getString("password")
				));
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return liste;
	}

	@Override
	public Utilisateur get(int id) {
		String sql = "SELECT id, nom, prenom, login, password FROM utilisateurs WHERE id=?";
		try (Connection conn = getConnection();
			 PreparedStatement ps = conn.prepareStatement(sql)) {

			ps.setInt(1, id);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					return new Utilisateur(
						rs.getInt("id"),
						rs.getString("nom"),
						rs.getString("prenom"),
						rs.getString("login"),
						rs.getString("password")
					);
				}
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return null;
	}
}
