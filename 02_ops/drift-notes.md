# Drift log — Portal vs Terraform

## Planned drift in `dev` environment

1. **New app created directly in the Azure Portal**
- Name: `cwsbx14-dev-weu-app-marketing`
- Created **only** via Portal (not Terraform) 
- Missing FinOps tags (`costCenter`, `owner`)
- Represents a typical "App Team quick fix" pattern

2. **SKU upgrade applied in the Portal**
- App Service Plan upgraded from: `BASIC B1` → `STANDARD S1`
- Terraform state still assumes: `BASIC B1`
- Expected Terraform behavior: drift detection during next plan/apply

3. **Tags modified manually in the Portal**
- `costCenter` tag removed or altered
- Additional ad-hox tag added: `temporary=true`
- Represents ungoverned FinOps/ownership behavior

## Drift intention (why this matters)

These actions simulate common Brownfield patterns observed in SME's (300-1500 employees) Cloud-first organizations:

- App Teams bypass Terraform during urgent changes
- Portal-based scaling decisions (SKU changes)
- FinOps metadata degradation (tags/ownership)
- Divergence between desired vs actual state
- Missing platform contracts and boundaries

## Executed drift in dev

- [x] Created `cwsbx14-dev-weu-app-marketing` directly in Portal (no required FinOps tags)
- [x] Scaled App Service Plan `cwsbx14-dev-weu-asp-apps` from B1 → S1 via Portal
- [x] Modified tags on Resource Group `cwsbx14-dev-weu-rg-apps`:
  - owner: platform → app-team
  - costCenter: sandbox → marketing
  - added: temporary = true
