# Project #14 — Hybrid Brownfield Platform Renovation (Azure + Terraform + FinOps + Detection)

## TL;DR

Brownfield cloud renovation with:
- shadow workload import (Portal → Terraform)
- shared App Service Plan arbitration (B1 → S1)
- FinOps ownership via tags (baseline vs. delta)
- audit-mode governance (Azure Policy)
- zero destructive actions (`0 add / 2 change / 0 destroy`)
- Platform + App Team + FinOps negotiation model

## Visual Summary

📷 *Drift Summary*  
→ `03_examples/terraform-drift-summary-tags+sku-dev.png`

📷 *Manual Tag Drift (Portal)*  
→ `03_examples/tags-manually-changed.png`

📷 *Post-Import Renovation Plan*  
→ `03_examples/shadow-import+sku+tags-renovation-plan-dev.png`

## Context

Modern cloud platforms rarely operate greenfield-only. This project simulates a realistic scenario:
- Terraform platform baseline
- Portal-created shadow workload
- Shared CPU/memory cost surface
- FinOps attribution confusion
- Audit-mode governance
- Negotiated renovation vs. rollback

Goal: *observe → contract → renovate* instead of retrofit-perfect-IaC.

## Initial State (dev)

| workload | deploy | owner | state |
|---|---|---|---|
| platform-main | Terraform | platform | managed |
| marketing | Portal | app-team | shadow |

Shared Infra:
- App Service Plan: `cwsbx14-dev-weu-asp-apps`
- Actual SKU: `S1`
- Desired (TF): `B1`

Tag Drift:
- RG reassigned to marketing
- owner/costCenter overridden
- `temporary="true"` added

## Contracts (light)

Phase contracts (dev):

- baseline SKU = platform
- delta SKU = app-team (conceptual FinOps)
- scaling = blended
- attribution = blended
- lifecycle = dev
- import = negotiated

## Renovation Actions

1. Terraform import (marketing)
2. Arbitration: accept `S1` baseline
3. Tag enforcement to platform/app split
4. Node runtime + FTPS normalization
5. Apply with 0 destruction

Result:
```
Apply complete! Resources: 0 added, 2 changed, 0 destroyed.
```

## Final State

✔ shadow → managed (IaC)  
✔ shared infra codified (S1)  
✔ ownership clarified  
✔ tags consistent  
✔ zero deletes  
✔ brownfield converged to IaC  

## Repo Structure

```
00_docs (context/architecture/contracts/signals)
01_iac (terraform dev/prod + modules)
02_ops (verify/destroy/drift-notes)
03_examples (screenshots)
```

## Skills Demonstrated

- Platform Engineering
- Terraform (import + brownfield)
- Azure App Service
- Shared Infra Arbitration
- FinOps Attribution
- Governance (Policy audit-mode)
- Drift / Signals / Contracts
- Non-destructive Renovation
- Documentation for hiring

## Next Steps

Phase D:
- FinOps delta/baseline mapping
- detection rules (KQL + ResourceGraph)
- policy: audit → modify/deny
- lifecycle: dev → prod (optional)

## Author

Bartosz Cuzytek  
Cloud · Platform · FinOps · Security-first