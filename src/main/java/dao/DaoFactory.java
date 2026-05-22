package dao;

public class DaoFactory {

	private DaoFactory() {}

	public static IUtilisateurDao getUtilisateurDao() {
		// Implémentation MySQL via MAMP (port 8889)
		return new UtilisateurDaoMysqlImpl();
	}

}
