# 🛠️ Network Diagnostic Tool (https://nw-tool.netlify.app)

**Network Diagnostic Tool** es una herramienta automatizada desarrollada en script CMD que permite ejecutar pruebas de red comunes para distintas campañas de forma rápida y organizada. Su objetivo es reducir los tiempos de diagnóstico en eventos críticos y estandarizar la recolección de información técnica.

## 📌 Objetivo

Desarrollar e implementar una herramienta de diagnóstico automatizado para reducir los tiempos de respuesta durante eventos críticos en múltiples campañas, facilitando la generación de registros técnicos de red.

---

## 📁 Contenido del Repositorio

- `Network Diagnostic Tool.bat`: script principal listo para ejecutar.
- `README.md`: este documento.
- `guia_de_uso.pdf` _(opcional)_: versión en PDF con instrucciones.

---

## ⚙️ Requisitos del sistema

- Windows 10 o superior (compatible con Windows 11 24H2 / 25H2)
- Acceso a CMD (no requiere permisos de administrador)
- Conexión a red

---

## 🚀 Uso de la herramienta

1. **Ejecutar el script**

   - Haz doble clic sobre `Network Diagnostic Tool.bat`.

2. **Seleccionar campaña**

   - Elige una campaña del menú (por número).
     ![git placeholder](/images/tool_menu_1.png)

3. **Elegir destino**

   - Selecciona el sitio o herramienta que deseas diagnosticar.
     ![git placeholder](/images/tool_menu_2.png)

4. **Ejecutar diagnóstico**

   - El script ejecutará automáticamente los siguientes comandos:
     - `ipconfig /all`
     - `ping [url]`
     - `tracert -h 15 [url]`
     - `nslookup [url]`

5. **Resultados**
   - Los resultados se guardarán automáticamente en un archivo `.txt` en el escritorio.
   - Se mostrará la ruta exacta del archivo y se abrirá en el bloc de notas.

---

## 📂 Ejemplo de ubicación del log

- **_C:\Users\usuario\Desktop\logs_google_com_\<fecha\>.txt_**

![git placeholder](/images/tool_patch.png)

---

## ✏️ Cómo agregar o quitar campañas

Toda la configuración de campañas y destinos vive en la sección **CONFIG** al inicio del archivo `Network Diagnostic Tool.bat`. Es la **única parte que necesitas editar**.

```bat
set "CAMPAIGN_COUNT=7"          <- total de campañas (actualiza este número)

set "CAMP_1_NAME=Campaign 1"    <- nombre que aparece en el menú
set "CAMP_1_LINKS=google.com cloudflare.com"   <- URLs separadas por espacio
```

**Agregar una campaña:**
1. Copia un bloque `CAMP_<n>_NAME` / `CAMP_<n>_LINKS` existente.
2. Cambia el número al siguiente disponible (p. ej. `CAMP_8_NAME`).
3. Sube `CAMPAIGN_COUNT` en 1.

**Quitar una campaña:**
1. Borra el bloque correspondiente.
2. Baja `CAMPAIGN_COUNT` en 1.
3. Si quedaron huecos en la numeración, renumera los bloques restantes.

Los menús del script se generan automáticamente a partir de estos valores; no es necesario modificar ninguna otra parte del archivo.
