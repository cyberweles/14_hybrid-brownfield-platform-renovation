# Platform Contracts – dev (v0.3)

## 0. Meta
versionHistory:
  v0.1: initial draft after brownfield setup
  v0.2: added finops + detection context
  v0.3: added phase=dev + performance spike + arbitration

env: dev
scope: App Service App Platform
status: draft (negotiation)

## 1. Workload Model (multi-app)
- platform-main (terraform-managed)
- marketing (portal-only, shadow initially)

## 2. Decision Rights (Ownership)
- scaling decisions: TBD (platform vs app-team)
- cost attribution: TBD (sandbox vs marketing)
- lifecycle decisions: TBD
- tagging authority: platform (proposed)
- deployment channel: Terraform + Portal (mixed, to be reduced)

## 3. FinOps Contracts per Workload

### 3.1 platform-main
team: platform  
environment: dev  
costCenter: sandbox  
attributionModel: shared  
phase: dev  
termination: undefined  

scalingAuthority: platform  
scalingSignal: none  
drift:
  sku: false
  tags: false
  lifecycle: undefined

### 3.2 marketing
team: app-team (claimed)  
environment: dev  
costCenter: marketing (claimed)  
attributionModel: shared  
phase: dev  
termination: undefined  

performanceIntent: spike (dev)  
scalingAuthority: undefined (shadow)  
scalingSignal: S1 (portal)  
drift:
  sku: true
  tags: true
  lifecycle: shadow

## 4. Shared Infra & Arbitration (Service Plan)

servicePlan: cwsbx14-dev-weu-asp-apps  
baselineSku (terraform): B1  
currentSku (portal): S1  

baselineOwner: platform (sandbox)  
scalingDriver: marketing (hypothesis)  
allocationModel: blended (proposed)  

openQuestions:
- Should dev-phase workloads be allowed to change shared plan SKU?
- Should marketing stay on shared plan or move to its own?
- Who approves scaling for dev workloads?

