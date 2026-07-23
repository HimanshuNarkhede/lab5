terraform {
    required_providers {
        azurerm = {
            source  = "hashicorp/azurerm"
            version = "~> 4.8.0"
        }
        random = {
            source  = "hashicorp/random"
            version = "~> 3.6.3"
        }
    }
    backend "azurerm" {
            resource_group_name  = "rg-terraform-state-dev"
            storage_account_name = "stq14z8uw2uu"
            container_name       = "tfstate"
            key                  = "devops-dev"
        }
    }

    provider "azurerm" {
        features {}
        subscription_id = "066588f0-079a-469b-8c23-44519986adaa"
    }