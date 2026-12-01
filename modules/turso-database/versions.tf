terraform {
  required_version = ">= 1.10.0"

  required_providers {
    turso = {
      source  = "celest-dev/turso"
      version = "~> 0.2"
    }
  }
}
