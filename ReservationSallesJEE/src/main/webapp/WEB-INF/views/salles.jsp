<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*,com.isg.reservation.model.Salle" %>
<%
  String error = (String) request.getAttribute("error");
  if (error != null) {
%>
  <div class="alert"><%= error %></div>
<%
  }
%>

<%
  String ctx = request.getContextPath();
  List<Salle> salles = (List<Salle>) request.getAttribute("salles");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Gestion des salles</title>
  <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>

<body>

  <!-- NAVBAR (cohérente avec index) -->
  <nav class="nav">
    <div class="nav-inner">
      <div class="brand">
        <div class="logo">RS</div>
        <div>
          <div class="brand-title">ReservationSallesJEE</div>
          <div class="brand-sub">Gestion des salles</div>
        </div>
      </div>

      <div class="nav-actions">
        <a class="btn btn-ghost" href="<%= ctx %>/home">Accueil</a>
        <a class="btn btn-ghost" href="<%= ctx %>/reservations">Réservations</a>
      </div>
    </div>
  </nav>

  <!-- CONTENU -->
  <main class="container">

    <header class="header">
      <div>
        <h1>Gestion des salles</h1>
        <p>Ajouter, modifier, supprimer et consulter les salles.</p>
      </div>

      <a class="btn btn-primary" href="<%= ctx %>/salles?action=new">
        + Ajouter une salle
      </a>
    </header>

    <!-- TABLE -->
    <div class="panel" style="margin-top:16px;">
      <h2>Liste des salles</h2>

      <%
        if (salles == null || salles.isEmpty()) {
      %>
        <p class="muted">Aucune salle disponible.</p>
      <%
        } else {
      %>

      <table class="table">
        <thead>
          <tr>
            <th>ID</th>
            <th>Nom</th>
            <th>Capacité</th>
            <th>Équipement</th>
            <th>Actions</th>
          </tr>
        </thead>
        <tbody>
        <%
          for (Salle s : salles) {
        %>
          <tr>
            <td><%= s.getId() %></td>
            <td><%= s.getNom() %></td>
            <td><%= s.getCapacite() %></td>
            <td><%= s.getEquipement() %></td>
            <td class="actions">
              <a class="btn btn-small" href="<%= ctx %>/salles?action=edit&id=<%= s.getId() %>">
                Modifier
              </a>
              <a class="btn btn-small btn-danger"
                 href="<%= ctx %>/salles?action=delete&id=<%= s.getId() %>"
                 onclick="return confirm('Supprimer cette salle ?')">
                Supprimer
              </a>
            </td>
          </tr>
        <%
          }
        %>
        </tbody>
      </table>

      <%
        }
      %>
    </div>

  

  </main>

</body>
</html>
