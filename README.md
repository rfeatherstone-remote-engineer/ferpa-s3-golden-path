# FERPA / SB 29 / HIPAA Compliant S3 Storage Module ("Golden Path")

AWS `us-east-2` (Ohio) Terraform baseline enforcing **FERPA**, **HIPAA/HITECH**, **COPPA (2025 FTC)**, **Ohio SB 29**, and **ORC 3319.321**.

| Control Domain | Citation | Enforced Guardrail |
| :--- | :--- | :--- |
| **Encryption** | FERPA / HIPAA 164.312(a) | Dedicated CMK KMS + Annual Rotation + Bucket Keys |
| **Immutability** | OAC 5160-35 / HIPAA 164.530(j) | S3 Object Lock (`COMPLIANCE`, `>= 2,555 days` / 7 yrs) |
| **Network/TLS** | Ohio SB 29 / COPPA | 100% Public Block + `DenyInsecureTransport` (TLS 1.2+) |
| **Anti-ClickOps** | ORC 3319.321 | `ForbidManualStateMutation` + GitHub OIDC CI |
