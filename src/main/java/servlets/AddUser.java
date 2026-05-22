package servlets;

import java.io.IOException;
import java.net.URLEncoder;

import beans.Utilisateur;
import dao.DaoFactory;
import dao.IUtilisateurDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/add")
public class AddUser extends HttpServlet {

	private IUtilisateurDao dao = DaoFactory.getUtilisateurDao();

	private static final String FORM_ADD_USER_VIEW = "/WEB-INF/ajouterUtilisateur.jsp";

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		getServletContext().getRequestDispatcher(FORM_ADD_USER_VIEW).forward(request, response);

	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String nom = request.getParameter("nom");
		String prenom = request.getParameter("prenom");
		String login = request.getParameter("login");
		String password = request.getParameter("password");
		Utilisateur u = new Utilisateur(nom, prenom, login, password);
		String message = "Erreur lors de l'ajout";
		boolean status = false;
		if (dao.ajouter(u)) {
			message = "Ajout effectué avec succès";
			status = true;
		}
		String url = String.format("list?message=%s&status=%s", URLEncoder.encode(message, "UTF-8"),
				status ? "success" : "error");
		response.sendRedirect(url);
	}

}
