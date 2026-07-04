<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
  String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Réservation Salles</title>
  <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>

  <!-- NAVBAR (comme les autres pages) -->
  <nav class="nav">
    <div class="nav-inner">
      <div class="brand">
        <div class="logo">RS</div>
        <div>
          <div class="brand-title">ReservationSallesJEE</div>
          <div class="brand-sub">Accueil</div>
        </div>
      </div>

      <div class="nav-actions">
        <a class="btn btn-ghost" href="<%= ctx %>/salles">Salles</a>
        <a class="btn btn-ghost" href="<%= ctx %>/reservations">Réservations</a>
      </div>
    </div>
  </nav>

  <!-- HOME -->
  <main class="container home">
<header class="header header-center">
  <div>
    <h1>Réservation de Salles</h1>
    <p>Gérez les salles et planifiez les réservations facilement.</p>
  </div>
</header>

    <section class="grid grid-fill">
      <a class="card" href="<%= ctx %>/salles">
        <div>
          <h2>🏢 Gestion des salles</h2>
          <p>Ajouter, modifier, supprimer et consulter les salles.</p>
        </div>
        <span class="link">Ouvrir &rarr;</span>
      </a>

      <a class="card" href="<%= ctx %>/reservations">
        <div>
          <h2>📅 Gestion des réservations</h2>
          <p>Créer des réservations et vérifier la disponibilité.</p>
        </div>
        <span class="link">Ouvrir &rarr;</span>
      </a>
    </section>

    <footer class="footer">
      <small>© ReservationSallesJEE</small>
    </footer>
  </main>

</body>
</html>
