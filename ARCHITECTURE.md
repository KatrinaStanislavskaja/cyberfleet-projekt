# Arhitektuuri- ja võrgudokument (mustand)

## Võrguskeem
````mermaid
flowchart TB
  HQ[hq-controller]
  subgraph mgmt_net [mgmt_net 172.30.10.0/24]
    V[backup-vault]
  end
  subgraph corp_net [corp_net 172.30.20.0/24]
    D[ws-dev-01]
    F[ws-fin-01]
    S[srv-app-01]
  end
  subgraph dmz_iot [dmz_iot 172.30.30.0/24]
    K[kiosk-lobby]
    I[iot-sensor-1]
    C[iot-cam-1]
  end
  HQ --- mgmt_net
  HQ --- corp_net
  HQ --- dmz_iot
````

## IP-plaan ja varad
| Seade | IP | OS | Roll |
|---|---|---|---|
| hq-controller | 172.30.10.10, 172.30.20.10, 172.30.30.10 | Ubuntu 24.04 | halduskeskus, CMDB veeb |
| backup-vault | 172.30.10.20 | Debian 12 | varukoopiad |
| ws-dev-01 | 172.30.20.11 | Ubuntu 24.04 | arendaja tööjaam |
| ws-fin-01 | 172.30.20.12 | Ubuntu 24.04 | raamatupidaja tööjaam |
| srv-app-01 | 172.30.20.20 | Rocky Linux 9 | ärirakendus |
| kiosk-lobby | 172.30.30.11 | Debian 12 | avalik kiosk |
| iot-sensor-1 | 172.30.30.21 | Alpine 3.20 | temperatuuriandur |
| iot-cam-1 | 172.30.30.22 | Debian 12 slim | kaamera |

## Segmenteerimise reeglid
- Igal tsoonil on eraldi Dockeri võrk.
- dmz_iot seadmed ei tohi pääseda corp_net ega mgmt_net võrku, sest avalikud ja IoT-seadmed on kõige kergemini rünnatavad.
- hq-controller on ühendatud kõigi kolme võrguga, et seadmeid hallata.

## Testi tulemused

````text
### IoT -> corp_net (peab ebaõnnestuma)
ping: bad address 'ws-fin-01'
PING 172.30.20.12 (172.30.20.12): 56 data bytes

--- 172.30.20.12 ping statistics ---
2 packets transmitted, 0 packets received, 100% packet loss

### hq-controller -> teised vörgud (peab õnnestuma)
PING ws-fin-01 (172.30.20.12) 56(84) bytes of data.
64 bytes from ws-fin-01.cyberfleet-projekt_corp_net (172.30.20.12): icmp_seq=1 ttl=64 time=0.311 ms
64 bytes from ws-fin-01.cyberfleet-projekt_corp_net (172.30.20.12): icmp_seq=2 ttl=64 time=0.060 ms

--- ws-fin-01 ping statistics ---
2 packets transmitted, 2 received, 0% packet loss, time 1014ms
rtt min/avg/max/mdev = 0.060/0.185/0.311/0.125 ms
PING iot-sensor-1 (172.30.30.21) 56(84) bytes of data.
64 bytes from iot-sensor-1.cyberfleet-projekt_dmz_iot (172.30.30.21): icmp_seq=1 ttl=64 time=0.160 ms
64 bytes from iot-sensor-1.cyberfleet-projekt_dmz_iot (172.30.30.21): icmp_seq=2 ttl=64 time=0.063 ms

--- iot-sensor-1 ping statistics ---
2 packets transmitted, 2 received, 0% packet loss, time 1000ms
rtt min/avg/max/mdev = 0.063/0.111/0.160/0.048 ms

### Ansible ping
ws-dev-01 | SUCCESS => {
ws-fin-01 | SUCCESS => {
kiosk-lobby | SUCCESS => {
iot-sensor-1 | SUCCESS => {
srv-app-01 | SUCCESS => {
backup-vault | SUCCESS => {
iot-cam-1 | SUCCESS => {
```
