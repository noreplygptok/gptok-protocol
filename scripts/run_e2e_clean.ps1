# Kill tutti i node, riavvia nodo pulito, lancia UN E2E
Get-Process node -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 3
Set-Location C:\JARVIS\sandbox
Remove-Item e2e_out.txt,e2e_err.txt,hardhat_node_out.txt,hardhat_node_err.txt -ErrorAction SilentlyContinue
Start-Process -FilePath cmd -ArgumentList '/c npx hardhat node > hardhat_node_out.txt 2> hardhat_node_err.txt' -WindowStyle Hidden
Start-Sleep -Seconds 12
$ok = Test-NetConnection -ComputerName 127.0.0.1 -Port 8545 -InformationLevel Quiet -WarningAction SilentlyContinue
Write-Host "nodo su 8545: $ok"
if ($ok) {
    Start-Process -FilePath cmd -ArgumentList '/c node e2e_3utenti.js > e2e_out.txt 2> e2e_err.txt' -WindowStyle Hidden
    Write-Host "e2e lanciato (processi node ora: $((Get-Process node -ErrorAction SilentlyContinue).Count))"
}