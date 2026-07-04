package com.isg.reservation.model;

import java.sql.Date;

public class Reservation {

    private int id;
    private int salleId;
    private Date dateReservation;
    private String motif;
    private String nomPersonne;

    public Reservation() {}

    public Reservation(int id, int salleId, Date dateReservation, String motif, String nomPersonne) {
        this.id = id;
        this.salleId = salleId;
        this.dateReservation = dateReservation;
        this.motif = motif;
        this.nomPersonne = nomPersonne;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getSalleId() { return salleId; }
    public void setSalleId(int salleId) { this.salleId = salleId; }

    public Date getDateReservation() { return dateReservation; }
    public void setDateReservation(Date dateReservation) { this.dateReservation = dateReservation; }

    public String getMotif() { return motif; }
    public void setMotif(String motif) { this.motif = motif; }

    public String getNomPersonne() { return nomPersonne; }
    public void setNomPersonne(String nomPersonne) { this.nomPersonne = nomPersonne; }
}
