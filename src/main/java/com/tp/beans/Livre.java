package com.tp.beans;
import java.io.Serializable;

public class Livre implements Serializable {
    private int id;
    private String titre;
    private String auteur;
    private String statut; // "DISPONIBLE" ou "EMPRUNTE"

    public Livre() {}

    // Getters et Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getTitre() { return titre; }
    public void setTitre(String titre) { this.titre = titre; }
    public String getAuteur() { return auteur; }
    public void setAuteur(String auteur) { this.auteur = auteur; }
    public String getStatut() { return statut; }
    public void setStatut(String statut) { this.statut = statut; }
}