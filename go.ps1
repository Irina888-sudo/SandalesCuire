param(
    [switch]$Deploy,    # compile puis lance ant deploy et attend WildFly
    [switch]$Db,        # demarre Postgres si besoin, libere les connexions oubliees
    [switch]$Restart    # redemarre Postgres (seulement si tout est bloque)
)

# ---------- Chemins ----------
$racine  = "D:\Documents\GitHub\SandalesCuire"
$lib     = "$racine\build-file\lib"
$ejb     = "$racine\build-file\socobis_war\WEB-INF\lib\socobis-ejb.jar"
$src     = "$lib\apj-core.jar.src\affichage\PageRecherche.java"
$out     = "$PSScriptRoot\out"

$pg      = "D:\don't touch\PostgreSQL\18"
$data    = "$pg\data"
$psql    = "$pg\bin\psql.exe"
$pgctl   = "$pg\bin\pg_ctl.exe"
$dbName  = "aigledor"
$dbUser  = "postgres"
# Mot de passe : pris dans la variable d'environnement PGPASSWORD si elle existe.
# Ne pousse pas ce fichier sur GitHub avec un vrai mot de passe dedans.
if (-not $env:PGPASSWORD) { $env:PGPASSWORD = "postgres" }

$wildfly = "D:\don't touch\wildfly-10.1.0.Final"
$dep     = "$wildfly\standalone\deployments"

$env:JAVA_HOME = "D:\don't touch\jdk1.8.0_441"
$env:ANT_HOME  = "D:\don't touch\apache-ant-1.10.14-bin\apache-ant-1.10.14"
$env:Path      = "$env:JAVA_HOME\bin;$env:ANT_HOME\bin;$env:Path"

# ---------- Outils ----------
function Echec($msg) {
    Write-Host "ERREUR $msg" -ForegroundColor Red
    exit 1
}

function WildflyEcoute {
    $t = New-Object System.Net.Sockets.TcpClient
    try { $t.Connect("localhost", 8080); return $true }
    catch { return $false }
    finally { $t.Close() }
}

# ---------- 1. Compiler ----------
New-Item $out -ItemType Directory -Force | Out-Null
javac -encoding UTF-8 -source 8 -target 8 -cp "$lib\*;$ejb" -d $out $src
if ($LASTEXITCODE -ne 0) { Echec "javac" }

# ---------- 2. Mettre a jour le jar ----------
jar uf "$lib\apj-core.jar" -C $out .
if ($LASTEXITCODE -ne 0) { Echec "jar" }
Write-Host "Compile OK" -ForegroundColor Green

# ---------- 3. Base de donnees ----------
if ($Db -or $Restart) {
    # Postgres eteint ? On le demarre.
    & $pgctl status -D $data | Out-Null
    if ($LASTEXITCODE -ne 0) {
        & $pgctl start -D $data -w -l "$data\demarrage.log"
        if ($LASTEXITCODE -ne 0) { Echec "demarrage postgres" }
        Write-Host "Postgres demarre" -ForegroundColor Green
    }

    # Si ce chiffre monte a chaque test : une connexion n'est pas fermee dans le code.
    $n = & $psql -U $dbUser -d postgres -t -A -c "select count(*) from pg_stat_activity where datname='$dbName';"
    if ($LASTEXITCODE -ne 0) { Echec "psql (mot de passe ?)" }
    Write-Host "Connexions ouvertes sur $dbName : $n"

    if ($Restart) {
        & $pgctl restart -D $data -m fast -w -l "$data\demarrage.log"
        if ($LASTEXITCODE -ne 0) { Echec "redemarrage postgres" }
        Write-Host "Postgres redemarre" -ForegroundColor Green
    }
    else {
        & $psql -U $dbUser -d postgres -q -c "select pg_terminate_backend(pid) from pg_stat_activity where datname='$dbName' and pid <> pg_backend_pid();" | Out-Null
        Write-Host "Connexions liberees" -ForegroundColor Green
    }
}

# ---------- 4. Deployer (une seule fois) ----------
if ($Deploy) {
    $enMarche = WildflyEcoute
    if (-not $enMarche) {
        Write-Host "ATTENTION : WildFly ne tourne pas (port 8080). Le war sera charge a son demarrage." -ForegroundColor Yellow
    }

    $debut = Get-Date
    ant -f "$racine\build.xml" deploy
    if ($LASTEXITCODE -ne 0) { Echec "ant deploy" }

    if ($enMarche) {
        Write-Host "Attente du deploiement..."
        $fini = $false
        for ($i = 0; $i -lt 40; $i++) {
            Start-Sleep -Seconds 3
            $echoue = "$dep\socobis.war.failed"
            $reussi = "$dep\socobis.war.deployed"
            if ((Test-Path $echoue) -and ((Get-Item $echoue).LastWriteTime -gt $debut)) {
                Echec "deploiement echoue. Lis le fichier : $echoue"
            }
            if ((Test-Path $reussi) -and ((Get-Item $reussi).LastWriteTime -gt $debut)) {
                $fini = $true
                break
            }
        }
        if ($fini) { Write-Host "App deployee : http://localhost:8080/socobis/" -ForegroundColor Green }
        else       { Write-Host "Pas de reponse apres 2 min. Lis $wildfly\standalone\log\server.log" -ForegroundColor Yellow }
    }
}