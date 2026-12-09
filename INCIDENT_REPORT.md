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
## 3. Intsident 1: tagaukse konto shadow_admin (iot-cam-1)

**Rünnak:** `/etc/passwd` faili lisati rida `shadow_admin:x:0:0:root:/root:/bin/bash`, mis annab varjatud root-õigustega konto.

**Tuvastus:** `05_security_audit.yml` ülesanne "Seire - UID 0 kontod" leidis lisakonto ja andis hoiatuse:

```text
iot-cam-1: UID 0 konto, mis pole root: ['shadow_admin']
```

FIM kontrolli hoiatus samal seadmel: `iot-cam-1: lahendamata FIM muudatusi, vt /var/log/fim/fim.log`.

**Likvideerimine:** `07_incident_response.yml` ülesanne "Eemalda UID 0 kontod, mis pole root" kustutas konto `/etc/passwd` ja `/etc/shadow` failist (`changed: [iot-cam-1]`).

## 4. Intsident 2: krüptokaevur xmr_miner (srv-app-01)

**Rünnak:** `/bin/sleep` kopeeriti nimega `/tmp/xmr_miner`, käivitati taustal ja binaar kustutati. Protsess jäi mälus tööle ilma kettal oleva failita.

**Tuvastus:** <täida: kas ja kuidas tuvastati, nt Osquery päring `processes WHERE on_disk = 0`>.

**Likvideerimine:** `07_incident_response.yml` üldine kustutatud binaariga protsesside otsing ei leidnud sihtmärki (`ok: [srv-app-01]`). Nimepõhine varuvariant "Tapa tuntud kaevur xmr_miner nime järgi" tappis protsessi (`changed: [srv-app-01]`).

## 5. Intsident 3: volitamata port 4444 (kiosk-lobby)

**Rünnak:** kioskis käivitati `python3 -m http.server 4444`, mis avas kahtlase tagaukse pordi.

**Tuvastus:** `05_security_audit.yml` ülesanne "Seire - volitamata kuulavad pordid (lubatud ainult 22)" andis hoiatuse:

```text
kiosk-lobby: VOLITAMATA PORT 4444 (python3)
```

**Likvideerimine:** `07_incident_response.yml` ülesanne "Tapa protsess, mis kuulab porti 4444" tappis protsessi (`changed: [kiosk-lobby]`).

## 6. Intsident 4: finantsfailide kustutamine (ws-fin-01)

**Rünnak:** kataloogi `/home/raamatupidaja/Raamatupidamine_2026/` sisu kustutati (`rm -rf`).

**Tuvastus:** <täida: nt kaust oli tühi, või FIM hoiatus>.

**Taaste backup-vault serverist:**

1. Leiti uusim varukoopia: `ws-fin-01_2026-12-09_115040.enc`.
2. SHA-256 kontrollsumma kontrolliti backup-vaultis, tulemus OK.
3. Fail ja kontrollsumma toodi hq-controllerisse ning kopeeriti ws-fin-01 masinasse.
4. SHA-256 kontrolliti uuesti enne dekrüpteerimist, tulemus OK.
5. Fail dekrüpteeriti AES-256-CBC (`openssl enc -d -aes-256-cbc -pbkdf2`) ja pakiti algsesse kohta lahti.
6. Taastatud failid:

```text
arve001.txt
palgad.txt
```
