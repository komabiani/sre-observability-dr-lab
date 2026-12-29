# Lab Topology

- Host / vSwitch: SEAMFIX — LAB-LAN (192.168.10.0/24, gateway 192.168.10.2)
- ubuntu-linux (192.168.10.10): Nginx /healthz (Restart=on-failure), node-exporter (9100/tcp)
- debian-linuxz (192.168.10.11): node-exporter (9100/tcp), Docker network sre-net running prom (9090/tcp) and grafana (3000/tcp)
