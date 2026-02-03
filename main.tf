terraform {
	required_providers {
		azurerm {
			source = "hashicorp/azurerm"
			version = "~>4.0"
		}
	}
}

provider "azurerm" {
	features{}
	subscription_id = "69c17baf-c9b5-4467-bc6f-578aa5c69995"
}

resource "azurerm_resource_group" "rg" {
	name = "terraform-demo"
	location = "Central India"
}

resource "azurerm_virtual_network" "vnet1" {
	resource_group_name = azurerm_resource_group.rg.name
	location = azurerm_resource_group.rg.location
	name = "vnet1"
	address_space
}