# Tehniline spetsifikatsioon (mustand)

## Tarkvarapinu
| Komponent | Kasutus | Seis |
|---|---|---|
| Docker Compose | 8 konteinerit, 3 võrku | töötab, testitud |
| Ansible | inventar hosts.ini, playbook'id 01-07 | inventar testitud (ping 7/7), playbook'id plaanis |
| Ed25519 SSH-võtmed | haldusühendus | skript setup_keys.sh, testitud |
| Nginx (port 8080) | CMDB armatuurlaud | plaanis |
| Osquery | telemeetria | plaanis |
| AES-256, SHA-256 | varunduse krüpteerimine ja kontroll | plaanis |

## Kasutajaprofiilid (plaanis)
- Arendaja: sudo ja arendustööriistad.
- Raamatupidaja: umask 0077, piiratud õigused.
- Kiosk: rbash, kirjutuskaitstud PATH, cd ja sudo keelatud.

## Seire- ja FIM-reeglid (plaanis)
- Jälgitavad failid: /etc/passwd, /etc/shadow, /etc/ssh/sshd_config, /etc/sudoers.
- Kustutatud binaariga protsessid: `SELECT pid, name, path FROM processes WHERE on_disk = 0;`
- UID 0 kontod: `SELECT username, uid FROM users WHERE uid = 0;`
