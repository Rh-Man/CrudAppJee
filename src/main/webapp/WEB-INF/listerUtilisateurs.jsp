<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="beans.Utilisateur" %>
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Liste des utilisateurs — CrudApp</title>
<link rel="stylesheet" href="<%= request.getContextPath() %>/style.css">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>👥</text></svg>">
</head>
<body>

<div class="container">
    <h1>Gestion des Utilisateurs</h1>

    <a class="btn btn-primary" href="<%= request.getContextPath() %>/add">Ajouter un utilisateur</a>

    <%
        List<Utilisateur> utilisateurs = (List<Utilisateur>) request.getAttribute("utilisateurs");
        String message = request.getParameter("message");
        String status  = request.getParameter("status");
        if (message != null && status != null) {
    %>
        <div class="message <%= status.equals("success") ? "success" : "error" %>">
            <%= message %>
        </div>
    <% } %>

    <%
        if (utilisateurs == null || utilisateurs.isEmpty()) {
    %>
        <div class="empty">Aucun utilisateur trouvé.</div>
    <%
        } else {
    %>
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Nom</th>
                <th>Prénom</th>
                <th>Login</th>
                <th>Mot de passe</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
        <%
            for (Utilisateur u : utilisateurs) {
        %>
            <tr>
                <td><%= u.getId() %></td>
                <td><%= u.getNom() %></td>
                <td><%= u.getPrenom() %></td>
                <td><%= u.getLogin() %></td>
                <td><%= u.getPassword() %></td>
                <td>
                    <a class="btn btn-success" href="<%= request.getContextPath() %>/update?id=<%= u.getId() %>">Modifier</a>
                    <a class="btn btn-danger"  href="<%= request.getContextPath() %>/delete?id=<%= u.getId() %>" onclick="return confirm('Êtes-vous sûr de vouloir supprimer cet utilisateur ?')">Supprimer</a>
                </td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
    <% } %>
</div>

</body>
</html>
