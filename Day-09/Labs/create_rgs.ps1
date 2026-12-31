# Read the Excel file

$rows = Import-Excel -Path "C:\Users\Saurabh\OneDrive\MultiCloud-DevOps\Day-09\Labs\rgs.xlsx"

# Loop through each row and create the resource group
foreach ($row in $rows) {
    $rgName = $row.Name.Trim()
    $location = $row.Location.Trim()

    # Build the tags array
    $tags = @()
    if($row.Env){$tags +="env=$($row.Env.Trim())"}
    if($row.Owner){$tags +="owner=$($row.Owner.Trim())"}
    if($row.Project){$tags +="project=$($row.Project.Trim())"}

    Write-Host "Creating Resource Group: $rgName in Location: $location with Tags: $($tags -join ', ')"

    if ($tags.Count -gt 0) {
        az group create --name $rgName --location $location --tags $tags --output none
    } else {
        az group create --name $rgName --location $location
    }

    Write-Host "Resource Group created successfully."
}
    