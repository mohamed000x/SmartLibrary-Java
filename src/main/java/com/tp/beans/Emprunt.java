package com.tp.beans;
import java.io.Serializable;
import java.util.Date;

public class Emprunt implements Serializable {
    private int id;
    private int idMembre;
    private int idLivre;
    private Date dateEmprunt;
    private Date dateRetour;
    private String statut; // "BORROWED" ou "RETURNED"

    public Emprunt() {}

    // Getters et Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getIdMembre() { return idMembre; }
    public void setIdMembre(int idMembre) { this.idMembre = idMembre; }
    public int getIdLivre() { return idLivre; }
    public void setIdLivre(int idLivre) { this.idLivre = idLivre; }
    public Date getDateEmprunt() { return dateEmprunt; }
    public void setDateEmprunt(Date dateEmprunt) { this.dateEmprunt = dateEmprunt; }
    public Date getDateRetour() { return dateRetour; }
    public void setDateRetour(Date dateRetour) { this.dateRetour = dateRetour; }
    public String getStatut() { return statut; }
    public void setStatut(String statut) { this.statut = statut; }
}