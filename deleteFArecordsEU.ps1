# Prompt for API Key
$api_key = Read-Host "Enter your IT Glue API Key"

# Prompt for multiple Flexible Asset Type IDs (comma-separated)
$fa_type_ids_input = Read-Host "Enter the Flexible Asset TYPE IDs (comma-separated)"
$fa_type_ids = $fa_type_ids_input -split ',' | ForEach-Object { $_.Trim() }

# Base URL
$baseUrl = "https://api.eu.itglue.com/flexible_assets"

# Headers
$headers = @{
    "x-api-key"    = $api_key
    "Content-Type" = "application/vnd.api+json"
}

foreach ($fa_type_id in $fa_type_ids) {
    Write-Host "`n---------------------------------------------"
    Write-Host "Retrieving Flexible Assets for Type ID: ${fa_type_id}"
    Write-Host "---------------------------------------------"

    # Build first page URL (1000 per page max allowed by IT Glue)
    $nextUrl = "$baseUrl/?filter[flexible-asset-type-id]=${fa_type_id}&page[size]=1000"
    $allAssets = @()

    # Pagination loop
    while ($nextUrl) {
        try {
            $response = Invoke-RestMethod -Uri $nextUrl -Headers $headers -Method GET
        } catch {
            Write-Host "Failed to retrieve assets for type ID ${fa_type_id}. $($_.Exception.Message)"
            break
        }

        # Collect this page's assets
        if ($response.data) {
            $allAssets += $response.data
        }

        # Check if IT Glue returned a "next" link
        if ($response.links.next) {
            $nextUrl = $response.links.next
            Write-Host "Fetching next page..."
        } else {
            $nextUrl = $null
        }
    }

    # No records found?
    if (-not $allAssets -or $allAssets.Count -eq 0) {
        Write-Host "No flexible asset records found for type ID: ${fa_type_id}"
        continue
    }

    Write-Host "`nTotal records found for Type ID ${fa_type_id}: $($allAssets.Count)"
    Write-Host "Beginning deletion..."
    Write-Host "------------------------------------------------------"

    # Delete each asset
    foreach ($asset in $allAssets) {
        $id   = $asset.id
        $name = $asset.attributes.name
        $deleteUrl = "$baseUrl/$id"

        try {
            Invoke-RestMethod -Uri $deleteUrl -Method DELETE -Headers $headers
            Write-Host "[DELETED] Type ID: ${fa_type_id} | ID: $id | Name: $name"
        } catch {
            Write-Host "[SKIPPED] Could NOT delete Type ID: ${fa_type_id} | ID: $id | Name: $name"
            Write-Host "          Reason: $($_.Exception.Message)"
        }
    }

    Write-Host "`nCompleted deletion for Type ID: ${fa_type_id}"
}

Write-Host "`nAll operations complete."
