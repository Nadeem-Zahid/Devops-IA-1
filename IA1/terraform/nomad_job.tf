terraform {
  required_providers {
    nomad = {
      source  = "hashicorp/nomad"
      version = ">= 1.0.0"
    }
  }
}

provider "nomad" {
  address = var.nomad_address
}

variable "nomad_address" {
  type    = string
  default = "http://127.0.0.1:4646"
}

resource "nomad_job" "nginx" {
  jobspec = file("${path.module}/../jobs/nginx.nomad")
}
