terraform {
  required_providers {
    # multipass = {
    #   source  = "larstobi/multipass"
    #   version = "1.4.3"
    # }
    multipass = {
      source  = "todoroff/multipass"
      version = "~> 2.3.1"
    }
  }
  required_version = "~> 1.16.0"
}

provider "multipass" {
  # Configuration options
  default_image = "24.04"
}