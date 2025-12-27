# ProyectoRedes (FRR + RIP v2 + EIGRP + Redistribución)

Laboratorio de enrutamiento escalable usando **Debian 12 + FRRouting (FRR) 8.4.4**, con zonas de enrutamiento mixtas (**RIP v2** y **EIGRP**) y **redistribución** entre dominios para lograr **conectividad extremo a extremo** (PCs/Android ↔ WebServers).

Este repo está pensado para:
- Replicar el laboratorio rápido en VirtualBox/VMware.
- Estandarizar instalación, carga de configs y pruebas.
- Documentar topología, plan de direccionamiento, validación y troubleshooting.

---

## Requisitos

### Host (tu Mac/PC)
- VirtualBox o VMware Fusion/Workstation/Player.
- 20–50 GB libres (depende del número de VMs).
- Recomendado: 256–768 MB RAM por router (consola) y 512–1024 MB por servidores/PCs.

### VMs
- Debian 12 (netinst/minimal) por router (R0..Rn).
- FRR 8.4.4.
- 2–6 NICs por router (según topología).
- 1 NIC de **gestión** (Host-Only) opcional para SSH/traspaso de archivos.

---

## Estructura del repositorio

```
ProyectoRedes/
├─ docs/
│  ├─ TOPOLOGIA.md
│  ├─ PLAN-IP.md
│  ├─ VERIFICACION.md
│  └─ TROUBLESHOOTING.md
├─ configs/
│  └─ frr/
│     ├─ R0/frr.conf
│     ├─ R1/frr.conf
│     └─ ...
├─ scripts/
│  ├─ install_frr_debian12.sh
│  ├─ enable_daemons.sh
│  ├─ push_config.sh
│  └─ verify_basic.sh
├─ assets/
│  └─ (diagramas, capturas, etc.)
├─ LICENSE
├─ .gitignore
└─ README.md
```

---

## Quick start (mínimo para levantar todo)

### 1) Instalar FRR en cada router (Debian 12)
En cada VM router (R0, R1, ...):

```bash
sudo bash scripts/install_frr_debian12.sh
```

### 2) Habilitar daemons según lo que use cada router
RIP/EIGRP/Redistribución requieren que el daemon exista y esté habilitado.

```bash
sudo bash scripts/enable_daemons.sh rip eigrp
sudo systemctl restart frr
```

> Si un router solo usa RIP, ejecuta: `sudo bash scripts/enable_daemons.sh rip`  
> Si un router solo usa EIGRP, ejecuta: `sudo bash scripts/enable_daemons.sh eigrp`

### 3) Cargar configuración (frr.conf) y aplicar
1. Copia tus archivos `configs/frr/R*/frr.conf` al repo.
2. En el router destino:

```bash
sudo bash scripts/push_config.sh R7
```

El script copia a `/etc/frr/frr.conf`, ajusta permisos y reinicia FRR.

### 4) Validar conectividad
En routers/hosts:

```bash
bash scripts/verify_basic.sh
```

Para validación completa usa `docs/VERIFICACION.md`.

---

## Cómo llenar tus configs

- Cada router debe tener su `configs/frr/RX/frr.conf`.
- Estos archivos se aplican tal cual a `/etc/frr/frr.conf`.
- Siempre que cambies algo en vtysh, guarda con:

```bash
vtysh -c "write memory"
```

---

## Checklist de entrega (GitHub)
- [ ] `docs/PLAN-IP.md` completo (todas las redes, máscaras y gateways)
- [ ] `docs/TOPOLOGIA.md` completo (enlaces, zonas RIP/EIGRP, redistribución)
- [ ] `configs/frr/R*/frr.conf` para cada router
- [ ] Evidencias: capturas o salidas en `assets/` (pings y traceroutes)
- [ ] `docs/VERIFICACION.md` con resultados reales

---

## Notas prácticas
- Si algo “no carga” al reiniciar: revisa `docs/TROUBLESHOOTING.md` (permisos, daemons, servicios).
- Evita autoconfiguraciones raras: desactiva `auto-summary` en RIP v2 cuando aplique.
- Si tu traceroute se queda en un salto “frontera”, casi siempre es:
  - falta redistribución en el router puente, o
  - falta ruta de retorno, o
  - red mal declarada en `network`/interfaces.

---

## Licencia
MIT (ver `LICENSE`).
