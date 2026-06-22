
```text 
      _       _             ____ _ _   
     | | ___ | |__   __ _  / ___(_) |_ 
  _  | |/ _ \| '_ \ / _` || |  _| | __|
 | |_| | (_) | | | | (_| || |_| | | |_ 
  \___/ \___/|_| |_|\__,_| \____|_|\__|

```


# JohaGit 🚀

**JohaGit** es una interfaz de línea de comandos (CLI) interactiva construida sobre PowerShell. Está diseñada específicamente para desarrolladores que buscan optimizar su flujo de trabajo con Git, automatizando las tareas repetitivas y eliminando la necesidad de recordar comandos complejos o recurrir a pesadas interfaces gráficas (GUI).

Con **JohaGit**, gestiono mis repositorios de forma rápida, visual y puramente con el teclado.

---

## ✨ Características Principales (Versión 1.0 - MVP)

* **Logotipo Centralizado en ASCII:** Una interfaz limpia que se adapta dinámicamente al ancho de mi terminal.
* **Navegación Interactive (Zero Mouse):** Control absoluto del menú utilizando las flechas del teclado (`↑` / `↓`) y `Enter`.
* **Dashboard en Tiempo Real:** Muestra dinámicamente el directorio actual, la rama activa, la URL del repositorio remoto vinculado y la cantidad exacta de archivos modificados pendientes.
* **Clonación Inmediata:** Permite clonar cualquier repositorio público de GitHub directamente desde el menú, sin importar si estoy dentro o fuera de un proyecto Git.
* **Flujo Automatizado:**
    * Inicialización de repositorios (`git init`).
    * Indexación completa de archivos (`git add .`).
    * Creación de confirmaciones con mensajes personalizados (`git commit -m`).
    * Vinculación y actualización de repositorios remotos (`git remote add origin`).
    * Publicación directa a GitHub (`git push`).
    * Forzado de la estructura estándar de ramas a `main`.

---

## 🛠️ ¿Cómo ejecutar JohaGit?

Para correr el entorno interactivo en mi terminal, ejecuto el siguiente comando en la ruta de mi proyecto:

```powershell
.\JohaGit.ps1