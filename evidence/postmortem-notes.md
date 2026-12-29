# Postmortem Notes

1. YAML & port typo: Fixed prometheus.yml target port from 9000 to 9100 and quoted both entries.
2. Docker bridge vs. UFW: 192.168.10.11:9100 timed out until docker0 and 172.17.0.0/16 were allowed on 9100/tcp.
3. Grafana hairpin timeout: Querying http://192.168.10.11:9090 failed with i/o timeout; attached prom and grafana to sre-net and used http://prom:9090.
4. RTO timing hygiene: sha256sum -c passed (OK); earlier 118s elapsed time included a manual pause before extraction, and an unset T0 produces an epoch-sized subtraction.
