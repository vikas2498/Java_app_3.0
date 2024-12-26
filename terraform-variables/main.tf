terraform {
   backend "azurerm" {
    key                  = "Non-prod/Network-remote-file.terraform.tfstate"
    resource_group_name  = "dev-tfstate-rg"
    storage_account_name = "devtfstatestgacc"
    container_name       = "devtfstatestgacc-cont"
  }
}

terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.14.0"
    }
  }
}

provider "azurerm" {
  features {}

 # subscription_id = "add subscription_id"
}

#creating RG

resource "azurerm_resource_group" "Net-RG"{
name = "${var.resource_group_net}"
location ="${var.resource_group_net_location}" 
}

#creating VNet

resource "azurerm_virtual_network" "vnet"{
name = "${var.resource_virtual_network_name}"
resource_group_name = azurerm_resource_group.Net-RG.name
location = azurerm_resource_group.Net-RG.location
address_space = "${var.resource_virtual_network_address_space}"
}

#creating app subnet

resource "azurerm_subnet" "app" {
name = "${var.resource_subnet_app_name}"
resource_group_name=azurerm_resource_group.Net-RG.name
virtual_network_name= azurerm_virtual_network.vnet.name
address_prefixes= "${var.resource_subnet_app_address_prefixes}"
}

#creating db subnet

resource "azurerm_subnet" "db" {
name = "${var.resource_subnet_db_name}"
resource_group_name=azurerm_resource_group.Net-RG.name
virtual_network_name= azurerm_virtual_network.vnet.name
address_prefixes= "${var.resource_subnet_db_address_prefixes}"
}

#creating soxapp subnet

resource "azurerm_subnet" "soxapp" {
name = "${var.resource_subnet-soxapp_name}"
resource_group_name=azurerm_resource_group.Net-RG.name
virtual_network_name= azurerm_virtual_network.vnet.name
address_prefixes= "${var.resource_subnet_soxapp_address_prefixes}"
}

#creating soxdb subnet

resource "azurerm_subnet" "soxdb" {
name = "${var.resource_subnet_soxdb_name}"
resource_group_name=azurerm_resource_group.Net-RG.name
virtual_network_name= azurerm_virtual_network.vnet.name
address_prefixes= "${var.resource_subnet_soxdb_address_prefixes}"
}
