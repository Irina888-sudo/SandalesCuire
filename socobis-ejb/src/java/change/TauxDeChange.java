package change;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import bean.CGenUtil;
import bean.ClassMAPTable;
import utilitaire.UtilDB;
import utilitaire.Utilitaire;

public class TauxDeChange extends ClassMAPTable {
    String id;
    String idDevise;
    double taux;
    java.sql.Date daty;

    public TauxDeChange(){
        super.setNomTable("tauxdechange");
    }

    @Override
    public void construirePK(Connection c) throws Exception {
        this.preparePk("TX", "GETSEQTAUXDECHANGE");
        this.setId(makePK(c));
    }

    public String getId() {
        return id;
    }
    public void setId(String id) {
        this.id = id;
    }
    public String getIdDevise() {
        return idDevise;
    }
    public void setIdDevise(String idDevise) {
        this.idDevise = idDevise;
    }
    public double getTaux() {
        
        return taux;
    }
    public void setTaux(double taux) throws Exception {
        if(this.getMode().compareTo("modif")==0)
        {
            if(taux<=0)
                throw new Exception("taux non valide");
        }
        this.taux = taux;
    }
    public java.sql.Date getDaty() {
        return daty;
    }
    public void setDaty(java.sql.Date daty) throws Exception {
        if(this.getMode().compareTo("modif")==0)
        {
            if(daty==null)
                throw new Exception("Date obligatoire");
        }
        this.daty = daty;
    }
    @Override
    public String getAttributIDName() {
        // TODO Auto-generated method stub
        return "id";
    }
    @Override
    public String getTuppleID() {
        // TODO Auto-generated method stub
        return this.id;
    }

    @Override
    public void controler(Connection c) throws Exception {
        // Raha efa misy meme date aminy de meme devise de mthrows Exception
        TauxDeChange tc = new TauxDeChange();
        tc.setIdDevise(this.getIdDevise());
        TauxDeChange[] tableTaux = (TauxDeChange[])CGenUtil.rechercher(tc, null, null, c, " and daty ='" + utilitaire.Utilitaire.formatterDaty(this.getDaty()) + "'");
        if( tableTaux.length > 0 ){
            throw new Exception("Taux de change déja existant pour cette date et devise");
        }
    }

    public static double getLastTaux(Connection c, String daty, String iddevise) throws Exception {
        return getTauxAtDate(c, daty, iddevise);
    }

    public static double getTauxAtDate(String daty, String iddevise) throws Exception {
        return getTauxAtDate(null, daty, iddevise);
    }

    public static double getTauxAtDate(Connection c, String daty, String iddevise) throws Exception {
        if (iddevise == null || iddevise.trim().isEmpty()) {
            throw new Exception("Devise obligatoire");
        }

        if (daty == null || daty.trim().isEmpty()) {
            daty = Utilitaire.dateDuJour();
        }

        String dateSql = daty.trim();
        if (dateSql.matches("\\d{2}/\\d{2}/\\d{4}")) {
            dateSql = dateSql.substring(6) + "-" + dateSql.substring(3, 5) + "-" + dateSql.substring(0, 2);
        } else if (dateSql.length() > 10) {
            dateSql = dateSql.substring(0, 10);
        }

        Connection connexion = c;
        boolean connexionInterne = false;
        if (connexion == null) {
            connexion = new UtilDB().GetConn();
            connexionInterne = true;
        }

        String req = "SELECT TAUX "
                + "FROM TAUXDECHANGE "
                + "WHERE IDDEVISE = ? AND DATY <= ? "
                + "ORDER BY DATY DESC "
                + "LIMIT 1";

        try (PreparedStatement statement = connexion.prepareStatement(req)) {
            statement.setString(1, iddevise);
            statement.setDate(2, Date.valueOf(dateSql));

            try (ResultSet resultat = statement.executeQuery()) {
                if (resultat.next()) {
                    return resultat.getDouble("TAUX");
                }
            }
            return 1;
        } finally {
            if (connexionInterne && connexion != null) {
                connexion.close();
            }
        }
    }

    public static double getTauxRecent(java.sql.Connection c, String devise) throws Exception {
    String sql = "SELECT taux FROM TAUXDECHANGE "
               + "WHERE iddevise = ? AND daty <= ? "
               + "ORDER BY daty DESC LIMIT 1";
    try (java.sql.PreparedStatement ps = c.prepareStatement(sql)) {
        ps.setString(1, devise);
        ps.setDate(2, java.sql.Date.valueOf(java.time.LocalDate.now()));
        try (java.sql.ResultSet r = ps.executeQuery()) {
            if (r.next()) return r.getDouble("taux");
        }
    }
    throw new Exception("Aucun taux pour " + devise);
}


}
