# APPLY TRANSFORMATION NOW - Manual Steps

## IMMEDIATE ACTIONS REQUIRED

### 1. Power BI Admin Portal Configuration
```
URL: https://admin.powerbi.com/
Login: admin@nexorasim.onmicrosoft.com
```

**Apply These Settings:**
- Tenant Settings > Developer Settings > Embed Content: ENABLED
- Tenant Settings > Integration Settings > Azure AD SSO for Gateway: ENABLED  
- Tenant Settings > Integration Settings > XMLA Endpoints: ENABLED
- Tenant Settings > Copilot and AI > Fabric Copilot: ENABLED
- Tenant Settings > Admin API Settings > Service Principals: ENABLED

### 2. Entra ID App Registration Update
```bash
az ad app update --id "21b44b42-f8ed-460e-805d-db1d47df339f" --required-resource-accesses '@entra-app-manifest-updated.json'
az ad app permission admin-consent --id "21b44b42-f8ed-460e-805d-db1d47df339f"
```

### 3. Create eSIM Workspace
```powershell
Connect-PowerBIServiceAccount
New-PowerBIWorkspace -Name "eSIM Management Portal"
```

### 4. Configure Data Sources
- Import queries from `intune-graph-queries.json`
- Set up scheduled refresh every 15 minutes
- Configure Intune Graph API connections

### 5. Deploy Dashboard Template
- Import `powerbi-esim-template.json`
- Configure row-level security
- Apply corporate theme

## EXECUTE SCRIPT
```powershell
.\APPLY-NOW.ps1
```

**All configurations ready for immediate deployment.**