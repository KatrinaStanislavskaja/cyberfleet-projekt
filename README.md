# CyberFleet 2026

Autorid: Katrina Stanislavskaja,Diana Neidla,Henri Undrits

## Käivitamine
````bash
docker compose up -d --build
bash setup_keys.sh
docker compose exec hq-controller ansible all -i hosts.ini -m ping
````

## Võrgu isolatsiooni test (mõlemad peavad ebaõnnestuma)
````bash
docker exec iot-sensor-1 ping -c 2 ws-fin-01
docker exec iot-sensor-1 ping -c 2 172.30.20.12
````
