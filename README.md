# Landing Sorteo VIDA

Landing page oficial del **Sorteo VIDA** (orden de compra valor **$3.000** en tu comercio de confianza) con el look & feel de `www.vida.com.uy`, integrada en tiempo real con Google Sheets y lista para **GitHub Pages**.

- **Repositorio GitHub:** https://github.com/josemage16/Landing_Sorteos_BV_v2
- **Google Sheet de sorteo (`locales`, `fechas`, `datos`):** https://docs.google.com/spreadsheets/d/1tGOVBhMYDaa232YfXEDzJFldD2feLKQz5T7ArZ1ZMQA/edit?usp=drivesdk
- **Google Sheet de sponsors (`Codigo sorteo` → `Logo`):** https://docs.google.com/spreadsheets/d/1gTS4uFBAeCToLQKfv0WY6g_G9tOfNdWeU8Nm33s7rCA/edit?usp=sharing

## Logo Dinámico de Sponsors por URL

El logo del comercio sponsor se muestra automáticamente en la **parte superior central** de la página según el código enviado en la URL, leyendo en vivo las columnas **`Codigo sorteo`** y **`Logo`** de la planilla de sponsors (incluyendo enlaces compartidos de Google Drive).

Ejemplos de uso:
- `https://josemage16.github.io/Landing_Sorteos_BV_v2/?codigo=106`
- `https://josemage16.github.io/Landing_Sorteos_BV_v2/?code=107`
- `https://josemage16.github.io/Landing_Sorteos_BV_v2/?108`

Si la URL no incluye código (o el código no existe en la planilla), el bloque superior del sponsor permanece oculto automáticamente.

## Integración con Google Sheets

| Hoja | Función | Estado |
| --- | --- | --- |
| `locales` | Alimenta dinámicamente el desplegable **Local** del formulario. | **Activo automáticamente** en vivo desde Google Sheets. |
| `fechas` | Alimenta dinámicamente la **cuenta regresiva** hasta el próximo sorteo. | **Activo automáticamente** en vivo desde Google Sheets. |
| `datos` | Guarda **Timestamp, Local, Nombre y Celular** de cada participante. | Requiere desplegar `google-apps-script.js` y pegar la URL `/exec` en `config.js`. |

## Cómo activar el guardado en la hoja `datos` (3 minutos)

1. Abrí tu planilla: https://docs.google.com/spreadsheets/d/1tGOVBhMYDaa232YfXEDzJFldD2feLKQz5T7ArZ1ZMQA/edit?usp=drivesdk
2. Andá a **Extensiones > Apps Script**.
3. Borrá el código por defecto en `Código.gs` y pegá todo el contenido de `google-apps-script.js`.
4. Guardá (`Ctrl+S`).
5. Hacé clic en **Implementar > Nueva implementación** → Tipo: **Aplicación web**:
   - **Ejecutar como:** `Yo`
   - **Quién tiene acceso:** `Cualquier usuario (Anyone)`
6. Autorizá los permisos y copiá la **URL de la aplicación web** (termina en `/exec`).
7. Pegá esa URL en `WEBHOOK_URL` dentro de `config.js` y ejecutá `push.bat` para sincronizar con GitHub.

## Publicar en GitHub Pages

1. Entrá a https://github.com/josemage16/Landing_Sorteos_BV_v2/settings/pages
2. En **Source**, seleccioná **Deploy from a branch** → rama `main` → `/ (root)` → **Save**.
3. La landing quedará online en `https://josemage16.github.io/Landing_Sorteos_BV_v2/`.
