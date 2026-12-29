# Atelier 05 - Reseau

## Les 3 types de réseau
| Type | Directive | IP observée | Accessible depuis | Usage |
|---|---|---|---|---|
| NAT + redirection | forwarded_port | 10.0.2.15 | Mon PC uniquement, via localhost:8081 | Accès Internet de la VM + exposer un seul service |
| Privé (host-only) | private_network | 192.168.56.10 | Mon PC et les autres VM du réseau 192.168.56.0/24 | Labo isolé : les VM se parlent entre elles |
| Public (bridge) | public_network | 192.168.1.X (DHCP de ma box) | Tous les appareils de mon réseau local (téléphone) | VM visible comme un vrai appareil du LAN |

## Tests
- curl.exe 10.0.2.15 depuis Windows : échec. L'IP est derrière le NAT,
  rien ne peut entrer sans redirection de port.
- localhost:8080 : "Not Found". Le port était déjà pris par python
  (127.0.0.1:8080). Passage en 8081 : "Welcome to nginx!".
- 192.168.56.10 : ping OK, Nginx accessible directement sur le port 80,
  sans redirection. Mon PC est en 192.168.56.1 sur la carte Host-Only.
- Téléphone sur l'IP bridge : OK, la page Nginx s'affiche.

## Pièges
- curl dans PowerShell = alias de Invoke-WebRequest : utiliser curl.exe.
- Port déjà pris : deux programmes peuvent écouter sur le même port
  (0.0.0.0 et 127.0.0.1). Windows donne la priorité au plus précis.
  auto_correct ne l'a pas détecté.
  Diagnostic : vagrant port, netstat -ano | findstr :<port>, Get-Process -Id <PID>.
  Solution : choisir un autre port hôte (8081).