makeTableauRecap()	: Fabrique le tableau. Calcule Total et Page. Range dans le champ. Ne rend rien.

getTableauRecap()	: Rend le tableau déjà fait.

.getHtml(): Change le tableau en texte HTML pour l'écran.


SCHEMA : DE LA MODIF A L'ECRAN (getRecap / makeTableauRecap)
=============================================================

  apj-core.jar  (plat cuisine = .class)
        |
        |  1. DECOMPILER
        v
  PageRecherche.java  (recette ecrite, lisible)
        |
        |  2. MODIFIER
        |     makeTableauRecap() : ajouter ligne "Page"
        v
  PageRecherche.java  (recette changee)
        |
        |  3. COMPILER
        |     javac -encoding UTF-8 -source 8 -target 8
        |           -cp "$lib\*;$ejb" -d out $f
        |     (-cp = tiroirs que javac a le droit d'ouvrir)
        v
  out\affichage\PageRecherche.class  (recette traduite, neuve)
        |
        |  4. REMETTRE DANS LE JAR
        |     jar uf "$lib\apj-core.jar" -C out affichage/PageRecherche.class
        |     (uf = update file : change 1 classe, pas tout le jar)
        v
  apj-core.jar  (jar NEUF)
        |
        |  verifier : javap ... | Select-String getRecap
        |
        |  5. ANT : copieProperties
        |     ant -f build.xml copieProperties
        |     (robot assemble le WAR, copie le jar neuf dedans)
        v
  socobis.war  (site complet, avec jar neuf)
        |
        |  6. ANT : deploy
        |     ant -f build.xml deploy
        |     (copie dans WildFly + pose socobis.war.dodeploy)
        v
  WildFly\standalone\deployments\
        socobis.war
        socobis.war.dodeploy   <-- la sonnette "recharge-toi"
        |
        |  7. DEMARRER WILDFLY
        |     standalone.bat  (si eteint, la sonnette sonne dans le vide)
        v
  Navigateur : ouvrir une liste
        |
        v
  Recapitulation
     Total  ...   <-- vient de rs (TOUT)
     Page   ...   <-- vient de getListe() (ce qu'on voit)


RESUME EN 4 BLOCS
-----------------
  [RECOMPILER]        etapes 1-3   .class -> .java -> change -> .class
  [RECONSTRUIRE JAR]  etape 4      jar uf
  [REINTEGRER ANT]    etape 5-6    copieProperties puis deploy
  [CONSTRUIRE/LIVRER] etape 7      WildFly + regarder l'ecran


PIEGES A SURVEILLER
-------------------
  - javac "no source files"  -> $src vide
  - "cannot access UserEJB"  -> manque socobis-ejb.jar dans -cp
  - "directory not found: out" -> recreer le dossier out
  - WildFly eteint           -> .dodeploy attend, rien ne charge
  - Doute sur le jar         -> Get-FileHash pour comparer




--------------------------------------------------------------------------------------------------

  Modifier .java
   -> javac        (.class neuve)
   -> jar uf       (jar neuf)
   -> ant copieProperties  (war neuf)
   -> ant deploy   (livre + .dodeploy)
   -> WildFly recharge
   -> regarder écran



---------------------------------------------------------------------------------











--------------------------------------------------------------------
creerObjetPage
creerObjetPage(liste, libEntete) : Liste déjà prête. On la pose avec setListe, puis appelle la version 2.
creerObjetPage(libEntete) : Liste simple. Pas de colSomme.
creerObjetPage(libEnteteDefaut, colSom) : Liste avec colonnes à sommer. C'est celle du guide (étape 1).
creerObjetPage(libEnteteDefaut, colSom, Connection c) : Comme 3, mais connexion donnée de dehors. preparerData(c).
creerObjetPagestatic (PageRecherche[] pr) : Plusieurs pages, une seule connexion. Boucle, appelle version 4 pour chaque.








taux de change 
devis date
