function Get-FolderReport {
    [CmdletBinding()]
    param (
        [ValidateNotNullOrEmpty()]
        [string]$Path = 'C:\Windows',

        [long]$SizeLimit = 1MB
    )

    Write-Verbose "Recherche des fichiers dans '$Path'..."

    try {
        $fichiers = Get-ChildItem -Path $Path -File -ErrorAction Stop
    }
    catch {
        Write-Warning "Impossible d'analyser le dossier '$Path' : $_"
        return
    }

    if (-not $fichiers) {
        Write-Verbose "Aucun fichier trouvé dans le dossier '$Path'."
        return
    }

    Write-Verbose "$($fichiers.Count) fichier(s) trouvé(s)."

    foreach ($fichier in $fichiers) {
        if ($fichier.Length -gt $SizeLimit) {
            $statut = "Volumineux"
        } else {
            $statut = "Léger"
        }

        [PSCustomObject]@{
            Nom          = $fichier.Name
            TailleMo     = [math]::Round($fichier.Length / 1MB, 2)
            TailleOctets = $fichier.Length
            Statut       = $statut
        }
    }

    Write-Verbose "Fin de l'analyse du dossier."
}