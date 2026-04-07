terraform {
    required_providers {
        azurerm = {
            source = "hashicorp/azurerm"
            version = "4.39.0"
        }
    }

    # backend "azurerm" {
       
    #     resource_group_name = "devrg01"
    #     storage_account_name = "devstg123"
    #     container_name = "devcontainer"
    #     key = "dev.tfstate"

    # }
}

provider "azurerm" {
    features {    }
        subscription_id = ""

}

