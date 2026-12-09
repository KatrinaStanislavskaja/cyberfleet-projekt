# Administraatori käsiraamat

## 1. Keskkonna käivitamine nullist

Kõik käsud käivitatakse projekti kaustas (`cyberfleet-projekt`) hostmasinas.

1. Ehita ja käivita 8 konteinerit:

```bash
docker compose up -d --build
```

2. Loo hq-controlleris Ed25519 SSH-võti ja jaga avalik võti 7 hallatavale sõlmele:

```bash
bash setup_keys.sh
```

3. Kontrolli ühendust (peab olema 7 korda SUCCESS):

```bash
docker compose exec hq-controller ansible -i hosts.ini all -m ping
```

Märkus: Ansible tuleb alati käivitada hq-controlleri sees (`docker compose exec hq-controller ...`), sest hostnimed (ws-fin-01 jne) on nähtavad ainult Dockeri võrgus.

## 2. Playbook'ide käivitamise järjekord

| Samm | Playbook | Eesmärk |
|---|---|---|
| 1 | `01_deploy_agents.yml` | Osquery paigaldus |
| 2 | `02_generate_cmdb.yml` | CMDB armatuurlaud |
| 3 | `03_profiles.yml` | Kasutajaprofiilid (dev, fin, kiosk) |
| 4 | `04_hardening.yml` | Süsteemi karastamine |
| 5 | `05_security_audit.yml` | FIM ja pahavara jaht |
| 6 | `06_fleet_backup.yml` | Krüpteeritud varundus backup-vaulti |
| 7 | `08_selfheal.yml` | Cron enesetervendus hq-controlleris |

Käivituskäsu (näide):

```bash
docker compose exec hq-controller ansible-playbook -i hosts.ini playbooks/01_deploy_agents.yml
```

Playbook `07_incident_response.yml` käivitatakse ainult intsidendi korral (vt peatükk 4).

## 3. Igapäevane haldus ja monitooring

CMDB ja turvaseire armatuurlaud asub aadressil `http://localhost:8080`.

- Roheline teade "Turvahäireid ei tuvastatud" tähendab, et häireid ei ole.
- Punane teade "TÄHELEPANU: N turvahäiret tuvastatud" tähendab, et vähemalt ühel hostil on häire. Täpsemad hoiatused on tabeli veerus "Turvahoiatused".

Enesetervendus töötab hq-controlleris cron'iga (fail `/etc/cron.d/cyberfleet-selfheal`):

| Intervall | Tegevus | Logi |
|---|---|---|
| iga 5 min | `02_generate_cmdb.yml` uuendab armatuurlauda | `/var/log/cyberfleet-cmdb.log` |
| iga 10 min | `04_hardening.yml` taastab turvalise oleku | `/var/log/cyberfleet-selfheal.log` |
| iga 10 min | `05_security_audit.yml --tags fim_check` kontrollib failide muudatusi | `/var/log/cyberfleet-selfheal.log` |

Logi lugemine:

```bash
docker compose exec hq-controller tail -n 20 /var/log/cyberfleet-selfheal.log
```
