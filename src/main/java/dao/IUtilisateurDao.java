package dao;

import java.util.ArrayList;

import beans.Utilisateur;

public interface IUtilisateurDao {
	boolean ajouter(Utilisateur utilisateur);
	boolean modifier(Utilisateur utilisateur);
	boolean supprimer(int id);
	ArrayList<Utilisateur> lister();
	Utilisateur get(int id);
}
