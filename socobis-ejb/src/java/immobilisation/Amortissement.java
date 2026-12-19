package immobilisation;

public class Amortissement {
    private int annee;
    private double montant;
    private double cumule;
    private double vnc;

    public Amortissement() {}

    public Amortissement(int annee, double montant, double cumule, double vnc) {
        this.annee = annee;
        this.montant = montant;
        this.cumule = cumule;
        this.vnc = vnc;
    }

    public int getAnnee() { return annee; }
    public void setAnnee(int annee) { this.annee = annee; }
    public double getMontant() { return montant; }
    public void setMontant(double montant) { this.montant = montant; }
    public double getCumule() { return cumule; }
    public void setCumule(double cumule) { this.cumule = cumule; }
    public double getVnc() { return vnc; }
    public void setVnc(double vnc) { this.vnc = vnc; }
}