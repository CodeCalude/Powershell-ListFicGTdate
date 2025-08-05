# Définir le chemin du dossier à examiner
$chemin = "C:\DATA-MAS"

# Définir la date et l'heure de référence (modifie à ta convenance)
$dateReference = Get-Date "2025-07-23 20:00"

# Récupérer tous les fichiers du dossier et de ses sous-dossiers
$fichiers = Get-ChildItem -Path $chemin -Recurse -File

# Filtrer les fichiers plus vieux que la date donnée
$fichiersVieux = $fichiers | Where-Object { $_.LastWriteTime -lt $dateReference }

# Afficher la liste
$fichiersVieux | Select-Object FullName, LastWriteTime

