<#
    Verifie l'API deployee et affiche la preuve multi-replicas.
#>
$ErrorActionPreference = "Stop"
$port = 18080

Write-Host "Ouverture du port-forward..." -ForegroundColor Cyan
$pf = Start-Process kubectl -ArgumentList @("port-forward","-n","lab-k8s","svc/demo-k8s-service","$port`:8080") -PassThru -WindowStyle Hidden
Start-Sleep -Seconds 8

try {
    for ($i = 1; $i -le 6; $i++) {
        $r = Invoke-RestMethod "http://localhost:$port/api/hello" -TimeoutSec 10
        Write-Host ("  pod={0}  message={1}" -f $r.pod, $r.message)
    }
}
finally {
    Stop-Process -Id $pf.Id -Force -ErrorAction SilentlyContinue
}