# Production Engineering Platform

A hands-on DevOps/SRE project that runs the OpenTelemetry Demo application on Google Kubernetes Engine (GKE).

## What is built

- Infrastructure provisioned with Terraform
- CI with GitHub Actions and GitOps-based CD with Argo CD
- Monorepo for application, infrastructure and GitOps configuration
- Custom observability stack (Prometheus, Loki, Tempo, Grafana) replacing the demo's default one
- Basic metrics and RED (Rate, Errors, Duration) dashboards
- Correlation from logs to traces and from traces to metrics
- Secrets synced from Google Secret Manager using External Secrets Operator

> Status: work in progress. Planned features are listed in the Roadmap.

## Architecture

```text
Developer
    |
    v
GitHub
    |
    v
GitHub Actions: validate -> build images -> push
    |
    v
Google Artifact Registry

You update image tags in gitops-config/ --> Argo CD --> GKE
```
## Observability

```text
App traces and metrics --> OpenTelemetry Collector --> Tempo (traces)
                                                   --> Prometheus (metrics)

Pod logs --> Grafana Alloy --> Loki

Tempo, Prometheus, Loki --> Grafana
```

- Basic metrics and RED dashboards in Grafana
- Logs to traces: open a trace from a log line
- Traces to metrics: open the call rate from a trace

## Known limitations

- Loki and Tempo persistence are disabled, so data can be lost when pods are recreated.
- Loki authentication is disabled. This is a learning setup, not for public exposure.
- Resource requests and limits are modest, and the system is not load-tested.
- Image tags are updated manually; CI does not yet update the GitOps config.

## Repository structure

```text
production-engineering-platform/
├── app-source/       # Application source
├── infra/            # Terraform code
├── gitops-config/    # Argo CD apps and Helm values
├── ADRs/             # Architecture Decision Records
├── LEARNINGS.md      # Engineering lessons
└── README.md
```

## Roadmap

- Code, dependency and image scanning in CI
- Helm lint in CI
- SBOM generation and image signing
- Automatic image tag updates in the GitOps config
- Progressive delivery and automated rollback with Argo Rollouts
- SLOs and alerting
- Kubernetes policy enforcement
- Backup and disaster recovery
- Chaos engineering
- Runbooks and postmortems

