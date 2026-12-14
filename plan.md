[x] 1 Import
[x] 2 Taux, avant la boucle
[x] 3 Récupérer rs puis le tableau
[x] 4 Boucle (sans la dernière case)
[x] 5 Recopier la dernière case
[ ] 6 Fabriquer le String[]      ◄ en cours
[ ] 7 Envoyer les 2 tableaux
[ ] 8 Fermer c, tester




1- J'importe bean.ResultatEtSomme dans VenteListe pour pouvoir utiliser cette fonction

 public double[] getSommeEtNombre() {
/* 48 */     return this.sommeEtNombre;
/*    */   }

2- Je fais dans  VenteListe.jsp

double tauxDeChange = TauxDeChange.getLastTaux(c,dateAujourdhui,"EUR"); 

double[] somme = pr.getRs().getSommeEtNombre();
double[] sm = new double[somme.length];
sm[0]=somme[somme.length-1];
for (int i=0 ; i<somme.length-1; i++  ){
   
    sm[i+1] = somme[i] / tauxDeChange;
    
}

String[] nouventete = {"Nombres","Somme des montants TTC","Somme des montants payés", "Somme des montants restants", "Somme TTC (Ar)","Somme payé (Ar)","Somme restant (Ar)"};

pr.setDataDirecte(nouventete, sm);  



   






