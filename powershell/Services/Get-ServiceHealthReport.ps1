function Get-ServiceHealthReport {
    [CmdletBinding()]
    param (
        [string[]]$importantServices = @('wuauserv', 'Spooler', 'EventLog', 'WinDefend'),
        [switch]$AutoRestart
    )

    Write-Verbose "Recherche des services en démarrage automatique qui sont arrêtés..."

    try {
        $services = Get-CimInstance -ClassName Win32_Service -Filter "StartMode = 'Auto' AND State != 'Running'" -ErrorAction Stop
    }
    catch {
        Write-Warning "Impossible d'interroger les services Windows : $_"
        return
    }

    if (-not $services) {
        Write-Verbose "Aucune anomalie détectée : tous les services automatiques fonctionnent normalement."
        return
    }

    foreach ($service in $services) {
        if ($service.Name -in $importantServices) {
            $statutAlerte = "Critique : service important HS"
        } else {
            $statutAlerte = "Alerte : service arrêté"
        }

        $actionStatut = "Aucune action demandée"

        if ($AutoRestart) {
            Write-Verbose "Tentative de redémarrage du service : $($service.Name)..."
            try {
                Start-Service -Name $service.Name -ErrorAction Stop
                $actionStatut = "Redémarré avec succès"
                Write-Verbose "Service $($service.Name) redémarré avec succès."
            }
            catch {
                $actionStatut = "Échec du redémarrage ($($_.Exception.Message))"
                Write-Warning "Impossible de redémarrer le service $($service.Name) :$_"
            }
        }

    [PSCustomObject]@{
        NomTechnique = $service.Name
        NomAffichage = $service.DisplayName
        Etat = $service.State
        ModeDemarrage = $service.StartMode
        CompteExecution = $service.StartName
        StatutAlerte = $statutAlerte
        Action = $actionStatut
    }

    }

    Write-Verbose "Fin de l'analyse des services"

}