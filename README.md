# services

Kubernetes manifests for homelab services, managed with Kustomize.

## Layout

```
base/
  echo/            # echo test service (traefik/whoami)
  kustomization.yaml
overlays/
  local/           # overlay for the local cluster
```

Each service lives under `base/<service>` with its own `kustomization.yaml`.
`base/kustomization.yaml` aggregates all services, and overlays under
`overlays/` customize that base per environment.

## Usage

```
make apply   # kubectl apply -k overlays/local
make status  # show deployment, service and httproute for echo
make test    # curl the echo service through the gateway
```

## Requirements

- A running cluster with a Gateway API implementation exposing a
  `shared-gateway` in the `gateway-system` namespace.

## Related Repositories

- [infra](https://github.com/spelcaster/k8s-homelab-infra) - k8s cluster
  infrastructure
- [ai](https://github.com/spelcaster/k8s-homelab-ai) - ai skills, subagents,
  etc used in common between service and infra repositories
