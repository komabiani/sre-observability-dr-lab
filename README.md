# SRE Observability & Disaster Recovery Lab

Two-node Hyper-V lab on LAB-LAN (192.168.10.0/24) covering Nginx health probes, Node Exporter, Dockerized Prometheus/Grafana on sre-net, UFW/bridge policy fixes, and SHA-256 verified backup/restore checks.

- Topology: [architecture/lab-topology.md](architecture/lab-topology.md)
- Prometheus config: [configs/prometheus.yml](configs/prometheus.yml)
- Nginx healthz snippet: [configs/nginx-healthz.conf](configs/nginx-healthz.conf)
- Scripts: [scripts/backup-verify.sh](scripts/backup-verify.sh), [scripts/restore-rto-check.sh](scripts/restore-rto-check.sh)
- Incidents & fixes: [evidence/postmortem-notes.md](evidence/postmortem-notes.md)

## Evidence
- Targets UP: ![Prometheus Targets UP](evidence/Targets-Up.jpeg)
- Grafana Panel: ![Grafana PromQL Panel](evidence/Grafana-panel.jpeg)

## Quickstart
1. Create Docker network `sre-net` on `debian-linuxz`.
2. Run `prom/prometheus:latest` mounted to `configs/prometheus.yml` and `grafana/grafana:latest` with `<SET_ADMIN_PASSWORD>` on `sre-net`.
3. In Grafana, add a Prometheus data source at `http://prom:9090` and query `up{job="sre_nodes"}`.
