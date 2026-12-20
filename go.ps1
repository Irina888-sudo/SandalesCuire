# Usage : lance WildFly, puis  .\go.ps1
# Option : .\go.ps1 -SansDb   (ne touche pas à Postgres)
param([switch]$SansDb)

$projet = "D:\Documents\GitHub\SandalesCuire"
$lib    = "$projet\build-file\lib"
$ejb    = "$projet\build-file\socobis_war\WEB-INF\lib\socobis-ejb.jar"
$f      = "$lib\apj-core.jar.src\affichage\PageRecherche.java"

$pg   = "D:\don't touch\PostgreSQL\18"
$data = "$pg\data"

$env:JAVA_HOME = "D:\don't touch\jdk1.8.0_441"
$env:ANT_HOME  = "D:\don't touch\apache-ant-1.10.14-bin\apache-ant-1.10.14"
$env:Path = "$env:JAVA_HOME\bin;$env:ANT_HOME\bin;$env:Path"

function Echec($msg) {
    Write-Host "ERREUR $msg" -ForegroundColor Red
    exit 1
}

# Étape 1/3 : compilation + jar
New-Item "$PSScriptRoot\out" -ItemType Directory -Force | Out-Null

javac -encoding UTF-8 -source 8 -target 8 -cp "$lib\*;$ejb" -d "$PSScriptRoot\out" $f
if ($LASTEXITCODE -ne 0) { Echec "javac" }

jar uf "$lib\apj-core.jar" -C "$PSScriptRoot\out" affichage/PageRecherche.class
if ($LASTEXITCODE -ne 0) { Echec "jar" }
Write-Host "1/3 Compile OK" -ForegroundColor Green

# Étape 2/3 : déploiement
ant -f "$projet\build.xml" deploy
if ($LASTEXITCODE -ne 0) { Echec "ant deploy" }
Write-Host "2/3 Deploy OK" -ForegroundColor Green

# Étape 3/3 : Postgres, stop puis start (comme à la main)
if (-not $SansDb) {
    & "$pg\bin\pg_ctl.exe" stop -D $data -m fast -w
    Start-Sleep -Seconds 2
    & "$pg\bin\pg_ctl.exe" start -D $data -w -l "$data\demarrage.log"
    if ($LASTEXITCODE -ne 0) { Echec "postgres (start)" }
    Write-Host "3/3 Postgres OK" -ForegroundColor Green
}