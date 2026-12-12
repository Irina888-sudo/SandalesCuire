param([switch]$Deploy)

$lib = "D:\Documents\GitHub\SandalesCuire\build-file\lib"
$ejb = "D:\Documents\GitHub\SandalesCuire\build-file\socobis_war\WEB-INF\lib\socobis-ejb.jar"
$f   = "D:\Documents\GitHub\SandalesCuire\build-file\lib\apj-core.jar.src\affichage\PageRecherche.java"

$env:JAVA_HOME = "D:\don't touch\jdk1.8.0_441"
$env:ANT_HOME  = "D:\don't touch\apache-ant-1.10.14-bin\apache-ant-1.10.14"
$env:Path = "$env:JAVA_HOME\bin;$env:ANT_HOME\bin;$env:Path"

New-Item "$PSScriptRoot\out" -ItemType Directory -Force | Out-Null

javac -encoding UTF-8 -source 8 -target 8 -cp "$lib\*;$ejb" -d "$PSScriptRoot\out" $f
if ($LASTEXITCODE -ne 0) { Write-Host "ERREUR javac" -ForegroundColor Red; exit 1 }

jar uf "$lib\apj-core.jar" -C "$PSScriptRoot\out" affichage/PageRecherche.class
if ($LASTEXITCODE -ne 0) { Write-Host "ERREUR jar" -ForegroundColor Red; exit 1 }

Write-Host "Compile OK" -ForegroundColor Green

if ($Deploy) {
    ant -f D:\Documents\GitHub\SandalesCuire\build.xml deploy
}

 & "D:\don't touch\PostgreSQL\18\bin\pg_ctl.exe" -D "D:\don't touch\PostgreSQL\18\data" -l "D:\don't touch\PostgreSQL\18\data\demarrage.log" stop
 & "D:\don't touch\PostgreSQL\18\bin\pg_ctl.exe" -D "D:\don't touch\PostgreSQL\18\data" -l "D:\don't touch\PostgreSQL\18\data\demarrage.log" start
