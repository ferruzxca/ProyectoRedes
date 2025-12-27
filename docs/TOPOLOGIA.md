# Topología

Completa esta sección con tu diagrama real.

## Zonas
- Zona RIP (amarilla): R?–R? (RIP v2)
- Zona EIGRP (verde): R?–R? (EIGRP AS ?)
- Router puente (redistribución): R? (RIP ↔ EIGRP)

## Enlaces (plantilla)
| Enlace | Router A (IF/IP) | Router B (IF/IP) | Red / Máscara |
|---|---|---|---|
| A-B | R? enp? / ?.?.?.? | R? enp? / ?.?.?.? | ?.?.?.?/? |

## LANs/Servidores
| Segmento | Gateway | Hosts |
|---|---|---|
| 4.0.0.0/?? | 4.0.0.? | WebServer 4.0.0.10, Android/PCs |
| 10.0.0.0/?? | 10.0.0.? | WebServer 10.0.0.10 |

## Redistribución (resumen)
- En el router puente, redistribuir rutas aprendidas por RIP hacia EIGRP y viceversa.
- Validar con `show ip route` y traceroutes bidireccionales.
