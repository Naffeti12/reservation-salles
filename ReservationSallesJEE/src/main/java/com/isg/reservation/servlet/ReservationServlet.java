package com.isg.reservation.servlet;

import com.isg.reservation.dao.ReservationDAO;
import com.isg.reservation.dao.SalleDAO;
import com.isg.reservation.model.Reservation;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.Date;

@WebServlet("/reservations")
public class ReservationServlet extends HttpServlet {

    private final ReservationDAO reservationDAO = new ReservationDAO();
    private final SalleDAO salleDAO = new SalleDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        

        if ("new".equals(action)) {
            req.setAttribute("salles", salleDAO.findAll());
            req.getRequestDispatcher("/WEB-INF/views/reservation-form.jsp").forward(req, resp);
            return;
        }

        if ("delete".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            reservationDAO.delete(id);
            resp.sendRedirect("reservations");
            return;
        }

        req.setAttribute("reservations", reservationDAO.findAll());
        req.getRequestDispatcher("/WEB-INF/views/reservations.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int salleId = Integer.parseInt(req.getParameter("salleId"));
        Date dateRes = Date.valueOf(req.getParameter("dateReservation"));
        String motif = req.getParameter("motif");
        String nomPersonne = req.getParameter("nomPersonne");

        // Vérifier disponibilité (exigence de l’énoncé)
        if (!reservationDAO.isDisponible(salleId, dateRes)) {
            req.setAttribute("error", "Salle non disponible à cette date !");
            req.setAttribute("salles", salleDAO.findAll());
            req.getRequestDispatcher("/WEB-INF/views/reservation-form.jsp").forward(req, resp);
            return;
        }

        Reservation r = new Reservation();
        r.setSalleId(salleId);
        r.setDateReservation(dateRes);
        r.setMotif(motif);
        r.setNomPersonne(nomPersonne);

        reservationDAO.insert(r);
        resp.sendRedirect("reservations");
    }
}
