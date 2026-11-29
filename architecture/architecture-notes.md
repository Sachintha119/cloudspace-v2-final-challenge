# NovaCorp ERP Architecture Status

This repository does not yet contain a locked architecture diagram or Azure deployment. No Azure resource URLs or portal deployments should be claimed until they exist.

## Security baseline

- Database and JWT credentials are environment variables rather than source-code defaults.
- Docker infrastructure exposes only the frontend and API gateway.
- The API gateway validates JWT signatures and replaces downstream identity headers.
- The default migration creates a tenant but does not ship a known user password.

## Deployment status

The live Azure URL and resource group must be replaced with verified values before the implementation deadline.

| Diagram Component | Status | Verification Notes |
| --- | --- | --- |
| Container build and CI | Partly Built | GitHub Actions builds the frontend and every Java service. |
| API gateway and frontend | Planned Only | Application has not been deployed to Azure. |
| Azure database/private networking | Planned Only | Local Docker PostgreSQL is the only database environment. |
| Secret management | Planned Only | Environment variables are supported; Azure Key Vault and Managed Identity are not connected. |
| Event streaming | Planned Only | Kafka runs locally; Azure Event Hubs is not deployed. |
| Observability | Planned Only | Spring Actuator/Prometheus is enabled locally; Azure monitoring is not configured. |
