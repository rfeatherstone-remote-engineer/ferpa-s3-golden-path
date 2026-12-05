# FERPA S3 Golden Path (`us-east-2`)
[![Terraform Security & Compliance CI](https://github.com/rfeatherstone-remote-engineer/ferpa-s3-golden-path/actions/workflows/ci.yml/badge.svg)](https://github.com/rfeatherstone-remote-engineer/ferpa-s3-golden-path/actions/workflows/ci.yml)

**Ohio-first (\`us-east-2\`) immutable S3 vault module** enforcing FERPA, HIPAA/HITECH, Ohio SB 29, ORC § 3319.321, and 7-year (2,555-day) WORM compliance.

## Controls Enforced
- **Encryption:** Customer-managed KMS (`aws:kms`) with Bucket Key enabled.
- **Immutability:** S3 Object Lock in `COMPLIANCE` mode (`2555` days).
- **Network & Access:** TLS-only bucket policy + strict 4-flag Public Access Block.
- **Examples:** See `examples/basic/main.tf`.
