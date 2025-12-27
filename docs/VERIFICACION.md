# Verificación (end-to-end)

Objetivo: comprobar que **TODO** hace ping y traceroute limpio entre extremos.

## En cada router
```bash
vtysh -c "show ip route"
vtysh -c "show running-config"
vtysh -c "show ip rip"
vtysh -c "show ip eigrp neighbors"
```

## Pruebas recomendadas (mínimo)
### Desde el borde hacia los servidores
```bash
ping -c3 4.0.0.10
ping -c3 10.0.0.10
traceroute 4.0.0.10
traceroute 10.0.0.10
```

### Validación de retorno
Desde los WebServers/PCs hacia el origen:
```bash
ping -c3 <IP_ORIGEN>
traceroute <IP_ORIGEN>
```

## Criterio de “OK”
- Ping estable (0% pérdida o mínima).
- Traceroute no se queda congelado en el router frontera.
- Tablas de rutas incluyen redes remotas (RIP/EIGRP) y se ven en ambos lados del puente.
