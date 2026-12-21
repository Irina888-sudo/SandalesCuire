package immobilisation;

import java.sql.Connection;
import java.sql.Date;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import bean.ClassEtat;


public class Immobilisation extends ClassEtat{
    private String idImmobilisation;
    private String designation;
    private Date dateAcquisition;
    private double valeurAcquisition;
    private double valeurResiduelle;
    private int dureeAmortissement;
    private String modeAmortissement ;


    public Immobilisation(){
        this.setNomTable("immobilisation");
    }

    public Immobilisation (String designation, Date dateAcquisition,double valeurAcquisition,double valeurResiduelle,int dureeAmortissement,String modeAmortissement){
        this();
        this.designation = designation;
        this.dateAcquisition = dateAcquisition;
        this.valeurAcquisition = valeurAcquisition;
        this.valeurResiduelle = valeurResiduelle;
        this.dureeAmortissement = dureeAmortissement;
        this.modeAmortissement = modeAmortissement;
    }

    public String getIdImmobilisation() {
        return idImmobilisation;
    }

    public void setIdImmobilisation(String idImmobilisation) {
        this.idImmobilisation = idImmobilisation;
    }

    public String getDesignation() {
        return designation;
    }

    public void setDesignation(String designation) {
        this.designation = designation;
    }

    public Date getDateAcquisition() {
        return dateAcquisition;
    }

    public void setDateAcquisition(Date dateAcquisition) {
        this.dateAcquisition = dateAcquisition;
    }

    public double getValeurAcquisition() {
        return valeurAcquisition;
    }

    public void setValeurAcquisition(double valeurAcquisition) {
        this.valeurAcquisition = valeurAcquisition;
    }

    public double getValeurResiduelle() {
        return valeurResiduelle;
    }

    public void setValeurResiduelle(double valeurResiduelle) {
        this.valeurResiduelle = valeurResiduelle;
    }

    public int getDureeAmortissement() {
        return dureeAmortissement;
    }

    public void setDureeAmortissement(int dureeAmortissement) {
        this.dureeAmortissement = dureeAmortissement;
    }

    public String getModeAmortissement() {
        return modeAmortissement;
    }

    public void setModeAmortissement(String modeAmortissement) {
        this.modeAmortissement = modeAmortissement;
    }

    @Override
    public String getTuppleID() {
        return this.getIdImmobilisation();
    }

    @Override
    public String getAttributIDName() {
        return "idImmobilisation";
    }

    public void construirePK(Connection c) throws Exception {
        this.preparePk("IMMO", "getseqimmobilisation");
        super.construirePK(c);
    }

  
    public double getNombrejourAnnee(int annee) {
        if (annee % 400 == 0 || (annee % 4 == 0 && annee % 100 != 0)) {
            return 366;
        }
    return 365;
    }

public double getNombrejourMois(int annee, int mois) {
    if (mois == 2) {
        return getNombrejourAnnee(annee) == 366 ? 29 : 28;
    }
    if (mois == 4 || mois == 6 || mois == 9 || mois == 11) {
        return 30;
    }
    return 31;
}
    


    public Amortissement[] calculAmortissement() {
        
        Amortissement[] amortissements = new Amortissement[dureeAmortissement + 1];
        double montant = (this.valeurAcquisition - this.valeurResiduelle)/this.dureeAmortissement;
        int anneeDebut = this.dateAcquisition.toLocalDate().getYear();
        double cumule = 0;

        LocalDate debut = dateAcquisition.toLocalDate();
        double joursRestants = getNombrejourMois(anneeDebut, debut.getMonthValue())
        - debut.getDayOfMonth() + 1;


        for (int mois = debut.getMonthValue() + 1; mois <= 12; mois++) {
            joursRestants += getNombrejourMois(anneeDebut, mois);
        }
        LocalDate finAnnee = LocalDate.of( anneeDebut, 12, 30);

       
        double prorata = joursRestants / getNombrejourAnnee(anneeDebut);
       

        for (int i = 0; i < amortissements.length; i++) {
            double montantfinale;
            
            if (i== 0) {
                montantfinale = montant * prorata;
            } else if (i== dureeAmortissement) {
                montantfinale = montant - (montant * prorata);
            } else {
                montantfinale = montant;
            }
            
            cumule = cumule + montantfinale;
            double vnc = this.valeurAcquisition -  cumule;
            int annee = anneeDebut + i ;

            amortissements[i] = new Amortissement(annee, montantfinale, cumule, vnc);
        }
        
    return amortissements; 
}


    
}