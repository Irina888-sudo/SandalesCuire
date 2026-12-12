 tree /F /A > xx.txt 

Postgresql

Arret postgres
& "D:\don't touch\PostgreSQL\18\bin\pg_ctl.exe" -D "D:\don't touch\PostgreSQL\18\data" stop

& "D:\don't touch\PostgreSQL\18\bin\psql.exe" -h localhost -p 5432 -U postgres -d aigledor

redenarre postgres
& "D:\don't touch\PostgreSQL\18\bin\pg_ctl.exe" -D "D:\don't touch\PostgreSQL\18\data" -l "D:\don't touch\PostgreSQL\18\data\demarrage.log" start

veifier 
& "D:\don't touch\PostgreSQL\18\bin\pg_ctl.exe" -D "D:\don't touch\PostgreSQL\18\data" status

-----------------------------
ant
$env:JAVA_HOME = "D:\don't touch\jdk1.8.0_441"
$env:ANT_HOME = "D:\don't touch\apache-ant-1.10.14-bin\apache-ant-1.10.14"
$env:Path = "$env:JAVA_HOME\bin;$env:ANT_HOME\bin;$env:Path"


java -version
javac -version
ant -version
ant -diagnostics | Select-String "java.home|java.version"

Remove-Item ".\build-file\ear\socobis-ejb.jar" -Force

ant clean
ant

-----------------------------------------------------


wildFly
$env:JAVA_HOME = "D:\don't touch\jdk1.8.0_441"
cd "D:\don't touch\wildfly-10.1.0.Final\bin"
.\standalone.bat




arreter wildfly
jboss-cli.bat --connect command=:shutdown
Stop-Process -Id (Get-NetTCPConnection -LocalPort 8080 -State Listen | Select-Object -First 1).OwningProcess



-----------------------------------------------------------------------------------
 # 0. variables (refaire si nouvelle fenêtre PowerShell)
$lib = "D:\Documents\GitHub\SandalesCuire\build-file\lib"
$ejb = "D:\Documents\GitHub\SandalesCuire\build-file\socobis_war\WEB-INF\lib\socobis-ejb.jar"
$f   = "D:\Documents\GitHub\SandalesCuire\build-file\lib\apj-core.jar.src\affichage\PageRecherche.java"

# se placer dans le projet (out sera créé ici)

# 1. dossier out 
mkdir out -Force

# 2. compiler (stop si "error")
javac -encoding UTF-8 -source 8 -target 8 -cp "$lib\*;$ejb" -d out $f

# 3. mettre dans le jar
jar uf "$lib\apj-core.jar" -C out affichage/PageRecherche.class

# 4. vérifier (doit sortir une ligne)
javap -classpath "$lib\apj-core.jar" affichage.PageRecherche | Select-String getRecap

# 5. Ant : NOUVEAU dossier
$env:JAVA_HOME = "D:\don't touch\jdk1.8.0_441"
$env:ANT_HOME = "D:\don't touch\apache-ant-1.10.14-bin\apache-ant-1.10.14"
$env:Path = "$env:JAVA_HOME\bin;$env:ANT_HOME\bin;$env:Path"

ant -f D:\Prog-aigledor\aigledornew\build.xml copieProperties
ant -f D:\Prog-aigledor\aigledornew\build.xml deploy

# 6. WildFly (seulement si éteint)
$env:JAVA_HOME = "D:\don't touch\jdk1.8.0_441"
cd "D:\don't touch\wildfly-10.1.0.Final\bin"
.\standalone.bat


Alea : j'applique l'euro le plus recent  sur la recapitulation somme si la date est inferieur a aujourdh'ui

Fichier touche : TauxDeCange

Fonction toucher :  public static double getLastTaux(Connection c, String daty, String iddevise) throws Exception {
        return getTauxAtDate(c, daty, iddevise);
    }

Affichage : VenteListe.jsp

---------------------------------------------------------------------------------

.\go.ps1 : compile + jar. Pas de deploy.
.\go.ps1 -Deploy : compile + jar + deploy.




