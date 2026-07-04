<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*,com.isg.reservation.model.Reservation" %>

<%
  String ctx = request.getContextPath();
  List<Reservation> reservations = (List<Reservation>) request.getAttribute("reservations");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Gestion des réservations</title>
  <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>

<body>

  <nav class="nav">
    <div class="nav-inner">
      <div class="brand">
        <div class="logo">RS</div>
        <div>
          <div class="brand-title">ReservationSallesJEE</div>
          <div class="brand-sub">Gestion des réservations</div>
        </div>
      </div>

      <div class="nav-actions">
        <a class="btn btn-ghost" href="<%= ctx %>/home">Accueil</a>
        <a class="btn btn-ghost" href="<%= ctx %>/salles">Salles</a>
      </div>
    </div>
  </nav>

  <main class="container">

    <header class="header">
      <div>
        <h1>Gestion des réservations</h1>
        <p>Créer, consulter et supprimer les réservations. La contrainte d’unicité assure la disponibilité.</p>
      </div>

     <a class="btn btn-primary" href="<%= ctx %>/reservations?action=new">
  + Ajouter une réservation
</a>

    </header>

    <div class="panel" style="margin-top:16px;">
      <h2>Liste des réservations</h2>

      <%
        if (reservations == null) {
      %>
        <p class="muted">⚠️ Données non chargées (attribut <b>reservations</b> absent). Vérifie ReservationServlet.</p>
      <%
        } else if (reservations.isEmpty()) {
      %>
        <p class="muted">Aucune réservation pour le moment.</p>
      <%
        } else {
      %>

      <table class="table">
        <thead>
          <tr>
            <th>ID</th>
            <th>Salle</th>
            <th>Date</th>
            <th>Motif</th>
            <th>Personne</th>
            <th>Actions</th>
          </tr>
        </thead>
        <tbody>
          <%
            for (Reservation r : reservations) {
          %>
          <tr>
            <td><%= r.getId() %></td>
            <td><%= r.getSalleId() %></td>
            <td><%= r.getDateReservation() %></td>
            <td><%= r.getMotif() %></td>
            <td><%= r.getNomPersonne() %></td>
            <td class="actions">
              <!-- Si tu as une action edit dans ton servlet -->
              

              <a class="btn btn-small btn-danger"
                 href="<%= ctx %>/reservations?action=delete&id=<%= r.getId() %>"
                 onclick="return confirm('Supprimer cette réservation ?')">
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
