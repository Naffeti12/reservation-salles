package com.isg.reservation.dao;

import com.isg.reservation.model.Salle;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SalleDAO {

    public List<Salle> findAll() {
        List<Salle> list = new ArrayList<>();
        String sql = "SELECT id, nom, capacite, equipement FROM salles ORDER BY id DESC";

        try (Connection cnx = DBUtil.getConnection();
             PreparedStatement ps = cnx.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Salle s = new Salle();
                s.setId(rs.getInt("id"));
                s.setNom(rs.getString("nom"));
                s.setCapacite(rs.getInt("capacite"));
                s.setEquipement(rs.getString("equipement"));
                list.add(s);
            }

        } catch (SQLException e) {
            throw new RuntimeException("Erreur findAll salles: " + e.getMessage(), e);
        }

        return list;
    }

    public Salle findById(int id) {
        String sql = "SELECT id, nom, capacite, equipement FROM salles WHERE id=?";

        try (Connection cnx = DBUtil.getConnection();
             PreparedStatement ps = cnx.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Salle(
                            rs.getInt("id"),
                            rs.getString("nom"),
                            rs.getInt("capacite"),
                            rs.getString("equipement")
                    );
                }
                return null;
            }

        } catch (SQLException e) {
            throw new RuntimeException("Erreur findById salle: " + e.getMessage(), e);
        }
    }

    public void insert(Salle salle) {
        String sql = "INSERT INTO salles(nom, capacite, equipement) VALUES(?,?,?)";
        try (Connection cnx = DBUtil.getConnection();
             PreparedStatement ps = cnx.prepareStatement(sql)) {

            ps.setString(1, salle.getNom());
            ps.setInt(2, salle.getCapacite());
            ps.setString(3, salle.getEquipement());

            ps.executeUpdate();

        } catch (SQLException e) {
            throw new RuntimeException("Erreur insert salle: " + e.getMessage(), e);
        }
    }


    public void update(Salle salle) {
        String sql = "UPDATE salles SET nom=?, capacite=?, equipement=? WHERE id=?";

        try (Connection cnx = DBUtil.getConnection();
             PreparedStatement ps = cnx.prepareStatement(sql)) {

            ps.setString(1, salle.getNom());
            ps.setInt(2, salle.getCapacite());
            ps.setString(3, salle.getEquipement());
            ps.setInt(4, salle.getId());

            ps.executeUpdate();

        } catch (SQLException e) {
            throw new RuntimeException("Erreur update salle: " + e.getMessage(), e);
        }
    }

    public void delete(int id) {
        String sql = "DELETE FROM salles WHERE id=?";

        try (Connection cnx = DBUtil.getConnection();
             PreparedStatement ps = cnx.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.executeUpdate();

        } catch (SQLException e) {
            // Ici on peut détecter l'erreur FK et la gérer côté servlet pour afficher un message
            throw new RuntimeException("Erreur delete salle: " + e.getMessage(), e);
        }
    }
}
