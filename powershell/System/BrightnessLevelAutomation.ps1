# 1. Récupération des informations matérielles (CIM)
$powerState = Get-CimInstance -Namespace root\wmi -ClassName BatteryStatus -ErrorAction SilentlyContinue
$battInfo   = Get-CimInstance -ClassName Win32_Battery -ErrorAction SilentlyContinue

# 2. Détermination de la luminosité cible
if (-not $battInfo)
{
    # Cas PC fixe / Station de travail sans batterie
    $brightness = 100
    Write-Host "Aucune batterie détectée (PC fixe/secteur). Luminosité : 100%" -ForegroundColor Cyan
}
elseif ($powerState.PowerOnline)
{
    # PC portable branché sur secteur
    $brightness = 100
    Write-Host "PC branché sur secteur. Luminosité réglée à 100%" -ForegroundColor Green
}
else
{
    # PC portable sur batterie
    $charge = $battInfo.EstimatedChargeRemaining

    if ($charge -gt 30)
    {
        $brightness = 70
        Write-Host "PC sur batterie ($charge%). Luminosité réglée à 70%" -ForegroundColor Yellow
    }
    else
    {
        $brightness = 50
        Write-Host "PC sur batterie faible ($charge%). Luminosité réglée à 50%" -ForegroundColor Red
    }
}

# 3. Application de la luminosité via CIM
try {
    $monitors = Get-CimInstance -Namespace root\wmi -ClassName WmiMonitorBrightnessMethods -ErrorAction Stop
    foreach ($monitor in $monitors)
    {
        Invoke-CimMethod -InputObject $monitor -MethodName WmiSetBrightness -Arguments @{ Timeout = 1; Brightness = $brightness } -ErrorAction Stop | Out-Null
    }
    Write-Host "Luminosité appliquée avec succès." -ForegroundColor Gray
}
catch {
    Write-Warning "Impossible de modifier la luminosité (écran externe ou pilote non compatible) : $_"
}