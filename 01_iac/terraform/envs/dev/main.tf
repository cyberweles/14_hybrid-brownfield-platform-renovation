#############################
# Brownfield baseline – dev #
# Renovation: S1 + import   #
#############################

locals {
  prefix   = "cwsbx14"
  env      = "dev"
  location = "westeurope"

  tags_common = {
    owner      = "cyberweles"
    env        = local.env
    costCenter = "sandbox"
    project    = "hybrid-brownfield-platform-renovation"
  }
}

resource "azurerm_resource_group" "apps" {
  name     = "${local.prefix}-${local.env}-weu-rg-apps"
  location = local.location
  tags     = local.tags_common
}

# Shared Service Plan – renovated to S1
resource "azurerm_service_plan" "apps" {
  name                = "${local.prefix}-${local.env}-weu-asp-apps"
  location            = azurerm_resource_group.apps.location
  resource_group_name = azurerm_resource_group.apps.name

  os_type  = "Linux"
  sku_name = "S1"

  tags = local.tags_common
}

# Main platform app – Terraform managed
resource "azurerm_linux_web_app" "platform_main" {
  name                = "${local.prefix}-${local.env}-weu-app-main"
  location            = azurerm_resource_group.apps.location
  resource_group_name = azurerm_resource_group.apps.name
  service_plan_id     = azurerm_service_plan.apps.id

  https_only = true

  site_config {
    ftps_state = "Disabled"

    application_stack {
      node_version = "18-lts"
    }
  }

  tags = merge(
    local.tags_common,
    {
      appName    = "platform-main"
      appOwner   = "team-platform"
      appTier    = "customer-facing"
      appSlaTier = "standard"
    }
  )
}

# Shadow workload "marketing" – to be onboarded to Terraform
resource "azurerm_linux_web_app" "marketing" {
  name                = "${local.prefix}-${local.env}-weu-app-marketing"
  location            = azurerm_resource_group.apps.location
  resource_group_name = azurerm_resource_group.apps.name
  service_plan_id     = azurerm_service_plan.apps.id

  https_only = true

  site_config {
    ftps_state = "Disabled"

    application_stack {
      node_version = "18-lts"
    }
  }

  # FinOps / ownership tags reflect negotiated contract
  tags = {
    owner      = "app-team"
    costCenter = "marketing"
    env        = local.env
    project    = "hybrid-brownfield-platform-renovation"
    appName    = "marketing"
    appOwner   = "team-marketing"
    appTier    = "dev"
  }
}
