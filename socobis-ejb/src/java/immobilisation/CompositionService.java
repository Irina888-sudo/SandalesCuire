package immobilisation;

import java.sql.*;
import bean.CGenUtil;
import utilitaire.UtilDB;

public class CompositionService {

    public static String composer(String designation, Date date, String[] ids, String idUser) throws Exception {
        if (ids == null || ids.length < 2) {
            throw new Exception("Deux composants au moins");
        }
        Connection c = null;
        try {
            c = new UtilDB().GetConn();
            c.setAutoCommit(false);

            double valeur = 0, residuelle = 0;
            int duree = 0;
            for (int i = 0; i < ids.length; i++) {
                Object[] r = CGenUtil.rechercher(new Immobilisation(), null, null, c,
                        " and idImmobilisation = '" + ids[i].replace("'", "''") + "'");
                Immobilisation im = (Immobilisation) r[0];
                if (!im.getDateAcquisition().toString().equals(date.toString())) {
                    throw new Exception("Les biens doivent avoir la même date");
                }
                valeur += im.getValeurAcquisition();
                residuelle += im.getValeurResiduelle();
                duree = Math.max(duree, im.getDureeAmortissement());
            }

            Immobilisation compose = new Immobilisation(designation, date, valeur, residuelle, duree, "Lineaire");
            compose.createObject(idUser, c);

            PreparedStatement st = c.prepareStatement(
                    "insert into composition_detail (idcompose, idcomposant) values (?, ?)");
            for (int i = 0; i < ids.length; i++) {
                st.setString(1, compose.getIdImmobilisation());
                st.setString(2, ids[i]);
                st.executeUpdate();
            }
            st.close();

            c.commit();
            return compose.getIdImmobilisation();
        } catch (Exception e) {
            if (c != null) c.rollback();
            throw e;
        } finally {
            if (c != null) c.close();
        }
    }
}
