# Rebuild on a new GCP account

1. Update `infra/envs/dev/terraform.tfvars` (project ID, keep region `asia-south1`).
2. Log in: `gcloud auth login` and `gcloud auth application-default login`
3. In `infra/envs/dev`: `terraform init`, then `terraform apply`
4. Add the secret values in Secret Manager, if Terraform did not set them:
   `grafana-admin-password`, `flagd-ui-secret`
5. Update the GitHub Actions variables (`GCP_*`, `GAR_REPOSITORY`).
6. Run `bash scripts/switch-project.sh NEW_PROJECT_ID`, then commit and push.
7. Make CI run so images are pushed (change an app or CI file),
   then update the image tags in `gitops-config/values/otel-demo-values.yaml`.
8. Connect to the cluster:
   `gcloud container clusters get-credentials production-platform-gke --zone asia-south1-a --project NEW_PROJECT_ID`
9. Install Argo CD:
   ```bash
   kubectl create namespace argocd
   kubectl apply -n argocd --server-side -f https://raw.githubusercontent.com/argoproj/argo-cd/v3.6.6/manifests/install.yaml
   ```
10. Deploy everything: `kubectl apply -f gitops-config/root/application.yaml`
11. Get the new IP with `kubectl get gateway -n otel-demo`,
    update both `*-route.yaml` files, commit and push.
