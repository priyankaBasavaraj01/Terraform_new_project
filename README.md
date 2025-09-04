
# Prisma Cloud Multicloud Onboarding with Terraform



This sample repo shows how to onboard **AWS**, **Azure**, and **GCP** accounts/subscriptions/projects into **Prisma Cloud Enterprise** (CSPM) using the official Terraform provider `PaloAltoNetworks/prismacloud` and cloud-native IAM resources.

> ⚠️ **Heads up**: Exact permissions, fields, and APIs can change. Always verify against the official provider docs before using in production.

## What this repo does


- Creates/assumes the cloud-side identities required for Prisma Cloud to discover assets:
  - **AWS**: IAM role with an external ID and trust to Prisma.
  - **Azure**: App registration + service principal + RBAC assignments.
  - **GCP**: Service account + project-level roles.
- Registers each account with Prisma Cloud via `prismacloud_cloud_account_v2`.
- Uses a single env (`environments/example/us-east-1`) to show how to pass variables.

## Provider docs (check latest)

- Prisma Cloud provider: Terraform Registry and pan.dev docs.
- Cloud account V2 resource for multi-cloud onboarding.
- API workflows for generating cloud-side Terraform templates via Prisma if preferred.

## Repo layout

```
prisma-multicloud-onboarding-terraform/
├─ README.md
├─ .gitignore
├─ prisma/
│  └─ .prismacloud_auth.example.json
├─ modules/
│  └─ prismacloud_account/
│     ├─ variables.tf
│     ├─ outputs.tf
│     ├─ aws.tf
│     ├─ azure.tf
│     └─ gcp.tf
├─ providers/
│  ├─ aws/
│  │  ├─ main.tf
│  │  ├─ variables.tf
│  │  └─ outputs.tf
│  ├─ azure/
│  │  ├─ main.tf
│  │  ├─ variables.tf
│  │  └─ outputs.tf
│  └─ gcp/
│     ├─ main.tf
│     ├─ variables.tf
│     └─ outputs.tf
└─ environments/
   └─ example/
      └─ us-east-1/
         ├─ main.tf
         └─ terraform.tfvars
```

## Quick start

1) **Copy** `prisma/.prismacloud_auth.example.json` to `prisma/.prismacloud_auth.json` and fill in your values.

2) In `environments/example/us-east-1/terraform.tfvars`, set your cloud IDs and names, then:

```bash
cd environments/example/us-east-1
terraform init
terraform plan
terraform apply
```

3) Confirm the accounts appear in Prisma Cloud under *Settings → Cloud Accounts*.

## Notes

- If you already use the *Prisma-generated* onboarding templates (from the UI/API), you can replace the cloud-side pieces here with those templates and keep the `prismacloud_cloud_account_v2` resources.
- For AWS multi-account orgs, extend the `providers/aws` module to iterate over accounts via AWS Organizations.
- For Azure tenants with many subscriptions, feed a list into the module and create multiple `prismacloud_cloud_account_v2` resources.
- For GCP, consider using a dedicated onboarding project per org for SA and log sinks.

## Security

- Store Prisma API creds in `prisma/.prismacloud_auth.json` (ignored by `.gitignore`). Prefer a secure secret store or environment variables in CI.
- Grant the minimum cloud roles needed for discovery; tighten further per your requirements.
