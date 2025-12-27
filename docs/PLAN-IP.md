# Plan de direccionamiento (IP Plan)

Rellena con tu plan final. Esto evita el “¿por qué no hay ruta de retorno?” eterno.

## Backbone / enlaces p2p
| Red | Máscara | Uso |
|---|---|---|
| 192.168.0.0/30 | 255.255.255.252 | Enlace R?-R? |
| 192.168.0.4/30 | 255.255.255.252 | Enlace R?-R? |
| ... | ... | ... |

## LANs
| LAN | Máscara | Gateway | Notas |
|---|---|---|---|
| 4.0.0.0/28 | 255.255.255.240 | 4.0.0.1 | Segmento Android/PCs |
| 10.0.0.0/28 | 255.255.255.240 | 10.0.0.1 | Segmento WebServer |

## Reglas de oro
- Cada LAN necesita gateway correcto y rutas de retorno.
- No mezclar máscaras “a ojo”. Documenta /28, /30, etc.
- Si usas sumarización, documenta dónde y por qué.
