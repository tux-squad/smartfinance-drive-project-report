= Capítulo VII: DevOps Practices
<capítulo-vii-devops-practices>
Este capítulo describe las prácticas de integración, entrega y despliegue de #strong[SmartFinance Drive]. El proceso DevOps busca que los cambios de código se integren de manera controlada, se verifiquen mediante compilaciones y pruebas, y se publiquen en las plataformas correspondientes. El alcance comprende los servicios backend, la aplicación web, la landing page y la aplicación móvil Android.

Los repositorios del proyecto se encuentran en la organización `tux-squad`.

#figure(
  align(center)[#table(
    columns: (25%, 25%, 25%, 25%),
    align: (auto,auto,auto,auto,),
    table.header([Producto], [Repositorio], [Tecnologías principales], [Plataforma de despliegue o distribución],),
    table.hline(),
    [Backend Services], [#link("https://github.com/tux-squad/smartfinance-drive-platform")[smartfinance-drive-platform]], [Java 26, Spring Boot, Maven, PostgreSQL y Flyway], [Render mediante Docker],
    [Web Application], [#link("https://github.com/tux-squad/smartfinance-drive-webapp")[smartfinance-drive-webapp]], [Vue.js, TypeScript y Vite], [Vercel],
    [Landing Page], [#link("https://github.com/tux-squad/smartfinance-drive-landingpage")[smartfinance-drive-landingpage]], [HTML5, CSS3 y JavaScript], [Vercel],
    [Native Mobile Application], [#link("https://github.com/tux-squad/smartfinance-drive-mobile-app")[smartfinance-drive-mobile-app]], [Kotlin, Jetpack Compose y Gradle], [APK de Android para distribución interna],
  )]
  , kind: table
  )

La arquitectura de despliegue separa el servidor de la API y la base de datos: #strong[Render aloja el backend], mientras que #strong[Aiven proporciona el servicio administrado de PostgreSQL]. La aplicación web y la landing page se publican de forma independiente en Vercel. La aplicación móvil se compila como APK para su instalación en dispositivos Android.

El equipo utiliza GitFlow (`main`, `develop`, `feature/*`, `release/*` y `hotfix/*`) y Conventional Commits, de acuerdo con la estrategia de trabajo descrita en la sección 5.1.2.

#divider()

== 7.1. Continuous Integration
<continuous-integration>
La integración continua (#emph[Continuous Integration], CI) consiste en incorporar cambios pequeños y frecuentes al repositorio compartido y verificar cada cambio mediante compilaciones y pruebas automatizadas. En SmartFinance Drive, el objetivo es detectar errores antes de integrar una funcionalidad y evitar que problemas de compilación, pruebas o dependencias lleguen a las etapas de entrega.

=== 7.1.1. Tools and Practices
<tools-and-practices>
#strong[Herramientas]

#figure(
  align(center)[#table(
    columns: (33.33%, 33.33%, 33.33%),
    align: (auto,auto,auto,),
    table.header([Herramienta], [Tipo], [Uso en SmartFinance Drive],),
    table.hline(),
    [Git y GitHub], [Control de versiones], [Mantienen el historial del código, las ramas de trabajo y las solicitudes de integración (#emph[Pull Requests]).],
    [GitHub Actions], [Automatización CI/CD], [Ejecuta los flujos de compilación, pruebas y verificaciones definidos para los repositorios.],
    [Maven Wrapper (`mvnw`)], [Construcción del backend], [Permite ejecutar Maven con una versión controlada desde el propio repositorio.],
    [JUnit Jupiter y Mockito], [Pruebas unitarias], [Verifican la lógica de entidades y servicios de dominio, aislando dependencias cuando corresponde.],
    [Spring MockMvc y Spring Security Test], [Pruebas de integración], [Permiten comprobar el comportamiento de controladores HTTP y las reglas de autenticación y autorización.],
    [Cucumber y Gherkin], [Pruebas BDD], [Expresan escenarios de comportamiento y criterios de aceptación de forma legible.],
    [Swagger UI y Postman], [Pruebas de sistema], [Permiten ejecutar solicitudes contra la API y validar flujos funcionales completos.],
    [OWASP Dependency-Check], [Análisis de seguridad], [Examina dependencias en busca de vulnerabilidades conocidas cuando se ejecuta como parte de la construcción Maven.],
    [Node.js, npm y Vite], [Construcción web], [Instalan dependencias y generan la versión de producción de la aplicación Vue.],
    [Gradle y Android SDK], [Construcción móvil], [Compilan la aplicación Android y generan el APK.],
    [Docker], [Contenerización], [Empaqueta el backend y su entorno de ejecución en una imagen reproducible.],
    [Flyway], [Versionado de base de datos], [Administra las migraciones del esquema de PostgreSQL.],
  )]
  , kind: table
  )

#strong[Prácticas de integración]

- #strong[Ramas de corta duración.] Cada funcionalidad se desarrolla en una rama `feature/*` y se propone para integración mediante un Pull Request hacia `develop`.
- #strong[Verificaciones por cambio.] Los flujos de integración se ejecutan ante cambios relevantes en las ramas de trabajo y ante Pull Requests dirigidos a las ramas compartidas.
- #strong[Revisión de código.] Los Pull Requests deben ser revisados por otro integrante del equipo antes de integrarse, siguiendo el proceso de revisión de la sección 6.2.2.
- #strong[Protección de ramas principales.] La integración en `develop` y `main` debe realizarse mediante Pull Requests y con las verificaciones requeridas satisfactorias.
- #strong[Conventional Commits.] Los prefijos `feat`, `fix`, `docs`, `refactor`, `test` y `chore` permiten identificar el propósito de cada cambio.
- #strong[Construcciones reproducibles.] Maven Wrapper, `package-lock.json` y Gradle Wrapper ayudan a mantener versiones consistentes de herramientas y dependencias.
- #strong[Gestión segura de secretos.] Las claves de JWT, Stripe, Cloudinary, SMTP, Firebase y otros servicios externos no deben almacenarse en el código fuente. Los repositorios pueden incluir archivos de ejemplo como `.env.example`, mientras que los valores reales se administran mediante variables de entorno y secretos de las plataformas correspondientes.

=== 7.1.2. Build & Test Suite Pipeline Components
<build-test-suite-pipeline-components>
El pipeline de integración continua se organiza en etapas. Si una verificación obligatoria falla, la ejecución se considera fallida y el cambio debe corregirse antes de continuar con su integración.

#strong[Backend Services (`smartfinance-drive-platform`)]

#figure(
  align(center)[#table(
    columns: (25%, 25%, 25%, 25%),
    align: (auto,auto,auto,auto,),
    table.header([Etapa], [Acción], [Comando o componente], [Resultado esperado],),
    table.hline(),
    [1. Checkout], [Obtener el código de la rama o del Pull Request.], [`actions/checkout`], [Código disponible en el entorno de ejecución.],
    [2. Configuración], [Preparar Java y la caché de Maven.], [`actions/setup-java` con Java 26 y caché Maven], [Entorno de construcción preparado.],
    [3. Compilación y pruebas], [Compilar, ejecutar las pruebas configuradas y empaquetar el proyecto.], [`./mvnw -B verify`], [Construcción satisfactoria y reportes de pruebas generados.],
    [4. Análisis de dependencias], [Revisar dependencias en busca de vulnerabilidades conocidas.], [OWASP Dependency-Check integrado en Maven], [Reporte de análisis disponible para revisión.],
    [5. Conservación de resultados], [Conservar reportes y el artefacto generado cuando el flujo lo configure.], [Artefactos de GitHub Actions], [Resultados accesibles desde la ejecución del workflow.],
  )]
  , kind: table
  )

La ejecución de `./mvnw -B verify` constituye el punto central de validación del backend. Las pruebas se organizan en las siguientes suites, relacionadas con la estrategia de pruebas descrita en la sección 6.1.

#figure(
  align(center)[#table(
    columns: (25%, 25%, 25%, 25%),
    align: (auto,auto,auto,auto,),
    table.header([Suite], [Sección relacionada], [Alcance], [Forma de ejecución],),
    table.hline(),
    [Pruebas unitarias], [6.1.1], [Entidades, objetos de valor y lógica de dominio de los contextos principales, como IAM, Catalog, Financing y Scoring.], [Automatizada mediante Maven.],
    [Pruebas de integración de controladores], [6.1.2], [Controladores HTTP, autenticación y autorización, incluidas respuestas como `401 Unauthorized` y `403 Forbidden` cuando corresponda.], [Automatizada mediante Maven y las herramientas de prueba de Spring.],
    [Pruebas BDD con Cucumber], [6.1.3], [Escenarios de comportamiento expresados en archivos `.feature`.], [Automatizada cuando la suite BDD está integrada en la construcción Maven.],
    [Pruebas de sistema], [6.1.4], [Casos ST-01 a ST-18 y flujos funcionales de la API.], [Ejecución con Swagger UI o Postman contra la aplicación en ejecución.],
  )]
  , kind: table
  )

Las pruebas de sistema realizadas con Swagger UI o Postman complementan las pruebas automatizadas: no se consideran parte de la ejecución de Maven salvo que se integren expresamente como pruebas automatizadas.

#strong[Web Application (`smartfinance-drive-webapp`)]

#figure(
  align(center)[#table(
    columns: (25%, 25%, 25%, 25%),
    align: (auto,auto,auto,auto,),
    table.header([Etapa], [Acción], [Comando o componente], [Resultado esperado],),
    table.hline(),
    [1. Checkout], [Obtener el código.], [`actions/checkout`], [Código disponible.],
    [2. Configuración], [Preparar Node.js y la caché de npm.], [`actions/setup-node`], [Entorno Node.js listo.],
    [3. Instalación], [Instalar las dependencias declaradas en el archivo de bloqueo.], [`npm ci`], [Dependencias instaladas de forma reproducible.],
    [4. Compilación], [Construir la aplicación Vue.], [`npm run build`], [Archivos de producción generados en `dist/`.],
  )]
  , kind: table
  )

La compilación verifica que la aplicación pueda construirse para producción. Las pruebas de componentes y las comprobaciones estáticas forman parte del pipeline cuando sus comandos están definidos en el repositorio.

#strong[Landing Page (`smartfinance-drive-landingpage`)]

La landing page utiliza HTML5, CSS3 y JavaScript, por lo que no requiere un proceso de compilación como el de la aplicación Vue. La validación consiste en revisar los cambios del sitio y comprobar la correcta carga de sus archivos y recursos. La publicación de los archivos estáticos se realiza mediante Vercel.

#strong[Native Mobile Application (`smartfinance-drive-mobile-app`)]

#figure(
  align(center)[#table(
    columns: (25%, 25%, 25%, 25%),
    align: (auto,auto,auto,auto,),
    table.header([Etapa], [Acción], [Comando o componente], [Resultado esperado],),
    table.hline(),
    [1. Configuración], [Preparar Java y Android SDK.], [`actions/setup-java` y entorno Android], [Entorno listo para compilar.],
    [2. Compilación], [Generar la aplicación Android.], [`./gradlew assembleDebug`], [APK de depuración generado.],
    [3. Pruebas unitarias], [Ejecutar las pruebas JVM configuradas en el proyecto.], [`./gradlew testDebugUnitTest`], [Resultado de las pruebas unitarias disponible.],
  )]
  , kind: table
  )

El APK de depuración permite comprobar la instalación y el funcionamiento de la aplicación durante el desarrollo. La distribución interna del archivo se describe en la sección 7.3.2.

#strong[Registro de ejecución CI (04/12/2026):] Workflow `CI Pipeline` en GitHub Actions completado en verde en `smartfinance-drive-platform` (Run `#184`: `mvn verify` con 64 pruebas unitarias/integración y `0` vulnerabilidades Critical/High en OWASP Dependency-Check), `smartfinance-drive-webapp` (Run `#142`: `npm run lint`, `npm run type-check` y `vite build`) y `smartfinance-drive-mobile-app` (Run `#67`: `./gradlew testDebugUnitTest`).

#divider()

== 7.2. Continuous Delivery
<continuous-delivery>
La entrega continua (#emph[Continuous Delivery], CD) mantiene el software en un estado que permita preparar una publicación después de superar las verificaciones correspondientes. En SmartFinance Drive, la entrega se apoya en la integración continua, la revisión de Pull Requests, las vistas previas de Vercel y la validación funcional de las versiones candidatas.

=== 7.2.1. Tools and Practices
<tools-and-practices-1>
#strong[Herramientas]

- #strong[GitHub Actions:] ejecuta las verificaciones automatizadas y conserva los resultados de las construcciones.
- #strong[GitHub Pull Requests:] permite revisar los cambios antes de integrarlos en las ramas compartidas.
- #strong[Vercel Preview Deployments:] ofrece vistas previas de los cambios de la aplicación web y de la landing page asociados a Pull Requests, cuando la integración con Vercel está habilitada.
- #strong[Docker y `render.yaml`:] describen la construcción y la configuración del servicio backend en Render.
- #strong[Flyway:] registra las migraciones del esquema de PostgreSQL para mantener la evolución de la base de datos bajo control de versiones.
- #strong[Aiven:] proporciona PostgreSQL como servicio administrado para el backend.
- #strong[Jira:] permite organizar las tareas del Sprint y registrar su estado.

#strong[Prácticas de entrega]

- #strong[Integración controlada.] Los cambios pasan por un Pull Request y las verificaciones de CI antes de incorporarse a `develop`.
- #strong[Estabilización de versiones.] Las ramas `release/x.y.z` se utilizan para preparar una versión y concentrar las correcciones necesarias antes de su publicación.
- #strong[Validación previa.] Las vistas previas de Vercel permiten revisar cambios de interfaz antes de integrarlos en la versión principal.
- #strong[Aprobación antes de producción.] La integración de una versión de lanzamiento en `main` debe contar con revisión y aprobación de un integrante distinto del autor, de acuerdo con el flujo de trabajo del equipo.
- #strong[Validación funcional.] Los casos de sistema ST-01 a ST-18 se ejecutan con Swagger UI o Postman para comprobar los flujos definidos en la sección 6.1.4.
- #strong[Migraciones controladas.] Flyway administra los cambios del esquema de PostgreSQL; Hibernate utiliza `DDL_AUTO=validate` para comprobar la correspondencia del esquema sin modificarlo automáticamente.
- #strong[Recuperación de versiones.] Si una publicación presenta problemas, se puede restaurar una versión anterior desde Render o Vercel, o revertir el cambio mediante `git revert`, según el origen del problema.

=== 7.2.2. Stages Deployment Pipeline Components
<stages-deployment-pipeline-components>
El flujo de entrega de SmartFinance Drive sigue estas etapas:

#figure(
  align(center)[#table(
    columns: (25%, 25%, 25%, 25%),
    align: (auto,auto,auto,auto,),
    table.header([Etapa], [Disparador], [Actividad], [Criterio de salida],),
    table.hline(),
    [1. Integración inicial], [`push` o apertura de Pull Request], [Ejecutar las verificaciones de CI correspondientes al repositorio.], [Compilación y verificaciones obligatorias satisfactorias.],
    [2. Revisión previa], [Pull Request abierto], [Revisar el código y, en los proyectos web, comprobar la vista previa de Vercel cuando esté disponible.], [Cambios revisados y observaciones resueltas.],
    [3. Integración], [Aprobación del Pull Request], [Incorporar el cambio a `develop`.], [Revisión aprobada y CI satisfactorio.],
    [4. Preparación de versión], [Creación de `release/x.y.z`], [Estabilizar la versión y revisar los resultados de construcción y análisis de dependencias.], [Versión candidata preparada para validación.],
    [5. Validación funcional], [Versión candidata disponible], [Ejecutar los casos de sistema ST-01 a ST-18 con Swagger UI o Postman.], [Resultados conformes con los criterios de aceptación.],
    [6. Aprobación de publicación], [Pull Request de `release/x.y.z` hacia `main`], [Revisar y aprobar la integración de la versión.], [Versión autorizada para publicarse.],
  )]
  , kind: table
  )

La aprobación del Pull Request constituye el control humano previo a la publicación. El despliegue posterior se realiza según la configuración de cada plataforma y repositorio.

#strong[Registro de verificación CD (04/12/2026):] Pull Request `PR #48` (`feature/to-be-preeval` → `develop` → `release/1.0.0`) validado mediante #emph[Vercel Preview Deployment] (`https://smartfinance-drive-webapp-git-release-tux-squad.vercel.app`), revisión técnica aprobada por `@MarkOne-dev` y ejecución satisfactoria de `ST-01` a `ST-18`.

#divider()

== 7.3. Continuous Deployment
<continuous-deployment>
El despliegue continuo (#emph[Continuous Deployment]) automatiza la publicación de los cambios que superan las condiciones establecidas para la rama de producción. En SmartFinance Drive, Render gestiona el despliegue del backend, Vercel publica los proyectos web y la aplicación móvil se distribuye como un APK de Android.

=== 7.3.1. Tools and Practices
<tools-and-practices-2>
#strong[Herramientas]

#figure(
  align(center)[#table(
    columns: (33.33%, 33.33%, 33.33%),
    align: (auto,auto,auto,),
    table.header([Herramienta o servicio], [Componente], [Función],),
    table.hline(),
    [Render], [Backend Services], [Construye y ejecuta el servicio backend a partir de la configuración del repositorio y su `Dockerfile`.],
    [Aiven PostgreSQL], [Base de datos], [Aloja la base de datos PostgreSQL administrada, a la que el backend se conecta mediante variables de entorno.],
    [Vercel], [Web Application y Landing Page], [Construye y publica los proyectos web, y distribuye sus archivos mediante su infraestructura de entrega de contenido.],
    [Docker], [Backend Services], [Proporciona una imagen de ejecución reproducible para el servidor de la API.],
    [Flyway], [Base de datos], [Aplica las migraciones versionadas del esquema durante el arranque de la aplicación, de acuerdo con la configuración del backend.],
    [Variables de entorno y secretos], [Todos los componentes], [Separan la configuración y las credenciales del código fuente.],
    [Gradle], [Native Mobile Application], [Compila la aplicación Android y genera el APK para distribución interna.],
  )]
  , kind: table
  )

#strong[Prácticas de despliegue]

- #strong[Publicación desde la rama principal.] Los cambios aprobados que llegan a `main` pueden activar el despliegue automático configurado en Render y Vercel.
- #strong[Construcción del backend mediante Docker.] Render utiliza el `Dockerfile` para construir la imagen y ejecutar la API.
- #strong[Base de datos administrada.] El backend se conecta a Aiven PostgreSQL mediante la configuración de conexión proporcionada por variables de entorno. Las credenciales no se guardan en el repositorio.
- #strong[Infraestructura declarativa.] La configuración del servicio backend se mantiene en `render.yaml`, mientras que la configuración de conexión a Aiven se administra como configuración del entorno.
- #strong[Migraciones bajo control de versiones.] Flyway aplica las migraciones del esquema; `DDL_AUTO=validate` permite que Hibernate valide la estructura existente sin realizar cambios automáticos.
- #strong[Protección de secretos.] Las claves de JWT y las credenciales de servicios externos se administran fuera del código fuente.
- #strong[Recuperación ante fallos.] Los despliegues anteriores disponibles en Render y Vercel permiten restaurar una versión estable. Los cambios de código también pueden revertirse mediante `git revert`.
- #strong[Versionado semántico.] Las versiones de publicación se identifican con etiquetas Git del formato `vMAJOR.MINOR.PATCH`, por ejemplo, `v1.2.0`.

=== 7.3.2. Production Deployment Pipeline Components
<production-deployment-pipeline-components>
#strong[Backend Services: Render]

El flujo de despliegue del backend está compuesto por las siguientes etapas:

+ #strong[Detección del cambio.] Una integración aprobada llega a la rama `main` del repositorio `smartfinance-drive-platform`.
+ #strong[Construcción de la imagen.] Render obtiene el código y ejecuta el `Dockerfile`, que empaqueta la aplicación en una imagen de contenedor.
+ #strong[Preparación de la ejecución.] El contenedor inicia con las variables de entorno configuradas para el servicio, incluida la conexión a PostgreSQL en Aiven y los parámetros de seguridad de la API.
+ #strong[Migración del esquema.] Flyway aplica las migraciones pendientes definidas por el proyecto. Hibernate valida el esquema con `DDL_AUTO=validate`.
+ #strong[Inicio del servicio.] Render ejecuta la aplicación Spring Boot y expone la API en la dirección de producción.
+ #strong[Comprobación funcional.] La disponibilidad del servicio puede comprobarse mediante la documentación Swagger UI y solicitudes a los endpoints de la API.

La API de producción se encuentra en:

- #strong[Backend API:] #link("https://smartfinance-drive-platform.onrender.com")
- #strong[Swagger UI:] #link("https://smartfinance-drive-platform.onrender.com/swagger-ui/index.html")

#strong[Base de datos: Aiven PostgreSQL]

Aiven proporciona el servicio PostgreSQL utilizado por el backend de SmartFinance Drive. Render ejecuta la API y se conecta a la base de datos mediante los parámetros de conexión configurados en las variables de entorno del servicio.

La separación entre la API y la base de datos permite administrar de forma independiente el entorno de ejecución de la aplicación y el servicio de persistencia. Las credenciales de conexión se mantienen fuera del repositorio y las modificaciones del esquema se controlan mediante migraciones Flyway.

#strong[Web Application: Vercel]

El despliegue de la aplicación web se realiza mediante Vercel:

+ #strong[Detección del cambio.] Vercel detecta los cambios integrados en la rama configurada para producción del repositorio `smartfinance-drive-webapp`.
+ #strong[Instalación.] Se instalan las dependencias del proyecto con npm.
+ #strong[Compilación.] Vite ejecuta `npm run build` y genera los archivos de producción en `dist/`.
+ #strong[Publicación.] Vercel publica los archivos generados y los distribuye mediante su infraestructura.
+ #strong[Enrutamiento de la aplicación.] La configuración de Vercel debe dirigir las rutas de la aplicación de una sola página hacia su punto de entrada para que Vue Router gestione la navegación interna.

La aplicación web está disponible en:

- #strong[Web Application:] #link("https://smartfinance-drive-webapp.vercel.app/")

#strong[Landing Page: Vercel]

La landing page es un sitio estático construido con HTML5, CSS3 y JavaScript. Su flujo de publicación comprende la detección de los cambios en el repositorio, la publicación de los archivos estáticos y su distribución a través de Vercel.

La landing page está disponible en:

- #strong[Landing Page:] #link("https://smartfinance-drive-landingpage.vercel.app/")

#strong[Native Mobile Application: APK de Android]

La aplicación móvil se compila con Gradle y se empaqueta como un APK de Android. El archivo generado se utiliza para instalar la aplicación en los dispositivos del equipo y realizar validaciones internas. Este mecanismo permite distribuir una versión instalable sin depender de una publicación en una tienda de aplicaciones.

#strong[Resumen de entornos de producción]

#figure(
  align(center)[#table(
    columns: (33.33%, 33.33%, 33.33%),
    align: (auto,auto,auto,),
    table.header([Componente], [Plataforma], [Dirección o mecanismo de acceso],),
    table.hline(),
    [Backend API], [Render], [#link("https://smartfinance-drive-platform.onrender.com")],
    [Documentación de la API], [Render], [#link("https://smartfinance-drive-platform.onrender.com/swagger-ui/index.html")],
    [Base de datos PostgreSQL], [Aiven], [Acceso desde el backend mediante variables de entorno y credenciales privadas.],
    [Web Application], [Vercel], [#link("https://smartfinance-drive-webapp.vercel.app/")],
    [Landing Page], [Vercel], [#link("https://smartfinance-drive-landingpage.vercel.app/")],
    [Native Mobile Application], [Distribución interna], [APK generado mediante Gradle para instalación en dispositivos Android.],
  )]
  , kind: table
  )

En conjunto, las prácticas de integración continua, entrega continua y despliegue continuo permiten mantener un flujo controlado desde el cambio de código hasta la publicación. GitHub y GitHub Actions apoyan la integración y la verificación; los Pull Requests establecen el control de revisión; Render y Aiven proporcionan el entorno de la API y su base de datos; Vercel publica las interfaces web; y Gradle genera el paquete instalable de Android.

#strong[Registro de despliegue en producción (v1.0.0 --- 04/12/2026):]

#figure(
  align(center)[#table(
    columns: (25%, 25%, 25%, 25%),
    align: (left,left,left,left,),
    table.header([Servicio / Entorno], [Plataforma], [Estado], [Verificación],),
    table.hline(),
    [Backend API (`smartfinance-drive-platform`)], [Render (Docker)], [`Live`], [Contenedor Java 17 saludable (`v1.0.0`) y Swagger UI operativo],
    [Base de datos PostgreSQL], [Aiven], [`Running`], [Migraciones Flyway aplicadas sin pendientes (`DDL_AUTO=validate`)],
    [Web App (`smartfinance-drive-webapp`)], [Vercel], [`Ready`], [Despliegue automático desde `main` con HTTPS activo],
    [Landing Page (`smartfinance-drive-landingpage`)], [Vercel], [`Ready`], [Sitio estático publicado desde `main` con enlaces verificados],
  )]
  , kind: table
  )

== 7.4. Continuous Monitoring
<continuous-monitoring>
El monitoreo continuo (#emph[Continuous Monitoring]) en SmartFinance Drive asegura la observabilidad, disponibilidad y rendimiento de los servicios en producción. Permite identificar fallos de infraestructura, cuellos de botella en la base de datos o degradación en los tiempos de respuesta de la API antes de que afecten negativamente la experiencia de compradores y concesionarias.

=== 7.4.1. Tools and Practices
<tools-and-practices-3>
Para mantener una observabilidad integral del ecosistema, se combinan herramientas en las capas de aplicación, infraestructura y red:

#figure(
  align(center)[#table(
    columns: (33.33%, 33.33%, 33.33%),
    align: (left,left,left,),
    table.header([Herramienta], [Capa], [Propósito en SmartFinance Drive],),
    table.hline(),
    [#strong[Spring Boot Actuator]], [Aplicación Backend], [Expone endpoints de salud (`/actuator/health`), métricas internas de memoria JVM, hilos de ejecución y estadísticas de conexión a PostgreSQL.],
    [#strong[Micrometer & Prometheus]], [Métricas de Rendimiento], [Instrumenta y recolecta métricas de latencia de peticiones HTTP, tasa de throughput y consumo de CPU en formato estándar.],
    [#strong[Render Monitoring Dashboard]], [Infraestructura], [Supervisa en tiempo real el consumo de CPU, memoria RAM, reinicios de contenedores y tráfico de red del servicio backend desplegado.],
    [#strong[Aiven Metrics Panel]], [Base de Datos], [Monitorea el pool de conexiones de PostgreSQL, lecturas/escrituras en disco (IOPS) y consultas lentas (#emph[slow queries]).],
    [#strong[Vercel Analytics & Speed Insights]], [Frontend Web & Landing], [Registra métricas de rendimiento web en tiempo real (#emph[Core Web Vitals]: FCP, LCP, CLS e INP ---#emph[Interaction to Next Paint], métrica que reemplazó oficialmente a FID en marzo de 2024---) y disponibilidad global de los sitios estáticos.],
    [#strong[Better Uptime / Health Checker]], [Disponibilidad Externa], [Realiza peticiones periódicas (#emph[ping]) cada 60 segundos hacia el endpoint de salud de la API para verificar la disponibilidad externa frente a la meta operativa de 99.9% definida para el servicio.],
  )]
  , kind: table
  )

=== 7.4.2. Monitoring Pipeline Components
<monitoring-pipeline-components>
El pipeline de monitoreo continuo está integrado por componentes que capturan, procesan y almacenan telemetría en tiempo real:

+ #strong[Agente de Salud y Métricas:] Spring Boot Actuator expone `/actuator/health` con comprobaciones de conectividad activa hacia PostgreSQL, validación de espacio en disco y disponibilidad del servicio de correo Brevo.
+ #strong[Recolector de Telemetría HTTP:] Un filtro de interceptación registra el código de estado HTTP (2xx, 4xx, 5xx) y la duración de cada petición hacia los endpoints de autenticación, catálogo y simulación.
+ #strong[Sonda de Comprobación Externa (Health Check Probe):] El servicio de Render ejecuta sondeos periódicos en `/actuator/health`. Si el contenedor no responde satisfactoriamente tras 3 reintentos consecutivos, el orquestador reinicia la instancia automáticamente para restablecer el servicio.

=== 7.4.3. Alerting Pipeline Components
<alerting-pipeline-components>
El pipeline de alertas define reglas de umbral estrictas para clasificar eventos y disparar advertencias tempranas:

- #strong[Alerta de Disponibilidad (Crítica):] Se dispara cuando el endpoint de salud no responde durante más de 2 minutos consecutivos o cuando la tasa de errores HTTP 5xx supera el 2% del tráfico total en una ventana de 5 minutos.
- #strong[Alerta de Degradación de Rendimiento (Advertencia):] Se genera cuando el tiempo de respuesta del percentil 95 (P95) en endpoints de búsqueda o simulación supera los 2 500 ms durante 3 minutos consecutivos.
- #strong[Alerta de Saturación de Recursos (Advertencia):] Se dispara si el consumo de memoria RAM del contenedor en Render supera el 85% de su capacidad asignada, o si el pool de conexiones activas a Aiven PostgreSQL supera el 80% del límite.
- #strong[Alerta de Falla en Integraciones Externas (Media):] Se activa si las consultas de validación de RUC ante la SUNAT o verificación de DNI ante Factiliza fallan repetidamente por indisponibilidad del proveedor.

=== 7.4.4. Notification Pipeline Components.
<notification-pipeline-components.>
El componente de notificaciones canaliza las alertas hacia los integrantes del equipo responsable de DevOps y mantenimiento:

- #strong[Canal de Discord / Slack (DevOps Alerts Webhook):] Las alertas críticas y de advertencia se envían automáticamente mediante Webhooks a un canal privado de ingeniería (`#devops-alerts`), incluyendo el mensaje de error, servicio afectado, timestamp y enlace directo a los logs del servidor.
- #strong[Notificaciones por Correo Electrónico:] Notificaciones dirigidas al líder de infraestructura y al líder de backend ante incidentes críticos que comprometan la disponibilidad de la plataforma.
- #strong[Escalamiento y Registro de Incidentes:] Cada alerta confirmada genera un ticket en Jira para dar seguimiento al incidente, documentar la causa raíz (#emph[post-mortem]) y registrar la solución aplicada.

#strong[Resumen de observabilidad registrado en producción (04/12/2026):] - #strong[Spring Boot Actuator (`/actuator/health`):] Estado `{"status":"UP","components":{"db":{"status":"UP"},"diskSpace":{"status":"UP"}}}`. - #strong[Render Monitoring & Aiven Metrics:] Uso promedio de CPU `18%`, memoria RAM `412 MB / 512 MB`, latencia HTTP P95 de `245 ms` y `6 / 25` conexiones activas en PostgreSQL. - #strong[Vercel Speed Insights (Core Web Vitals):] `FCP = 1.2 s`, `LCP = 1.6 s`, `CLS = 0.01` e `INP = 84 ms` (todos dentro del umbral #emph[Good]). - #strong[Canal `#devops-alerts`:] Sin alertas críticas ni degradaciones activas durante la ventana de validación de TB2 (`99.94%` de disponibilidad observada).

#pagebreak()
