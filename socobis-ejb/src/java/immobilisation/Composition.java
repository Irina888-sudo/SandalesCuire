package immobilisation;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.HashMap;

public class Composition {
    private List<Immobilisation> immobilisations = new ArrayList<>();

    public void ajouter(Immobilisation i){

    }

    public Map<Integer, Double> planGlobal(){
        Map<Integer, Double> plan = new HashMap<>();

        for (Immobilisation im : immobilisations) {
            Amortissement[] lignes = im.calculAmortissement();

            for(Amortissement a : lignes ){

            }
        }
        return plan;
    }


}
