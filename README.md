# Architecture 3-tiers — VirtualBox

## VMs
| VM  | Rôle     | IP           | Zone |
|-----|----------|--------------|------|
| VM1 | Firewall | 192.168.1.1 / 10.0.0.1 | - |
| VM2 | Database | 10.0.0.10    | LAN  |
| VM3 | Web      | 192.168.1.10 | DMZ  |

## Règles réseau
- Internet + LAN → DMZ (Web) : autorisé (80/443)
- Internet + DMZ → LAN (DB)  : bloqué
- LAN → Internet             : autorisé via NAT

## Démarrage
### VM1
sudo bash firewall/firewall.sh

### VM2
sudo mysql < database/init.sql

### VM3
cd webapp && npm install && npm start
