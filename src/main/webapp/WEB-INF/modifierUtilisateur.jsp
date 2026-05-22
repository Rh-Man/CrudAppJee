<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="beans.Utilisateur" %>
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Modifier un utilisateur — CrudApp</title>
<link rel="stylesheet" href="<%= request.getContextPath() %>/style.css">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>✏️</text></svg>">
</head>
<body>
<% Utilisateur utilisateur = (Utilisateur) request.getAttribute("utilisateur"); %>

<div class="container">
    <h1>Modifier l'Utilisateur</h1>

    <form action="update" method="post">
        <input type="hidden" name="id" value="<%= utilisateur.getId() %>">

        <div class="form-group">
            <label for="nom">Nom</label>
            <input type="text" name="nom" id="nom"
                   value="<%= utilisateur.getNom() == null ? "" : utilisateur.getNom().trim() %>" required>
        </div>
        <div class="form-group">
            <label for="prenom">Prénom</label>
            <input type="text" name="prenom" id="prenom"
                   value="<%= utilisateur.getPrenom() == null ? "" : utilisateur.getPrenom().trim() %>" required>
        </div>
        <div class="form-group">
            <label for="login">Login</label>
            <input type="text" name="login" id="login"
                   value="<%= utilisateur.getLogin() == null ? "" : utilisateur.getLogin().trim() %>" required>
        </div>
        <div class="form-group">
            <label for="password">Mot de passe</label>
            <input type="password" name="password" id="password"
                   value="<%= utilisateur.getPassword() %>" required>
        </div>
        <input type="submit" value="✓ Enregistrer les modifications">
    </form>

    <a class="back-link" href="<%= request.getContextPath() %>/list">Retour à la liste</a>
</div>

</body>
</html>