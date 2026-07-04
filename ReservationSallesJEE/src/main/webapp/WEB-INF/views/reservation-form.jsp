<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*,com.isg.reservation.model.Salle,com.isg.reservation.model.Reservation" %>

<%
  String ctx = request.getContextPath();
  Reservation reservation = (Reservation) request.getAttribute("reservation");
  boolean edit = (reservation != null);

  List<Salle> salles = (List<Salle>) request.getAttribute("salles");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title><%= edit ? "Modifier une réservation" : "Ajouter une réservation" %></title>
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
        <a class="btn btn-ghost" href="<%= ctx %>/reservations">Réservations</a>
        <a class="btn btn-ghost" href="<%= ctx %>/salles">Salles</a>
      </div>
    </div>
  </nav>

  <main class="container">

    <header class="header">
      <div>
        <h1><%= edit ? "Modifier une réservation" : "Ajouter une réservation" %></h1>
        <p>Choisissez une salle et une date. Une salle ne peut pas être réservée deux fois le même jour.</p>
      </div>
    </header>

    <div class="panel" style="margin-top:16px; max-width:620px;">
    <%
  String error = (String) request.getAttribute("error");
  if (error != null) {
%>
  <div class="alert"><%= error %></div>
<%
  }
%>
    
      <form method="post" action="<%= ctx %>/reservations" class="form">

        <% if (edit) { %>
          <input type="hidden" name="id" value="<%= reservation.getId() %>">
        <% } %>

        <div class="form-group">
          <label for="salleId">Salle</label>

          <select id="salleId" name="salleId" class="select" required>
  <option value="">-- Choisir une salle --</option>
  <%
    if (salles != null) {
      for (com.isg.reservation.model.Salle s : salles) {
        int selectedId = edit ? reservation.getSalleId() : -1;
  %>
    <option value="<%= s.getId() %>" <%= (s.getId()==selectedId ? "selected" : "") %>>
  Salle <%= s.getNom() %> — <%= s.getCapacite() %> places
</option>

  <%
      }
    }
  %>
</select>



          <%
            if (salles == null || salles.isEmpty()) {
          %>
            <small class="muted">⚠️ Aucune salle trouvée. Ajoute d’abord une salle.</small>
          <%
            }
          %>
        </div>

        <div class="form-group">
          <label for="date_reservation">Date de réservation</label>
          <input type="date" id="dateReservation" name="dateReservation"
       value="<%= edit && reservation.getDateReservation()!=null ? reservation.getDateReservation().toString() : "" %>"
       required>

        </div>

        <div class="form-group">
          <label for="motif">Motif</label>
          <input
            type="text"
            id="motif"
            name="motif"
            placeholder="Ex: Réunion, cours, entretien..."
            value="<%= edit ? reservation.getMotif() : "" %>"
          >
        </div>

        <div class="form-group">
          <label for="nom_personne">Nom de la personne</label>
          <input type="text" id="nomPersonne" name="nomPersonne"
       value="<%= edit ? reservation.getNomPersonne() : "" %>">

        </div>

        <div class="form-actions">
          <button type="submit" class="btn btn-primary">
            <%= edit ? "Enregistrer les modifications" : "Créer la réservation" %>
          </button>
          <a href="<%= ctx %>/reservations" class="btn btn-ghost">Annuler</a>
        </div>

      </form>
    </div>

  </main>

</body>
</html>
