# Intsidendiraport

## 1. Kokkuvõte

Seadmepargile käivitati rünnakusimulatsioon (`chaos_attack.sh`), mis süstis neli intsidenti:

| # | Intsident | Seade | Tuvastus | Likvideerimine |
|---|---|---|---|---|
| 1 | Tagaukse konto `shadow_admin` (UID 0) | iot-cam-1 | Osquery, `05_security_audit.yml` | `07_incident_response.yml` |
| 2 | Mälus töötav kustutatud binaariga protsess `xmr_miner` | srv-app-01 | <täida: kuidas tuvastati> | `07_incident_response.yml` |
| 3 | Volitamata kuulav port 4444 (python3) | kiosk-lobby | Osquery, `05_security_audit.yml` | `07_incident_response.yml` |
| 4 | Finantsfailide kustutamine | ws-fin-01 | <täida: kuidas tuvastati> | taastatud backup-vault AES-256 varukoopiast |

Kõik neli intsidenti tuvastati ja likvideeriti. Taastamine kestis <täida: mm:ss>.

## 2. Ajajoon

Kõik ajad on UTC.

| Aeg | Sündmus |
|---|---|
| <HH:MM:SS> | Varukoopia loodud (`06_fleet_backup.yml`), fail `ws-fin-01_2026-12-09_115040.enc` |
| <HH:MM:SS> | Käivitati `chaos_attack.sh`, süstiti 4 intsidenti |
| <HH:MM:SS> | Käivitati `05_security_audit.yml`, CMDB armatuurlaud näitas punast hoiatust |
| <HH:MM:SS> | Käivitati `07_incident_response.yml` |
| <HH:MM:SS> | `07_incident_response.yml` lõppes, ws-fin-01 failid taastatud |
| <HH:MM:SS> | CMDB armatuurlaud roheline: "Turvahäireid ei tuvastatud" |
