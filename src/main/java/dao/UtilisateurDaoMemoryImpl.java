package dao;

import java.util.ArrayList;

import beans.Utilisateur;

public class UtilisateurDaoMemoryImpl implements IUtilisateurDao {
	private final ArrayList<Utilisateur> utilisateurs = new ArrayList<Utilisateur>();
	private int count = 0;

	public boolean ajouter(Utilisateur utilisateur) {
		utilisateur.setId(++count);
		utilisateurs.add(utilisateur);
		return true;
	}

	public boolean modifier(Utilisateur utilisateur) {
		for (Utilisateur u : utilisateurs) {
			if (u.getId() == utilisateur.getId()) {
				u.setNom(utilisateur.getNom());
				u.setPassword(utilisateur.getPassword());
				u.setPrenom(utilisateur.getPrenom());
				u.setLogin(utilisateur.getLogin());
				return true;
			}
		}
		return false;
	}

	public boolean supprimer(int id) {
		for (Utilisateur u : utilisateurs) {
			if (u.getId() == id) {
				utilisateurs.remove(u);
				return true;
			}
		}
		return false;
	}

	public ArrayList<Utilisateur> lister() {
		return utilisateurs;
	}

	public Utilisateur get(int id) {
		for (Utilisateur u : utilisateurs) {
			if (u.getId() == id) {
				return u;
			}
		}
		return null;
	}
}
