# Signals – dev (Inventory + Detection)

## 1. Inventory Snapshot

### 1.1 Workloads (App Service)
- platform-main (terraform)
- marketing (portal-only, unmanaged initially)

### 1.2 Service Plan
- cwsbx14-dev-weu-asp-apps
  - current sku: S1 (portal)
  - desired sku: B1 (terraform)
  - workloads: [platform-main, marketing]

### 1.3 Resource Group
- cwsbx14-dev-weu-rg-apps
  - tags (portal): owner=app-team, costCenter=marketing, temporary=true, env=dev, project=...
  - tags (terraform): owner=cyberweles, costCenter=sandbox, env=dev, project=...
  - drift: yes

### 1.4 Policies
- tag policies: audit / DoNotEnforce
- effect: report non-compliance, do not block

## 2. FinOps Signals (v0.1)

- shared infra: yes (service plan)
- scaling event: B1 → S1 from dev workload
- cost exposure:
  - platform-main inherits S1 cost without consent
  - marketing likely driver of S1

## 3. Detection Model (v0.1)

### 3.1 Signals of Interest
- tag drift (owner, costCenter)
- sku drift (B1 ↔ S1)
- shadow workloads (not in Terraform state)
- temporary workloads (temporary=true)
- policy hits in audit mode

### 3.2 Detection Rules (template)

#### Shadow Workloads
rule: list App Services in RG that are not in Terraform state  
source: Resource Graph + Terraform state export

#### Tag Drift
rule: find resources where tags != platform contract  
source: Resource Graph / Policy non-compliance

#### SKU Drift
rule: detect sku != terraform desired value  
source: Resource Graph + terraform state

#### Policy Bypass
rule: list resources non-compliant with tag policies while enforcementMode=DoNotEnforce  
source: Azure Policy compliance

#### Temporary Workloads
rule: find resources with tag `temporary=true` and no termination date
source: Resource Graph
