# Security (Vault) integration - Notes and Example

This folder explains a minimal approach to integrate Nomad with HashiCorp Vault for secrets:
- In production you should run Vault in dev or server mode and enable the Nomad/Vault integration.
- Nomad can be configured to use Vault for dynamic secrets and templating.

Example job snippet (use only after Vault & Nomad are configured together):

```
vault {
  policies = ["webapp"]
}

template {
  data = <<EOH
DB_PASSWORD={{ with secret "database/creds/web" }}{{ .Data.password }}{{ end }}
EOH
  destination = "secrets/db_password.txt"
}
```

Steps:
1. Install and start Vault, unseal, and create a policy and role for Nomad.
2. Configure Nomad with `vault { enabled = true ... }` in its agent config.
3. Launch jobs with `vault { policies = [...] }` and templates to render secrets.

See HashiCorp docs for production-ready configuration.
