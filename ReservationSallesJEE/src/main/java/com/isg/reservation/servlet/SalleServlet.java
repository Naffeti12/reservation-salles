package com.isg.reservation.servlet;

import com.isg.reservation.dao.SalleDAO;
import com.isg.reservation.model.Salle;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.isg.reservation.dao.ReservationDAO;

import java.io.IOException;

@WebServlet("/salles")
public class SalleServlet extends HttpServlet {

    private final SalleDAO salleDAO = new SalleDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("new".equals(action)) {
            req.getRequestDispatcher("/WEB-INF/views/salle-form.jsp").forward(req, resp);
            return;
        }

        if ("edit".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            Salle salle = salleDAO.findById(id);
            req.setAttribute("salle", salle);
            req.getRequestDispatcher("/WEB-INF/views/salle-form.jsp").forward(req, resp);
            return;
        }
        if ("delete".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));

            ReservationDAO reservationDAO = new ReservationDAO();
            if (reservationDAO.existsBySalleId(id)) {
                req.setAttribute("error", "Impossible de supprimer : cette salle possède des réservations.");
                req.setAttribute("salles", salleDAO.findAll());
                req.getRequestDispatcher("/WEB-INF/views/salles.jsp").forward(req, resp);
                return;
            }

            salleDAO.delete(id);
            resp.sendRedirect("salles");
            return;
        }



        // action par défaut: liste
        req.setAttribute("salles", salleDAO.findAll());
        req.getRequestDispatcher("/WEB-INF/views/salles.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String idStr = req.getParameter("id");
        String nom = req.getParameter("nom");
        int capacite = Integer.parseInt(req.getParameter("capacite"));
        String equipement = req.getParameter("equipement");

        Salle s = new Salle();
        s.setNom(nom);
        s.setCapacite(capacite);
        s.setEquipement(equipement);

        if (idStr == null || idStr.isEmpty()) {
            salleDAO.insert(s);
        } else {
            s.setId(Integer.parseInt(idStr));
            salleDAO.update(s);
        }

        resp.sendRedirect("salles");
    }
}
