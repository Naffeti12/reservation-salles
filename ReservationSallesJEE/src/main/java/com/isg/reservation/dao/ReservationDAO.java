package com.isg.reservation.dao;

import com.isg.reservation.model.Reservation;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ReservationDAO {

    public List<Reservation> findAll() {
        List<Reservation> list = new ArrayList<>();

        String sql = "SELECT id, salle_id, date_reservation, motif, nom_personne " +
                     "FROM reservations ORDER BY id DESC";

        try (Connection cnx = DBUtil.getConnection();
             PreparedStatement ps = cnx.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Reservation r = new Reservation(
                        rs.getInt("id"),
                        rs.getInt("salle_id"),
                        rs.getDate("date_reservation"),
                        rs.getString("motif"),
                        rs.getString("nom_personne")
                );
                list.add(r);
            }

        } catch (SQLException e) {
            throw new RuntimeException("Erreur findAll reservations: " + e.getMessage(), e);
        }

        return list;
    }

    // ✅ Vérifie si une salle est déjà réservée à une date donnée
    public boolean isDisponible(int salleId, Date dateReservation) {
        String sql = "SELECT COUNT(*) FROM reservations WHERE salle_id=? AND date_reservation=?";

        try (Connection cnx = DBUtil.getConnection();
             PreparedStatement ps = cnx.prepareStatement(sql)) {

            ps.setInt(1, salleId);
            ps.setDate(2, dateReservation);

            try (ResultSet rs = ps.executeQuery()) {
                rs.next();
                return rs.getInt(1) == 0; // 0 => libre
            }

        } catch (SQLException e) {
            throw new RuntimeException("Erreur isDisponible: " + e.getMessage(), e);
        }
    }

    // ✅ Ajout réservation
    public void insert(Reservation res) {
        String sql = "INSERT INTO reservations(salle_id, date_reservation, motif, nom_personne) " +
                     "VALUES(?,?,?,?)";

        try (Connection cnx = DBUtil.getConnection();
             PreparedStatement ps = cnx.prepareStatement(sql)) {

            ps.setInt(1, res.getSalleId());
            ps.setDate(2, res.getDateReservation());
            ps.setString(3, res.getMotif());
            ps.setString(4, res.getNomPersonne());

            ps.executeUpdate();

        } catch (SQLException e) {
            throw new RuntimeException("Erreur insert reservation: " + e.getMessage(), e);
        }
    }

    // ✅ Suppression réservation
    public void delete(int id) {
        String sql = "DELETE FROM reservations WHERE id=?";

        try (Connection cnx = DBUtil.getConnection();
             PreparedStatement ps = cnx.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.executeUpdate();

        } catch (SQLException e) {
            throw new RuntimeException("Erreur delete reservation: " + e.getMessage(), e);
        }
    }

    // ✅ NOUVEAU : pour empêcher suppression d'une salle si elle a des réservations
    public boolean existsBySalleId(int salleId) {
        String sql = "SELECT 1 FROM reservations WHERE salle_id = ? LIMIT 1";
        try (Connection cnx = DBUtil.getConnection();
             PreparedStatement ps = cnx.prepareStatement(sql)) {

            ps.setInt(1, salleId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }

        } catch (SQLException e) {
            throw new RuntimeException("Erreur existsBySalleId: " + e.getMessage(), e);
        }
    }


    // ✅ BONUS (utile pour edit)
    public Reservation findById(int id) {
        String sql = "SELECT id, salle_id, date_reservation, motif, nom_personne " +
                     "FROM reservations WHERE id=?";

        try (Connection cnx = DBUtil.getConnection();
             PreparedStatement ps = cnx.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Reservation(
                            rs.getInt("id"),
                            rs.getInt("salle_id"),
                            rs.getDate("date_reservation"),
                            rs.getString("motif"),
                            rs.getString("nom_personne")
                    );
                }
                return null;
            }

        } catch (SQLException e) {
            throw new RuntimeException("Erreur findById reservation: " + e.getMessage(), e);
        }
    }
}
