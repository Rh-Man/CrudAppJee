package servlets;

import java.io.IOException;

import dao.DaoFactory;
import dao.IUtilisateurDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/list")
public class ListUser extends HttpServlet {

	private IUtilisateurDao dao = DaoFactory.getUtilisateurDao();

	private static final String LIST_USERS_VIEW = "/WEB-INF/listerUtilisateurs.jsp";

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setAttribute("utilisateurs", dao.lister());

		getServletContext().getRequestDispatcher(LIST_USERS_VIEW).forward(request, response);

	}
}
