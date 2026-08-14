function Get-SystemHealthReport {
    [CmdletBinding()]
    param (
        [ValidateRange(1, 99)]
        [int]$MinFreePercent = 15
    )

    Write-Verbose "Traitement de la requête"

    try {
        $OSInfo = Get-CimInstance -ClassName Win32_OperatingSystem -ErrorAction Stop
        $LogicalDisks = Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DriveType = 3" -ErrorAction Stop
    }
    Catch {
        Write-Warning "La requête n'a pas pu aboutir : $_"
        return
    }

    Write-Verbose "Nombre de disques trouvés : $($LogicalDisks.Count)"

    foreach ($LogicalDisk in $LogicalDisks) {
        $tailleTotaleGO = [math]::Round($LogicalDisk.Size / 1GB, 2)
        $espaceLibreGo = [math]::Round($LogicalDisk.FreeSpace / 1GB, 2)
        $pctLibre = [math]::Round(($LogicalDisk.FreeSpace / $LogicalDisk.Size) * 100, 2)

        if  ($pctLibre -lt $MinFreePercent) {
            $statut = "Critique"
        } else {
            $statut = "Normal"
        }

        [PSCustomObject]@{
            Systeme = $OSInfo.Caption
            Disque = $LogicalDisk.DeviceID
            TailleTotaleGo = $tailleTotaleGO
            EspaceLibreGo = $espaceLibreGo
            PourcentageLibre = $pctLibre
            Statut = $statut
        }
    }

    Write-Verbose "Fin de l'analyse"
}