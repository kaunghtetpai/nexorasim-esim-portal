# Apply Power BI Portal Transformation - Execute Immediately
# Run as Administrator with admin@nexorasim.onmicrosoft.com

# Step 1: Update Entra ID App Registration
Write-Host "Updating Entra ID App Registration..." -ForegroundColor Green
az ad app update --id "21b44b42-f8ed-460e-805d-db1d47df339f" --required-resource-accesses '@entra-app-manifest-updated.json'
az ad app permission admin-consent --id "21b44b42-f8ed-460e-805d-db1d47df339f"

# Step 2: Apply Power BI Tenant Settings
Write-Host "Configuring Power BI Tenant Settings..." -ForegroundColor Green
# Manual: Go to https://admin.powerbi.com/ -> Tenant settings -> Apply powerbi-tenant-settings.json

# Step 3: Install Power BI PowerShell Module
Write-Host "Installing Power BI PowerShell..." -ForegroundColor Green
Install-Module -Name MicrosoftPowerBIMgmt -Force -AllowClobber

# Step 4: Connect to Power BI
Write-Host "Connecting to Power BI..." -ForegroundColor Green
Connect-PowerBIServiceAccount

# Step 5: Create eSIM Workspace
Write-Host "Creating eSIM Workspace..." -ForegroundColor Green
$workspace = New-PowerBIWorkspace -Name "eSIM Management Portal"
Write-Host "Workspace ID: $($workspace.Id)" -ForegroundColor Yellow

# Step 6: Enable Required Features
Write-Host "Enabling Enterprise Features..." -ForegroundColor Green
# These require manual configuration in admin portal

Write-Host "MANUAL STEPS REQUIRED:" -ForegroundColor Red
Write-Host "1. Go to https://admin.powerbi.com/" -ForegroundColor Yellow
Write-Host "2. Navigate to Tenant Settings" -ForegroundColor Yellow
Write-Host "3. Apply settings from powerbi-tenant-settings.json" -ForegroundColor Yellow
Write-Host "4. Import powerbi-esim-template.json to workspace" -ForegroundColor Yellow
Write-Host "5. Configure data sources with intune-graph-queries.json" -ForegroundColor Yellow

Write-Host "Transformation Ready for Manual Completion!" -ForegroundColor Green