# Coffee Ander

Sitio académico de una cafetería ficticia. Incluye Inicio, Nosotros, Catálogo y Contacto. El formulario valida los datos y muestra el resultado de la demostración.

## Abrir en localhost

Desde la carpeta del proyecto, ejecuta:

```sh
python -m http.server 8000
```

Abre http://localhost:8000/ en el navegador. El ZIP ya incluye el catálogo generado. Para actualizarlo:

```sh
python -m pip install -r requirements.txt
python generar_catalogo.py
```

El generador valida `datos.xml` con `catalogo.xsd`. Después, `catalogo.xsl` transforma cada café en una tarjeta y una fila de la tabla. El generador inserta ese resultado en `catalog.template.html` y escribe `catalog.html`. La transformación ocurre al construir el sitio y GitHub Pages sirve el HTML generado.

## Publicar en GitHub Pages

1. Crea un repositorio público y sube los contenidos de esta carpeta, incluida la carpeta oculta `.github`. La rama del flujo es `main`.
2. En el repositorio, abre **Settings → Pages → Build and deployment → Source** y selecciona **GitHub Actions**.
3. Abre **Actions → Publicar Coffee Ander → Run workflow** y elige `main`. Los siguientes cambios en `main` regenerarán y publicarán automáticamente el catálogo.
4. Cuando termine, abre el enlace de Pages que indica el despliegue. Recorre las cuatro páginas en una ventana privada. Confirma que el catálogo muestra seis tarjetas y seis filas, que la imagen de Inicio carga y que el formulario detecta un correo incorrecto.

[Documentación oficial de GitHub Pages](https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site)

## Guion del video de tres minutos

Graba la pantalla con la cámara activa. Coloca tu rostro en una esquina que deje visible la navegación y comprueba que se oye tu voz. Abre primero el sitio publicado y prepara pestañas con los archivos fuente.

| Tiempo | En pantalla | Qué puedes explicar |
| --- | --- | --- |
| 0:00–0:20 | Inicio en GitHub Pages y URL visible | «Hola, soy [tu nombre]. Presento Coffee Ander, un sitio académico sobre una cafetería dominicana ficticia. Su menú conecta Inicio, Nosotros, Catálogo y Contacto». |
| 0:20–0:50 | Inicio → Nosotros | Muestra el enlace hacia el catálogo y describe qué información encuentra el visitante en Nosotros. |
| 0:50–1:30 | Catálogo publicado | Recorre las tarjetas. Compara dos tuestes y muestra la tabla con el origen, las notas y el precio. |
| 1:30–2:15 | Archivos fuente y regreso al catálogo | Señala un registro en el XML, la regla de seis registros en el XSD y el bucle `xsl:for-each` de la transformación. Explica que GitHub Actions ejecuta el generador cada vez que se actualiza `main`. |
| 2:15–2:45 | Contacto | Intenta validar con correo inválido. Corrígelo, escribe un mensaje válido y muestra la confirmación de la demostración. |
| 2:45–3:00 | Regreso a Inicio | Muestra que puedes volver al inicio desde el menú y cierra la presentación. |

Sube el video a Drive u otro servicio. Habilita la visualización para cualquier persona con el enlace y pruébalo en incógnito. Añade al PDF la URL de Pages, el enlace del video y las capturas tomadas en la URL pública.
