param(
    [string]$Instruction = "Lève la main.",
    [string]$Capability = "translation"
)

$ErrorActionPreference = "Stop"
$baseUrl = "https://orchestration.peaq.xyz/api/v1"

Write-Host "`nBANDIT AGENT v0.1" -ForegroundColor Red
Write-Host "Instruction: $Instruction"
Write-Host "Capability: $Capability"
Write-Host "`nConnecting to peaqOS Machine Market..." -ForegroundColor Cyan

# 1. Discover services
$catalog = Invoke-RestMethod `
    -Uri "$baseUrl/market/services?limit=500" `
    -Method GET

$matches = @($catalog.items | Where-Object {
    $_.name -match "Translation|Translate" -and
    $_.executionMode -eq "native"
})

if ($Capability -ne "translation") {
    throw "This prototype currently supports translation only."
}

if ($matches.Count -eq 0) {
    throw "No suitable translation services found."
}

# 2. Prefer the Solana-compatible translation endpoint
$selected = $matches | Where-Object {
    $_.payment.chain -eq "solana" -and
    $_.id -match "post-v3-projects-projectsid-locations-locationsid"
} | Select-Object -First 1

if (-not $selected) {
    throw "Preferred Solana translation service not found."
}

# 3. Fetch full service metadata
$encodedId = [uri]::EscapeDataString($selected.id)
$detail = Invoke-RestMethod `
    -Uri "$baseUrl/market/services/$encodedId" `
    -Method GET

$s = $detail.item

# 4. Build a structured execution plan
$plan = [ordered]@{
    agent = "BANDIT"
    version = "0.1"
    timestamp = (Get-Date).ToUniversalTime().ToString("o")
    instruction = $Instruction
    requestedCapability = $Capability
    discovery = @{
        source = "peaqOS Machine Market public catalog"
        status = "successful"
        matchingServices = $matches.Count
    }
    selectedService = @{
        id = $s.id
        name = $s.name
        provider = $s.providerKey
        executionMode = $s.executionMode
        integrationStatus = $s.integrationStatus
        paymentRail = $s.payment.defaultRail
        blockchain = $s.payment.chain
        tokens = $s.payment.token
        endpoint = $s.payment.externalUrl
    }
    execution = @{
        status = "not_executed"
        payment = "not_initiated"
        nextStep = "Configure provider and await Scale ordering access"
    }
}

# 5. Save evidence
$output = "$HOME\bandit-agent-discovery.json"
$plan | ConvertTo-Json -Depth 10 |
    Set-Content -Path $output -Encoding UTF8

Write-Host "`nSERVICE DISCOVERED" -ForegroundColor Green
Write-Host "Name: $($s.name)"
Write-Host "Provider: $($s.providerKey)"
Write-Host "Blockchain: $($s.payment.chain)"
Write-Host "Payment: $($s.payment.defaultRail)"
Write-Host "Status: $($s.integrationStatus)"

Write-Host "`nExecution plan:" -ForegroundColor Cyan
$plan | ConvertTo-Json -Depth 10

Write-Host "`nSaved to: $output" -ForegroundColor Green