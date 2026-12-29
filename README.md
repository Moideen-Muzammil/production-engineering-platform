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

### Cluster overview dashboard

Shows cluster health, capacity, per-node trends and the top pods by CPU and memory. It was briefly scaled to 3 nodes for these screenshots.

![Cluster overview 1](docs/images/cluster-overview.png)

![Cluster overview 2](docs/images/cluster-overview-1.png)

![Cluster overview 3](docs/images/cluster-overview-2.png)

The restart history includes a real fix: the Argo CD ApplicationSet controller was in `CrashLoopBackOff` because its CRD was missing.

### RED dashboard

Shows request rate, errors and P95 latency for each service.

![RED dashboard](docs/images/RED-Dashboard.png)

## Exposing apps (Gateway API)

```text
Browser --> DNS --> Application Load Balancer --> pods

Git --> Argo CD --> Gateway, HTTPRoute --> GKE Gateway controller --> Load Balancer
```

- Gateway API is enabled through Terraform (`infra/modules/gke`)
- One public load balancer is shared, with hostname-based routing
- Public routes: demo shop and Grafana
- Prometheus, Loki and Tempo have no public route
- Manifests are in `gitops-config/gateway/`

The load balancer IP differs in every environment. Get it with:

```bash
kubectl get gateway -n otel-demo
```

Then replace the IP in the `hostnames` of each `*-route.yaml`, commit and push. The URLs look like `http://shop.<LB-IP>.nip.io` and `http://grafana.<LB-IP>.nip.io`.

## Known limitations

- Loki and Tempo persistence are disabled, so data can be lost when pods are recreated.
- Loki authentication is disabled. This is a learning setup, not for public exposure.
- Resource requests and limits are modest, and the system is not load-tested.
- Image tags are updated manually; CI does not yet update the GitOps config.
- The shop and Grafana are exposed over plain HTTP. Run this only for short practice sessions.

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

