<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.isg.reservation.model.Salle" %>

<%
  String ctx = request.getContextPath();
  Salle salle = (Salle) request.getAttribute("salle");
  boolean edit = (salle != null);
%>

<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title><%= edit ? "Modifier une salle" : "Ajouter une salle" %></title>
  <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>

<body>

  <!-- NAVBAR -->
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
        <a class="btn btn-ghost" href="<%= ctx %>/salles">Salles</a>
        <a class="btn btn-ghost" href="<%= ctx %>/reservations">Réservations</a>
      </div>
    </div>
  </nav>

  <!-- CONTENU -->
  <main class="container">

    <header class="header">
      <div>
        <h1><%= edit ? "Modifier une salle" : "Ajouter une salle" %></h1>
        <p>
          <%= edit
              ? "Mettre à jour les informations de la salle."
              : "Créer une nouvelle salle disponible à la réservation." %>
        </p>
      </div>
    </header>

    <!-- FORMULAIRE -->
    <div class="panel" style="margin-top:16px; max-width:520px;">

      <form method="post" action="<%= ctx %>/salles" class="form">

        <% if (edit) { %>
          <input type="hidden" name="id" value="<%= salle.getId() %>">
        <% } %>

        <div class="form-group">
          <label for="nom">Nom de la salle</label>
          <input
            type="text"
            id="nom"
            name="nom"
            placeholder="Ex: Salle A"
            value="<%= edit ? salle.getNom() : "" %>"
            required
          >
        </div>

        <div class="form-group">
          <label for="capacite">Capacité</label>
          <input
            type="number"
            id="capacite"
            name="capacite"
            placeholder="Ex: 30"
            min="1"
            value="<%= edit ? salle.getCapacite() : "" %>"
            required
          >
        </div>

        <div class="form-group">
          <label for="equipement">Équipement</label>
          <input
            type="text"
            id="equipement"
            name="equipement"
            placeholder="Projecteur, TV, Tableau..."
            value="<%= edit ? salle.getEquipement() : "" %>"
          >
        </div>

        <div class="form-actions">
          <button type="submit" class="btn btn-primary">
            <%= edit ? "Enregistrer les modifications" : "Créer la salle" %>
          </button>

          <a href="<%= ctx %>/salles" class="btn btn-ghost">
            Annuler
          </a>
        </div>

      </form>
    </div>

  </main>

</body>
</html>
