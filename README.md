> ## ⚠️ AVISO DEL AUTOR
>
> Soy cxnfu, el autor de este mod. Subo esta actualización para corregir un error importante: las tablas de botín apuntaban a un módulo equivocado y los ítems del mod **no aparecían en el juego**. Ya quedó corregido.
>
> Dejo claro lo que todavía falta, para que nadie se lleve una sorpresa:
>
- **Las texturas de los Ã­tems ya estÃ¡n incluidas.** Las 76 texturas que referencia el mod ya estÃ¡n terminadas y dentro del repositorio.
> - **El mod sigue en pruebas.** Todavía no está probado al 100% dentro del juego; lo estoy puliendo con ayuda de pruebas reales.
> - Si encuentras un error, repórtalo en los *issues* de este repositorio y lo reviso.
>
> Gracias por probarlo. — cxnfu

---

## Registro de errores (logs)

El mod guarda un registro de sus errores para poder revisarlos y corregirlos:

- Archivo **`weedmod_cxnfu_errors.log`** en tu carpeta `Zomboid` (ejemplo: `C:\Users\TuUsuario\Zomboid\weedmod_cxnfu_errors.log`).
- Los mismos errores aparecen en la consola del juego (`console.txt`) con la etiqueta `[WeedMod_cxnfu][ERROR]`.

Si el mod te marca un error, adjunta ese archivo `weedmod_cxnfu_errors.log` en los *issues* de este repositorio y lo reviso.

# Weed Mod cxnfu

Mod completo de cannabis para **Project Zomboid Build 41 y 42**. Compatible con **ZombieBuddy** y **PointView**.

> **Autor:** cxnfu  |  **Versión:** 1.0.0  |  **Game:** 41.78.16 - 42.99.99

---

## 🌿 Características Principales

### 🌱 Cultivo Realista
- **Semillas de Cannabis** — Siembra en primavera, cosecha en otoño (ciclo 14 días)
- **Equipo indoor**: Carpa de cultivo, lámparas LED, ventiladores, macetas de tela
- **Nutrición**: Nutrientes veg/flor, pH Up/Down, medidores
- **Fotoperiodo realista**: Vegetativo 18/6 → Floración 12/12

### 🌾 Cosecha y Procesamiento
- **Cogollo Húmedo** → **Secadero (48h)** → **Cogollo Seco**
- **Grinder 4 partes** con recolección automática de kief
- **Tijeras de manicurar** curvas para trimming profesional

### 🔬 Concentrados
| Tipo | Método | Notas |
|------|--------|-------|
| **Hachís (Bubble Hash)** | Hielo/agua | Sin solventes, calidad full-melt |
| **Rosin** | Prensa neumática 2000psi | Solventless, terpenos intactos |
| **Shatter** | Extracción butano (BHO) | ⚠️ Peligroso, solo expertos |

### 🚬 Fumables — Efectos Inmediatos

| Ítem | Estrés | Hambre | Dolor | Duración |
|------|--------|--------|-------|----------|
| Porro | -30% | +8 | -15 | 60s |
| Blunt | -40% | +12 | -20 | 90s |
| Spliff | -25% | +6 | -10 | 70s |
| **Bong** | **-50%** | **+15** | **-30** | 30s |
| Pipeta | -35% | +10 | -18 | 25s |
| Vaporizador | -45% | +12 | -25 | 20s |
| Hachís | -55% | +20 | -40 | 40s |
| Rosin | -60% | +25 | -45 | 20s |
| **Shatter** | **-65%** | **+30** | **-50** | 15s |

### 🍪 Comestibles — Efecto Retardado (1-2h) + Duración 4-6h
- **Brownie** — -30% estrés, +25 hambre, -35 dolor (350 cal)
- **Galleta** — -15% estrés, +12 hambre, -18 dolor (150 cal)
- **Gomita 10mg** — -8% estrés, +2 hambre, -10 dolor (microdosis)
- **Mantequilla** — Base cocina (14g/500g mantequilla)
- **Aceite** — Versátil: cocina, sublingual, tópico
- **Té** — Relajante, mejora calidad de sueño

### 🛠️ Equipo Especializado
- **Secadero 6 niveles** — Capacidad 50 cogollos simultáneos
- **Prensa rosin neumática** — Control de presión y temperatura
- **Frascos herméticos** + **Báscula 0.01g** + Encendedores + Ceniceros

### 📦 Loot Integrado
Tablas de botín personalizadas para:
`KitchenCounter`, `LivingRoomShelf`, `BedroomDresser`, `BathroomCabinet`, `OfficeDesk`, `GarageStorage`, `PharmacyShelf`, `ConvenienceStore`, `RestaurantKitchen`, `GasStation`, `PawnShop`, **`Dispensary`**, **`ZombieBuddyPointView`**, zombies, vehículos.

### ⚖️ Sistema de Tolerancia
Los efectos disminuyen con uso frecuente. Se recupera progresivamente con abstinencia.

---

## 📥 Instalación
```bash
# 1. Crea la carpeta del mod dentro de Mods
mkdir -p ~/Zomboid/Mods/weedmod_cxnfu/

# 2. Copia DENTRO de esa carpeta el contenido de este repositorio
#    (la carpeta media/ y los archivos mod.info, icon.png y poster.png)
cp -r media mod.info icon.png poster.png ~/Zomboid/Mods/weedmod_cxnfu/

# Debe quedar así: ~/Zomboid/Mods/weedmod_cxnfu/mod.info junto a media/

# 3. Activa el mod en el menú Mods del juego
# 4. Nueva partida o carga existente (compatible con saves)
```

---

## 🔧 Compatibilidad
| Plataforma | Estado |
|------------|--------|
| **Build 41.78+** | ✅ Completo |
| **Build 42.x** | ✅ Completo |
| **ZombieBuddy** | ✅ Loot extendido auto |
| **PointView** | ✅ Loot extendido auto |
| **Multiplayer** | ✅ Server + Client |
| **Dependencias** | ❌ Ninguna obligatoria |

---

## 📁 Estructura del Mod
```
├── mod.info           # Metadatos PZ
├── poster.png         # Imagen Steam Workshop
├── icon.png           # Icono del mod
├── media/
│   ├── lua/           # Scripts servidor/cliente
│   ├── scripts/       # Items, recetas, distribuciones
│   ├── textures/      # Sprites, UI, iconos
│   └── models/        # Modelos 3D (opcional)
└── README.md          # Este archivo
```

---

## ⚙️ Configuración (Sandbox / Server)
Opciones en `SandboxVars` o `servertest.ini`:
```ini
WeedMod_ToleranceEnabled = true
WeedMod_YieldMultiplier = 1.0
WeedMod_LootMultiplier = 1.0
WeedMod_ConcentratesEnabled = true
```

---

## 📸 Capturas
![Poster](poster.png)
![Icon](icon.png)

---

## 🐛 Problemas Conocidos
- Shatter requiere ventilación adecuada (riesgo explosión en interiores)
- Tolerancia no persiste entre reinicios de servidor dedicado (WIP)

---

## 📜 Licencia
**Uso personal y servidores privados.**  
No redistribuir, subir a Steam Workshop ni modificar sin permiso explícito de **cxnfu**.

---
*Project Zomboid © The Indie Stone — Este mod es contenido de fans, no afiliado oficialmente.*