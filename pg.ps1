$pg   = "D:\don't touch\PostgreSQL\18"
$data = "$pg\data"
$log  = "$data\demarrage.log"

& "$pg\bin\pg_ctl.exe" -D $data -l $log stop
Start-Sleep -Seconds 2
& "$pg\bin\pg_ctl.exe" -D $data -l $log start