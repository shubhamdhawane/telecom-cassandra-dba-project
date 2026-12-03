# Security and RBAC

Review authentication, authorization, transport/client encryption, audit logging, network ACLs and credential rotation. Example roles: app role with only required SELECT/MODIFY; read-only role with SELECT; DBA role with approved operational/schema permissions; controlled break-glass role with audit. Use least privilege; do not share superuser credentials with applications. Never commit passwords, hashes, keystores or certificates.
