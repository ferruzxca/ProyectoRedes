# Troubleshooting

## FRR no “carga” lo guardado
En Debian:
```bash
sudo ls -lah /etc/frr/frr.conf
sudo chown frr:frr /etc/frr/frr.conf
sudo chmod 640 /etc/frr/frr.conf
sudo systemctl restart frr
vtysh -c "show running-config"
```

## vtysh guarda pero al reiniciar no aparece
- Confirma que el servicio que inicia es `frr` y no otro.
- Confirma que tu config real está en `/etc/frr/frr.conf`.
- Revisa que `daemons` tenga habilitado lo que usas.

## RIP: comandos no soportados
Algunas variantes de IOS no aplican igual en FRR.
- Si ves “Unknown command”, elimina ese comando o usa el equivalente FRR.

## Ping se queda en un salto (ej. 192.168.0.22)
Casi siempre:
- falta redistribución en el router puente, o
- falta anuncio `network` correcto en RIP/EIGRP, o
- falta ruta de retorno, o
- máscara incorrecta.

## iptables: command not found
En Debian 12:
```bash
sudo apt update
sudo apt install -y iptables iptables-persistent
iptables --version
```
