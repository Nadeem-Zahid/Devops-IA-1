# Terraform (Nomad) Example

This folder contains an example Terraform snippet showing how to use the HashiCorp Nomad provider
to register a job as part of an IaC workflow.

Notes:
- This is an example; it assumes you already have a Nomad server endpoint available and the
  Terraform Nomad provider installed.
- For a real cloud provisioning flow, combine Terraform AWS/GCP providers to create VMs and then
  install/start Nomad agents using cloud-init or remote-exec.

Example usage:
1. Configure the Nomad provider endpoint:
   export NOMAD_ADDR=http://127.0.0.1:4646
2. Run:
   terraform init
   terraform apply
