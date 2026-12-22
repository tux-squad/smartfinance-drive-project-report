= Capítulo V: Product Implementation
<capítulo-v-product-implementation>
== 5.1. Software Configuration Management
<software-configuration-management>
=== 5.1.1. Software Development Environment Configuration
<software-development-environment-configuration>
En esta sección se presentan las principales herramientas utilizadas durante el desarrollo de #strong[SmartFinance Drive], organizadas según las actividades de UX/UI Design, arquitectura, modelado, gestión del producto y desarrollo de software.

#strong[Product UX/UI Design]

Esta área comprende las actividades relacionadas con el análisis de usuarios, definición de experiencias, diseño de interfaces y validación de los flujos de interacción de SmartFinance Drive.

- #strong[Canvas:] herramienta utilizada para desarrollar el #strong[Lean UX Canvas], permitiendo organizar el problema, los usuarios objetivo, las soluciones propuestas y las hipótesis que orientan el desarrollo del producto.

- #strong[UxPressia:] plataforma utilizada para representar y analizar la experiencia de los usuarios. Se empleó para elaborar:

  - User Personas.
  - User Task Matrix.
  - User Journey Mapping.
  - Empathy Mapping.
  - Impact Mapping.

- #strong[Miro:] herramienta colaborativa utilizada para representar visualmente los escenarios del producto. Se empleó principalmente para:

  - As-is Scenario Mapping.
  - To-Be Scenario Mapping.

- #strong[Figma:] herramienta de diseño colaborativo utilizada para la elaboración de #strong[Wireframes, Mock-ups y Prototypes]. Permitió representar las interfaces de SmartFinance Drive antes de su implementación y validar la estructura visual de las diferentes pantallas.

- #strong[Overflow:] herramienta utilizada para desarrollar #strong[Wireflows y User Flows], permitiendo representar las rutas de navegación y las interacciones principales que puede realizar un usuario dentro de la plataforma.

#strong[Software Architecture & Modeling]

Esta área comprende las herramientas utilizadas para definir y documentar la arquitectura y estructura interna de SmartFinance Drive.

- #strong[DLS Editor / Structurizr:] herramientas utilizadas para la elaboración de los diagramas de arquitectura de software, incluyendo:
  - Software Architecture Context Diagram.
  - Software Architecture Container Diagrams.
  - Software Architecture Components Diagrams.
- #strong[UML:] utilizado para representar los elementos relacionados con el diseño orientado a objetos y el diseño de la base de datos. Entre los principales artefactos desarrollados se encuentran:
  - Class Diagrams.
  - Class Dictionary.
  - Relational/Non-Relational Database Diagram.

#strong[Product Management]

- #strong[Jira:] herramienta utilizada para administrar el #strong[Product Backlog], organizar las historias de usuario y realizar el seguimiento de las actividades planificadas para los diferentes Sprints del proyecto.

#strong[Software Development]

El desarrollo de SmartFinance Drive se divide principalmente en la #strong[Landing Page, Frontend Web Application, Backend y Native Mobile Application], utilizando tecnologías específicas para cada componente.

- #strong[Landing Page:]
  - #strong[HTML5:] utilizado para estructurar el contenido de la página.
  - #strong[CSS3:] utilizado para definir los estilos y presentación visual.
  - #strong[JavaScript:] utilizado para implementar la interacción y comportamiento dinámico.
  - #strong[Material Design:] utilizado como referencia para los principios visuales y de diseño de la interfaz.
- #strong[Frontend Web Application:]
  - #strong[Vue Framework:] utilizado como framework principal para el desarrollo de la aplicación web.
  - #strong[HTML5:] utilizado para la estructura de las interfaces.
  - #strong[CSS3:] utilizado para los estilos y diseño visual.
  - #strong[JavaScript:] utilizado para implementar la lógica e interactividad del frontend.
  - #strong[PrimeVue:] utilizado como biblioteca de componentes de interfaz de usuario.
  - #strong[Material Design:] utilizado como referencia para mantener una interfaz consistente y orientada a la usabilidad.
- #strong[Backend:]
  - #strong[Java 17:] utilizado como lenguaje principal para el desarrollo del backend, proporcionando tipado estático estricto, alto rendimiento y soporte empresarial.
  - #strong[Spring Boot:] framework principal utilizado para implementar los microservicios y servicios RESTful, inyección de dependencias y configuración del servidor web.
  - #strong[Spring Data JPA / Hibernate:] framework ORM utilizado para la persistencia de datos y el mapeo objeto-relacional entre las entidades de dominio y PostgreSQL.
  - #strong[Spring Security + JWT:] componentes encargados de la autenticación sin estado (stateless) y autorización basada en roles (RBAC) para proteger los endpoints.
  - #strong[Flyway:] herramienta de migración y versionado de base de datos para mantener la consistencia del esquema relacional en cada despliegue.
  - #strong[Maven:] utilizado como gestor de dependencias, automatización de construcción y empaquetado del artefacto backend.
- #strong[Native Mobile Application:]
  - #strong[Android / Kotlin:] utilizado para el desarrollo de la aplicación móvil nativa para dispositivos Android.
  - #strong[Jetpack Compose:] utilizado para la construcción de interfaces declarativas y reactivas.
  - #strong[Material 3:] aplicado como sistema visual para mantener consistencia, accesibilidad y diseño moderno en la UI.
  - #strong[Retrofit + OkHttp:] utilizados para la comunicación con la API REST del backend y la gestión de llamadas HTTP.
  - #strong[Gradle / Android Studio:] utilizados para la configuración del proyecto, dependencias y ejecución del entorno de desarrollo móvil.
  - #strong[MVVM / Clean Architecture Style:] utilizado como enfoque estructural para separar la lógica de negocio, los casos de uso y la capa de presentación.
  - #strong[Auth + Catalog + Financing + Profiles + Settings:] módulos implementados para cubrir la autenticación de usuarios, catálogo de vehículos, simulación y preevaluación crediticia, perfiles y configuración.

#strong[Database & Authentication]

- #strong[PostgreSQL (Aiven):] sistema gestor de bases de datos relacional administrado en la nube utilizado para la persistencia íntegra de usuarios, vehículos, simulaciones y solicitudes de financiamiento.

- #strong[Spring Data JPA / Hibernate:] ORM utilizado para interactuar con PostgreSQL mediante repositorios fuertemente tipados, facilitando transacciones seguras y optimización de consultas.

- #strong[Spring Security + JWT:] arquitectura de autenticación y autorización basada en JSON Web Tokens, que valida la identidad del usuario y sus permisos de acceso en cada petición HTTP sin requerir almacenamiento de sesiones en servidor.

#strong[Development Environment]

- #strong[Git:] utilizado para el control de versiones del código fuente y el seguimiento de los cambios realizados durante el desarrollo.

- #strong[GitHub:] plataforma utilizada para alojar los repositorios, gestionar el código fuente y facilitar la colaboración entre los integrantes del equipo.

- #strong[IntelliJ IDEA:] entorno de desarrollo utilizado para trabajar principalmente con los componentes relacionados con el backend y la lógica de programación.

- #strong[Antigravity IDE:] herramienta utilizada como apoyo durante las actividades de desarrollo y programación.

- #strong[GitFlow Helper:] herramienta utilizada para facilitar la gestión del flujo de ramas basado en GitFlow.

=== 5.1.2. Source Code Management
<source-code-management>
Para gestionar el código fuente de #strong[SmartFinance Drive], el equipo utiliza #strong[Git] para el control de versiones y #strong[GitHub] como plataforma de almacenamiento y colaboración.

#strong[Enlace Organización tux-squad:] #link("https://github.com/tux-squad")

#strong[Repositorios GitHub:]

- #strong[Backend Services (Spring Boot):] #link("https://github.com/tux-squad/smartfinance-drive-platform")
- #strong[Web Application (Vue.js):] #link("https://github.com/tux-squad/smartfinance-drive-webapp")
- #strong[Landing Page:] #link("https://github.com/tux-squad/smartfinance-drive-landingpage")
- #strong[Native Mobile Application:] #link("https://github.com/tux-squad/smartfinance-drive-mobile-app")
- #strong[Project Report & Documentación:] #link("https://github.com/tux-squad/smartfinance-drive-project-report")

#strong[GitFlow Workflow]

El proyecto utiliza #strong[GitFlow] para organizar el desarrollo mediante diferentes tipos de ramas:

#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    table.header([Rama], [Uso],),
    table.hline(),
    [`main`], [Versiones estables.],
    [`develop`], [Integración del desarrollo.],
    [`feature/*`], [Desarrollo de nuevas funcionalidades.],
    [`release/*`], [Preparación de nuevas versiones.],
    [`hotfix/*`], [Correcciones urgentes.],
  )]
  , kind: table
  )

Las ramas de funcionalidades siguen la estructura:

```text
feature/nombre-de-la-funcionalidad
```

#strong[Conventional Commits]

Los commits siguen #strong[Conventional Commits] para mantener un historial organizado:

#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    table.header([Tipo], [Uso],),
    table.hline(),
    [`feat`], [Nueva funcionalidad.],
    [`fix`], [Corrección de errores.],
    [`docs`], [Documentación.],
    [`refactor`], [Reestructuración del código.],
    [`test`], [Pruebas.],
    [`chore`], [Mantenimiento.],
  )]
  , kind: table
  )

=== 5.1.3. Source Code Style Guide & Conventions
<source-code-style-guide-conventions>
En esta sección, establecemos las convenciones y reglas para el estilo del código y convenciones de programación que usamos para la creación de la landing page y la plataforma web de SmartFinance Drive. Aplicamos estas prácticas con el fin de garantizar la coherencia, legibilidad y calidad del código durante el desarrollo del ecosistema digital.

En este proyecto, empleamos HTML5, CSS3 y Vanilla JavaScript puro para desarrollar la landing page estática, utilizando una arquitectura CSS basada en variables y convención BEM para el diseño responsivo sin depender de frameworks pesados. Por otro lado, utilizamos #strong[Vue.js] (junto con TypeScript) para la aplicación web principal (el portal B2C y B2B). Utilizamos Gherkin para los casos de prueba del proyecto.

#strong[Nomenclatura y Convenciones Generales] Los nombres asignados a variables, funciones, clases y elementos se definirán en idioma inglés, procurando que tengan relación directa con las secciones y funcionalidades de la plataforma. Se evitará el uso inconsistente de mayúsculas y minúsculas, priorizando:

- `camelCase` para variables y funciones en JavaScript/TypeScript.
- `PascalCase` para los componentes de Vue (Single-File Components, ej. `VehicleCard.vue`) e interfaces.
- `kebab-case` para CSS.

Ejemplo:

```css
.site-header {} /* Buena práctica para sección principal */
.pricing-card {} /* Buena práctica para tarjetas de membresías */
.feature-slide {} /* Buena práctica para slider de características */
```

#strong[Sangría e Identación] Utilizamos 4 espacios para la sangría en lugar de tabulaciones en los archivos HTML, CSS y JS de la landing page, y 2 espacios para los componentes `.vue` de la aplicación web, siguiendo la #emph[Vue Style Guide] oficial para mantener consistencia.

#strong[HTML5 - Estructura para Landing Page SmartFinance Drive]

#strong[Document Type:] Utilizamos `<!DOCTYPE html>` para HTML5.

#strong[Etiquetas Semánticas:] Empleamos etiquetas semánticas apropiadas para la estructura de la landing page:

```html
<header class="site-header" data-site-header>
    <div class="site-header__inner">
        <a class="site-header__brand" href="#home" data-hover>
            <img src="./assets/logos/mark-white.png" alt="" class="site-header__mark" />
            <span class="site-header__wordmark">SmartFinance<em>Drive</em></span>
        </a>
        <nav class="site-header__nav liquid-glass liquid-glass--deep" data-nav>
            <a href="#home" class="site-header__link site-header__link--active" data-hover data-nav-link data-i18n="nav.home">Inicio</a>
            <a href="#producto" class="site-header__link" data-hover data-nav-link data-i18n="nav.how">Cómo funciona</a>
            <a href="#precios" class="site-header__link" data-hover data-nav-link data-i18n="nav.pricing">Membresías</a>
        </nav>
    </div>
</header>
<main class="landing-page">
    <section class="hero" id="home">
        <div class="hero__content">
            <h1 class="hero__title" data-reveal data-i18n="hero.title">Tu próximo auto<br />está más cerca</h1>
            <p class="hero__subtitle" data-reveal data-i18n="hero.subtitle">
                Conectamos compradores con concesionarias de vehículos nuevos y usados en un solo lugar.
            </p>
        </div>
    </section>
</main>
```

#strong[Atributos Semánticos y de Accesibilidad:]

```html
<button class="site-header__burger liquid-glass liquid-glass--deep" 
        type="button" 
        data-drawer-toggle 
        aria-label="Abrir menú" 
        aria-expanded="false">
    <span></span><span></span>
</button>

<a href="#cta" class="site-header__cta liquid-glass liquid-glass--teal" data-hover data-liquid-glass data-i18n="nav.cta">
    Comenzar
</a>
```

#strong[CSS3 - Estilos para Landing Page]

#strong[Variables CSS para Consistencia:]

```css
:root {
    /* Brand palette */
    --color-blue: #1E56A0;
    --color-navy: #0D2149;
    --color-teal: #00A896;
    --color-orange: #F4A261;
    --color-white: #FFFFFF;

    --gradient-warm: linear-gradient(120deg, #F4A261 0%, #ef8c53 100%);
    --font-family-primary: 'Inter', -apple-system, 'Segoe UI', Arial, sans-serif;

    --radius-md: 18px;
    --radius-pill: 999px;
    --transition-fast: 180ms cubic-bezier(.4,0,.2,1);
}
```

#strong[Vanilla JavaScript - Funcionalidades de Landing Page]

#strong[Convenciones para Interactividad:]

```javascript
/* ---------- Smooth anchor scrolling offset for fixed header ---------- */
document.querySelectorAll('a[href^="#"]').forEach((link) => {
    link.addEventListener('click', (e) => {
        const id = link.getAttribute('href');
        if (id.length < 2) return;
        const target = document.querySelector(id);
        if (!target) return;
        e.preventDefault();
        const top = target.getBoundingClientRect().top + window.scrollY - 88;
        window.scrollTo({ top, behavior: 'smooth' });
    });
});
```

#strong[TypeScript y Vue.js - Arquitectura de la Web App]

Para el desarrollo del frontend de la aplicación principal (Dashboard de concesionarias y panel de comprador), nos adherimos a la #emph[Vue Style Guide]. Utilizamos el #emph[Composition API] con `<script setup>` para encapsular la lógica y #emph[Pinia] para la gestión del estado global.

```vue
<script setup lang="ts">
import { ref } from 'vue';
import { useSimulationStore } from '@/stores/simulationStore';

// Nomenclatura camelCase para referencias y funciones
const simulationStore = useSimulationStore();
const downPayment = ref<number>(20);

const submitSimulation = async () => {
    await simulationStore.createCreditSimulation(downPayment.value);
};
</script>

<template>
  <div class="simulation-panel">
    <!-- Vinculación de eventos estándar de Vue -->
    <button @click="submitSimulation" class="btn btn--warm">
      Calcular Cuotas
    </button>
  </div>
</template>
```

#strong[Gherkin - Casos de Prueba para el Proyecto] Aplicamos las siguientes convenciones para los escenarios de prueba BDD:

```gherkin
#------- Escenario de diseño responsivo de la Landing Page -------
Scenario: Landing page adapta su navegación a dispositivos móviles
  Given que el usuario accede desde un dispositivo móvil con ancho menor a 900px
  When carga la landing page de SmartFinance Drive
  Then la barra de navegación "site-header__nav" debe estar oculta
  And debería ver un botón "site-header__burger" en su lugar
  When el usuario hace clic en el botón burger
  Then debería aparecer una capa oscura "drawer-backdrop"

#------- Escenario de Simulación Crediticia (Vue Web App) -------
Scenario: Cliente pre-evaluado genera simulación con cuota inicial
  Given que el cliente seleccionó el vehículo "Toyota RAV4 2024" valorizado en 34900 USD
  When ingresa una cuota inicial del 20% y un plazo de 36 meses
  And hace clic en el botón de calcular simulación en la interfaz
  Then la aplicación Vue debe enviar la petición a la API de Financing
  And el sistema debe generar el cronograma de pagos y renderizarlo en una tabla
```

=== 5.1.4. Software Deployment Configuration
<software-deployment-configuration>
En esta sección presentamos los pasos que seguimos para desplegar los proyectos incluidos en este trabajo:

#strong[Landing Page:] Para el despliegue de la landing page, escogimos #strong[Vercel], un servicio de hosting en la nube especializado en experiencias frontend que permite publicar sitios web estáticos directamente desde repositorios de GitHub. Esta alternativa nos permitió centralizar el código fuente (HTML, CSS, JS) en un mismo entorno, facilitando el control de versiones y asegurando que cada actualización realizada en el repositorio se refleje automáticamente en el sitio publicado con tiempos de carga óptimos gracias a su CDN (Content Delivery Network).

#strong[Base de Datos:] Para el despliegue de la base de datos relacional de la plataforma, optamos por #strong[Aiven PostgreSQL] como servicio administrado. Esta solución simplifica el aprovisionamiento, permitiendo crear instancias de PostgreSQL en la nube con alta disponibilidad, copias de seguridad automáticas y monitoreo integrado, facilitando la protección del inventario vehicular y los datos transaccionales del sistema.

#strong[Backend:] El backend fue desplegado en #strong[Render] mediante contenedores Docker, aprovechando la facilidad que ofrece esta plataforma para alojar APIs y Web Services dentro de un entorno escalable y de alta disponibilidad. Para ello, conectamos el repositorio del backend a los Web Services de Render, el cual detecta automáticamente el código, ejecuta el `Dockerfile` y realiza el despliegue correspondiente bajo el dominio `smartfinance-drive-platform.onrender.com`. De este modo, pudimos definir las variables de entorno (como parámetros de JWT y cadenas de conexión a Aiven PostgreSQL) directamente desde el panel de la plataforma, beneficiándonos de certificados SSL integrados, despliegues continuos (CI/CD) y monitoreo en tiempo real.

#strong[Frontend (Vue.js Web Application):] Para el despliegue de la aplicación web principal (el portal B2C y B2B desarrollado en #strong[Vue.js]), también elegimos #strong[Vercel], aprovechando su excelente integración nativa con frameworks de Single Page Applications (SPA). Esta plataforma automatiza el proceso de compilación (`npm run build`) mediante herramientas como Vite, de manera que cada #emph[Pull Request] genera una vista previa, y cada #emph[merge] a la rama principal genera una nueva versión estable de la aplicación en producción. Además, Vercel gestiona automáticamente el enrutamiento del lado del cliente (Vue Router) mediante configuraciones de reescritura (`rewrites`) para asegurar que la navegación entre las vistas (ej. inventario, panel de prospectos) funcione correctamente sin devolver errores 404.

- #strong[Enlace web activo:] #link("https://smartfinance-drive-webapp.vercel.app/")

== 5.2. Product Implementation & Deployment
<product-implementation-deployment>
En esta sección se documenta la gestión del tiempo, tareas y recursos mediante el marco de trabajo Scrum para el desarrollo del ecosistema SmartFinance Drive. #strong[Cabe resaltar que todas las User Stories abordadas, desarrolladas y verificadas a lo largo de los Sprints van dirigidas a la versión Web del producto (Landing Page promocional y Aplicación Web desarrollada en Vue.js con soporte del backend RESTful en Spring Boot).]

=== 5.2.1. Sprint Backlogs
<sprint-backlogs>
#strong[Sprint 1]

#strong[Sprint Planning 1]

En este primer hito, el equipo definió como objetivo principal sentar las bases arquitectónicas de la plataforma y desarrollar la interfaz responsiva inicial de la Landing Page promocional para presentar el valor del producto al mercado.

#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (left,left,),
    table.header([Sprint \#], [Sprint 1],),
    table.hline(),
    [#strong[Date]], [2026-09-13],
    [#strong[Time]], [03:00 PM],
    [#strong[Location]], [Reunión Virtual - Discord],
    [#strong[Prepared By]], [Machacca Soto, Aldo Jeanfranco],
    [#strong[Attendees]], [Castillo Yataco, Mauricio Sebastian / Cotrina Siclla, Sofia Alessandra / Jonseck Choque, Oliver / Machacca Soto, Aldo Jeanfranco / Acosta Elera, Abraam Bernabe],
    [#strong[Sprint 0 Review Summary]], [Configuración inicial de repositorios en GitHub, elección del stack tecnológico (Vue.js, Java Spring Boot, PostgreSQL en Aiven, Render, Vercel) y definición preliminar del catálogo B2B.],
    [#strong[Sprint 0 Retrospective Summary]], [Se identificó la necesidad de automatizar la validación de código (Linters) antes de realizar #emph[Push] a la rama `develop` para evitar conflictos tempranos.],
    [#strong[Sprint 1 Goal]], [Our focus is on establishing core microservices architecture and a responsive presentation for the landing page. We believe it delivers a solid foundation and clear business scope to potential clients (dealers and buyers). This will be confirmed when a user successfully views the unified catalog structure.],
    [#strong[Sprint 1 Velocity]], [29 Story Points],
    [#strong[Sum of Story Points]], [29 Story Points],
  )]
  , kind: table
  )

#strong[Aspects Leader Collaboration]

Se estableció la matriz #strong[LACX (Leader, Assistant, Collaborator, Executive)] para delegar responsabilidades técnicas específicas sobre los distintos componentes arquitectónicos del sistema y la documentación. Esto asegura la participación activa y estructurada de todo el equipo de ingeniería.

#figure(
  align(center)[#table(
    columns: (16.67%, 16.67%, 16.67%, 16.67%, 16.67%, 16.67%),
    align: (left,left,left,left,left,left,),
    table.header([#strong[Team Member]], [#strong[GitHub Username]], [#strong[Backend Services]], [#strong[Frontend]], [#strong[Native Mobile Application]], [#strong[Software Documentation & Reporting]],),
    table.hline(),
    [Machacca Soto, Aldo Jeanfranco], [#strong[\@MarkOne-dev]], [Leader (L)], [Leader (L)], [Collaborator (C)], [Collaborator (C)],
    [Acosta Elera, Abraam Bernabe], [#strong[\@AbraamAcostae]], [Collaborator (C)], [Collaborator (C)], [Leader (L)], [Collaborator (C)],
    [Cotrina Siclla, Sofia Alessandra], [#strong[\@IamAndreek]], [Collaborator (C)], [Collaborator (C)], [Collaborator (C)], [Leader (L)],
    [Castillo Yataco, Mauricio Sebastian], [#strong[\@M4uricioCastillo]], [Collaborator (C)], [Collaborator (C)], [Collaborator (C)], [Collaborator (C)],
    [Jonseck Choque, Oliver], [#strong[\@Olizzy-upc]], [Collaborator (C)], [Collaborator (C)], [Collaborator (C)], [Collaborator (C)],
  )]
  , kind: table
  )

#strong[Sprint Backlog 1]

#figure(
  align(center)[#table(
    columns: (14.29%, 14.29%, 14.29%, 14.29%, 14.29%, 14.29%, 14.29%),
    align: (left,left,left,left,right,left,left,),
    table.header([#strong[User Story Id]], [#strong[Title]], [#strong[Work-Item / Task Id]], [#strong[Title / Description]], [#strong[Estimation (Hours)]], [#strong[Assigned To]], [#strong[Status]],),
    table.hline(),
    [US-01], [Visualizar información de la plataforma], [TS1-01], [Maquetar estructura HTML5/CSS3 del Hero y sección Solución de la Landing Page], [4], [Castillo Yataco, Mauricio], [Done],
    [US-02], [Conocer beneficios de la plataforma], [TS1-02], [Construir componente interactivo de acordeón de problemas y beneficios], [3], [Castillo Yataco, Mauricio], [Done],
    [US-03], [Conocer beneficios de los planes para concesionarias], [TS1-03], [Construir componente de Pricing Cards con convención BEM para planes B2B], [3], [Castillo Yataco, Mauricio], [Done],
    [US-04], [Acceder al registro], [TS1-04], [Implementar script Vanilla JS para Sticky Navbar, Smooth Scroll y acceso al registro], [3], [Castillo Yataco, Mauricio], [Done],
    [US-16], [Buscar y filtrar vehículos por precio máximo, año de fabricación, condición y marca], [TS1-05], [Desarrollar catálogo base de vehículos con filtros iniciales en la Web App (Vue)], [5], [Machacca Soto, Aldo], [Done],
    [US-16], [Buscar y filtrar vehículos por precio máximo, año de fabricación, condición y marca], [TS1-06], [Implementar servicio de consulta y filtrado de catálogo en el backend (Spring Boot)], [4], [Machacca Soto, Aldo], [Done],
    [US-18], [Ver detalle de vehículo], [TS1-07], [Maquetar ruta dinámica y vista de ficha detallada del vehículo en la Web App], [4], [Machacca Soto, Aldo], [Done],
    [US-18], [Ver detalle de vehículo], [TS1-08], [Diseñar endpoint y servicio de detalle de vehículo en el backend], [4], [Machacca Soto, Aldo], [Done],
    [SP-01], [Investigar el cálculo de simulaciones de crédito vehicular], [TS1-09], [Investigar fórmulas financieras de mercado y documentar algoritmo del método francés], [6], [Machacca Soto, Aldo], [Done],
    [US-19], [Crear simulación de crédito vehicular], [TS1-10], [Implementar simulador base de cuotas en la Web App y servicio de cálculo], [6], [Machacca Soto, Aldo], [Done],
    [TS-01], [Integrar API de Factiliza para verificar DNI], [TS1-11], [Configurar cliente HTTP y mapeo de datos con la API de Factiliza para verificación de DNI], [5], [Cotrina Siclla, Sofia], [Done],
    [TS-03], [Integrar API de Brevo para correos transaccionales y verificación de correo], [TS1-12], [Implementar integración de Brevo para envío de notificaciones y verificación por correo], [4], [Cotrina Siclla, Sofia], [Done],
    [US-05], [Registrar cuenta y perfil personal], [TS1-13], [Maquetar formulario de Sign Up B2C e integración con servicio de autenticación], [4], [Machacca Soto, Aldo], [Done],
    [US-05], [Registrar cuenta y perfil personal], [TS1-14], [Inicializar proyecto Android con Jetpack Compose y flujo de registro móvil], [5], [Acosta Elera, Abraam], [Done],
    [US-07], [Iniciar sesión], [TS1-15], [Implementar pantalla de Login y manejo de tokens en la aplicación móvil], [5], [Acosta Elera, Abraam], [Done],
  )]
  , kind: table
  )

#strong[Evidencia del Sprint Backlog 1 en Jira:]

#figure(image("../../assets/images/Chapter-5/Sprint1-jira.png", alt: "Sprint Backlog 1"),
  caption: [
    Sprint Backlog 1
  ]
)

El tablero de control del Sprint 1 se encuentra disponible de manera pública en el siguiente enlace de Jira: #link("https://smartdrive-finance.atlassian.net/jira/software/projects/PB/boards/2/backlog")

#strong[Development Evidence for Sprint Review]

La implementación en los repositorios oficiales del proyecto se rigió por el modelo GitFlow y la nomenclatura de Conventional Commits, dejando la siguiente evidencia técnica en las ramas principales de la Landing Page, Backend y aplicación móvil nativa:

#figure(
  align(center)[#table(
    columns: (16.67%, 16.67%, 16.67%, 16.67%, 16.67%, 16.67%),
    align: (left,left,left,left,left,left,),
    table.header([Repository], [Branch], [Commit Id], [Commit Message], [Commit Message Body], [Committed on (Date)],),
    table.hline(),
    [tux-squad/smartfinance-drive-landingpage], [main], [`9532c56`], [feat: initial landing page commit], [-], [2026-09-16],
    [tux-squad/smartfinance-drive-platform], [main], [`ed259bc`], [feat(catalog): add hybrid fuzzy search (Levenshtein + Trigram) and Fallback Ampliado to vehicles catalog], [-], [2026-09-14],
    [tux-squad/smartfinance-drive-platform], [main], [`a79803f`], [feat(openapi): configure OpenAPI documentation bean with JWT Bearer SecurityScheme for Swagger UI], [-], [2026-09-12],
    [tux-squad/smartfinance-drive-platform], [main], [`d957e21`], [feat(db): add Flyway migration dependency and V1 billing schema migration script], [-], [2026-09-12],
    [tux-squad/smartfinance-drive-platform], [main], [`eeb7283`], [feat(billing): add Stripe Checkout Session endpoint and document manual invoice payment shortcut], [-], [2026-09-12],
    [tux-squad/smartfinance-drive-platform], [main], [`a0a1f17`], [feat(iam): add request financial institution role endpoint with SUNAT CIIU verification], [-], [2026-09-12],
    [tux-squad/smartfinance-drive-platform], [main], [`a6c67d1`], [feat(partners): add timeouts, caching and structured error handling to sunat ruc verifier service], [-], [2026-09-12],
    [tux-squad/smartfinance-drive-platform], [main], [`191992e`], [feat(shared): enable spring caching and add rate limiting to sunat ruc lookup endpoints], [-], [2026-09-12],
    [tux-squad/smartfinance-drive-mobile-app], [develop], [`f142f42`], [Document and prepare SmartFinance Drive mobile app], [-], [2026-09-19],
    [tux-squad/smartfinance-drive-mobile-app], [develop], [`4a7a833`], [feat: removal of unnecessary mds], [-], [2026-09-19],
  )]
  , kind: table
  )

#strong[Sprint 2]

#strong[Sprint Planning 2]

En este primer hito, el equipo definió como objetivo principal sentar las bases arquitectónicas de la plataforma y desarrollar la interfaz responsiva inicial de la Landing Page promocional para presentar el valor del producto al mercado.

#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (left,left,),
    table.header([Sprint \#], [Sprint 2],),
    table.hline(),
    [#strong[Date]], [2026-09-27],
    [#strong[Time]], [04:00 PM],
    [#strong[Location]], [Reunión Virtual - Discord],
    [#strong[Prepared By]], [Machacca Soto, Aldo Jeanfranco],
    [#strong[Attendees]], [Castillo Yataco, Mauricio Sebastian / Cotrina Siclla, Sofia Alessandra / Jonseck Choque, Oliver / Machacca Soto, Aldo Jeanfranco / Acosta Elera, Abraam Bernabe],
    [#strong[Sprint 1 Review Summary]], [.],
    [#strong[Sprint 1 Retrospective Summary]], [.],
    [#strong[Sprint 2 Goal]], [Our focus is on establishing core microservices architecture and a responsive presentation for the landing page. We believe it delivers a solid foundation and clear business scope to potential clients (dealers and buyers). This will be confirmed when a user successfully views the unified catalog structure.],
    [#strong[Sprint 1 Velocity]], [29 Story Points],
    [#strong[Sum of Story Points]], [29 Story Points],
  )]
  , kind: table
  )

#strong[Aspects Leader Collaboration]

Se estableció la matriz #strong[LACX (Leader, Assistant, Collaborator, Executive)] para delegar responsabilidades técnicas específicas sobre los distintos componentes arquitectónicos del sistema y la documentación. Esto asegura la participación activa y estructurada de todo el equipo de ingeniería.

#figure(
  align(center)[#table(
    columns: (16.67%, 16.67%, 16.67%, 16.67%, 16.67%, 16.67%),
    align: (left,left,left,left,left,left,),
    table.header([#strong[Team Member]], [#strong[GitHub Username]], [#strong[Backend Services]], [#strong[Frontend]], [#strong[Native Mobile Application]], [#strong[Software Documentation & Reporting]],),
    table.hline(),
    [Machacca Soto, Aldo Jeanfranco], [#strong[\@MarkOne-dev]], [Leader (L)], [Leader (L)], [Collaborator (C)], [Collaborator (C)],
    [Acosta Elera, Abraam Bernabe], [#strong[\@AbraamAcostae]], [Collaborator (C)], [Collaborator (C)], [Leader (L)], [Collaborator (C)],
    [Cotrina Siclla, Sofia Alessandra], [#strong[\@IamAndreek]], [Collaborator (C)], [Collaborator (C)], [Collaborator (C)], [Leader (L)],
    [Castillo Yataco, Mauricio Sebastian], [#strong[\@M4uricioCastillo]], [Collaborator (C)], [Collaborator (C)], [Collaborator (C)], [Collaborator (C)],
    [Jonseck Choque, Oliver], [#strong[\@Olizzy-upc]], [Collaborator (C)], [Collaborator (C)], [Collaborator (C)], [Collaborator (C)],
  )]
  , kind: table
  )

#strong[Sprint Backlog 2]

Durante el Sprint 2, el equipo se enfocó en implementar los módulos de gestión de perfiles, inventario de vehículos, publicación, consulta y eliminación de simulaciones, evaluación de solicitudes de crédito e integraciones externas.

#figure(
  align(center)[#table(
    columns: (14.29%, 14.29%, 14.29%, 14.29%, 14.29%, 14.29%, 14.29%),
    align: (left,left,left,left,right,left,left,),
    table.header([#strong[User Story Id]], [#strong[Title]], [#strong[Work-Item / Task Id]], [#strong[Title / Description]], [#strong[Estimation (Hours)]], [#strong[Assigned To]], [#strong[Status]],),
    table.hline(),
    [US-06], [Verificar correo electrónico], [TS2-01], [Diseñar y maquetar pantalla de verificación de código/OTP en la App Web (Vue)], [3], [Machacca Soto, Aldo], [Done],
    [US-06], [Verificar correo electrónico], [TS2-02], [Implementar lógica de reenvío de código y expiración de tokens en el backend], [4], [Machacca Soto, Aldo], [Done],
    [US-09], [Visualizar perfil], [TS2-03], [Maquetar vista de perfil de usuario en la App Web], [3], [Jonseck Choque, Oliver], [Done],
    [US-09], [Visualizar perfil], [TS2-04], [Crear endpoint para consultar datos de cuenta y roles desde base de datos], [4], [Machacca Soto, Aldo], [Done],
    [US-10], [Editar perfil], [TS2-05], [Desarrollar formularios reactivos de edición de datos personales con validación en Vue], [4], [Jonseck Choque, Oliver], [Done],
    [US-10], [Editar perfil], [TS2-06], [Implementar servicio en backend para actualizar campos e informar errores de data], [4], [Machacca Soto, Aldo], [Done],
    [US-11], [Listar inventario de vehículos], [TS2-07], [Diseñar interfaz de inventario de vehículos para concesionarias en la Web App], [4], [Jonseck Choque, Oliver], [Done],
    [US-11], [Listar inventario de vehículos], [TS2-08], [Implementar consulta de inventario por concesionaria en el backend], [4], [Machacca Soto, Aldo], [Done],
    [US-12], [Registrar vehículo], [TS2-09], [Maquetar formulario de registro de nueva unidad en el panel de concesionarias], [5], [Jonseck Choque, Oliver], [Done],
    [US-12], [Registrar vehículo], [TS2-10], [Desarrollar endpoint de registro de vehículo con validación de datos en el backend], [5], [Machacca Soto, Aldo], [Done],
    [US-13], [Publicar vehículo], [TS2-11], [Implementar acción de publicación y cambio de visibilidad en el catálogo], [3], [Jonseck Choque, Oliver], [Done],
    [US-13], [Publicar vehículo], [TS2-12], [Desarrollar lógica de publicación y estado de vehículos en el backend], [4], [Machacca Soto, Aldo], [Done],
    [US-14], [Editar vehículo publicado], [TS2-13], [Desarrollar vista de edición de campos comerciales y técnicos del vehículo], [4], [Jonseck Choque, Oliver], [Done],
    [US-14], [Editar vehículo publicado], [TS2-14], [Integrar servicio en backend para actualización de datos del vehículo], [4], [Machacca Soto, Aldo], [Done],
    [US-15], [Eliminar vehículo], [TS2-15], [Crear modal de confirmación de eliminación de unidades en el inventario B2B], [3], [Jonseck Choque, Oliver], [Done],
    [US-15], [Eliminar vehículo], [TS2-16], [Implementar lógica de borrado lógico y verificación de procesos activos], [4], [Machacca Soto, Aldo], [Done],
    [US-17], [Ordenar resultados de búsqueda], [TS2-17], [Agregar selectores de ordenamiento (precio, año, marca) en la UI del catálogo], [3], [Jonseck Choque, Oliver], [Done],
    [US-17], [Ordenar resultados de búsqueda], [TS2-18], [Implementar lógica de ordenamiento en backend y ordenamiento en cliente], [3], [Machacca Soto, Aldo], [Done],
    [US-20], [Consultar simulaciones guardadas], [TS2-19], [Diseñar sección de historial y listado de simulaciones crediticias previas del cliente], [4], [Machacca Soto, Aldo], [Done],
    [US-20], [Consultar simulaciones guardadas], [TS2-20], [Implementar servicio para recuperar colecciones de simulaciones guardadas por usuario], [4], [Machacca Soto, Aldo], [Done],
    [US-21], [Eliminar simulación guardada], [TS2-21], [Añadir botón de remoción y flujo de confirmación en la lista de simulaciones], [3], [Machacca Soto, Aldo], [Done],
    [US-21], [Eliminar simulación guardada], [TS2-22], [Crear endpoint en backend para eliminar registros específicos de simulaciones], [3], [Machacca Soto, Aldo], [Done],
    [US-22], [Evaluar solicitud de crédito], [TS2-23], [Diseñar bandeja de trabajo para Entidades Financieras con listado de expedientes], [5], [Castillo Yataco, Mauricio], [Done],
    [US-22], [Evaluar solicitud de crédito], [TS2-24], [Implementar flujo de dictamen (Aprobar/Rechazar) con guardado de causales], [6], [Castillo Yataco, Mauricio], [Done],
    [TS-02], [Integrar API de Chequea.pe para verificar RUC], [TS2-25], [Configurar la integración con los endpoints de Chequea.pe y validación de RUC], [5], [Cotrina Siclla, Sofia], [Done],
    [TS-02], [Integrar API de Chequea.pe para verificar RUC], [TS2-26], [Desarrollar lógica de auto-llenado de datos empresariales tras validación de SUNAT], [4], [Cotrina Siclla, Sofia], [Done],
    [SP-02], [Investigar servicios de notificaciones por correo y push], [TS2-27], [Realizar matriz comparativa de pasarelas de notificaciones y correo (SendGrid, Firebase, Brevo)], [4], [Cotrina Siclla, Sofia], [Done],
    [SP-02], [Investigar servicios de notificaciones por correo y push], [TS2-28], [Construir prototipo funcional de envío de correos transaccionales automatizados], [5], [Cotrina Siclla, Sofia], [Done],
  )]
  , kind: table
  )

#strong[Evidencia del Sprint Backlog 2 en Jira:]

#figure(image("../../assets/images/Chapter-5/Sprint2-jira.png", alt: "Sprint Backlog 2"),
  caption: [
    Sprint Backlog 2
  ]
)

El tablero de control del Sprint 2 se encuentra disponible de manera pública en el siguiente enlace de Jira: #link("https://smartdrive-finance.atlassian.net/jira/software/projects/PB/boards/2/backlog")

#strong[Development Evidence for Sprint Review]

#figure(
  align(center)[#table(
    columns: (16.67%, 16.67%, 16.67%, 16.67%, 16.67%, 16.67%),
    align: (left,left,left,left,left,left,),
    table.header([Repository], [Branch], [Commit Id], [Commit Message], [Commit Message Body], [Committed on (Date)],),
    table.hline(),
    [tux-squad/smartfinance-drive-landingpage], [main], [`9532c56`], [feat: initial landing page commit], [-], [2026-09-16],
    [tux-squad/smartfinance-drive-platform], [main], [`ed259bc`], [feat(catalog): add hybrid fuzzy search (Levenshtein + Trigram) and Fallback Ampliado to vehicles catalog], [-], [2026-09-14],
    [tux-squad/smartfinance-drive-platform], [main], [`a79803f`], [feat(openapi): configure OpenAPI documentation bean with JWT Bearer SecurityScheme for Swagger UI], [-], [2026-09-12],
    [tux-squad/smartfinance-drive-platform], [main], [`d957e21`], [feat(db): add Flyway migration dependency and V1 billing schema migration script], [-], [2026-09-12],
    [tux-squad/smartfinance-drive-platform], [main], [`eeb7283`], [feat(billing): add Stripe Checkout Session endpoint and document manual invoice payment shortcut], [-], [2026-09-12],
    [tux-squad/smartfinance-drive-platform], [main], [`a0a1f17`], [feat(iam): add request financial institution role endpoint with SUNAT CIIU verification], [-], [2026-09-12],
    [tux-squad/smartfinance-drive-platform], [main], [`a6c67d1`], [feat(partners): add timeouts, caching and structured error handling to sunat ruc verifier service], [-], [2026-09-12],
    [tux-squad/smartfinance-drive-platform], [main], [`191992e`], [feat(shared): enable spring caching and add rate limiting to sunat ruc lookup endpoints], [-], [2026-09-12],
    [tux-squad/smartfinance-drive-mobile-app], [develop], [`f142f42`], [Document and prepare SmartFinance Drive mobile app], [-], [2026-09-19],
    [tux-squad/smartfinance-drive-mobile-app], [develop], [`4a7a833`], [feat: removal of unnecessary mds], [-], [2026-09-19],
    [tux-squad/smartfinance-drive-platform], [develop], [`14bd809`], [feat(sunat): add Factiliza API fallback for SUNAT RUC verification when Chequea fails], [-], [2026-10-09],
    [tux-squad/smartfinance-drive-platform], [develop], [`85676be`], [fix(cache): fix SpEL expression in `@Cacheable` annotation for DNI and RUC verification services], [-], [2026-10-09],
    [tux-squad/smartfinance-drive-platform], [develop], [`c7d574c`], [test(iam): add comprehensive unit and integration tests for email verification flow], [-], [2026-10-03],
    [tux-squad/smartfinance-drive-platform], [develop], [`a961526`], [feat(iam): expose public email verification send and verify endpoints], [-], [2026-10-03],
    [tux-squad/smartfinance-drive-platform], [develop], [`227f28c`], [feat(iam): implement email verification domain aggregate, session repository, and command service], [-], [2026-10-03],
    [tux-squad/smartfinance-drive-mobile-app], [develop], [`6103244`], [fix: resolve merge conflicts and restore debug build], [-], [2026-10-10],
    [tux-squad/smartfinance-drive-mobile-app], [develop], [`9aef325`], [feat: delete mds], [-], [2026-10-10],
    [tux-squad/smartfinance-drive-mobile-app], [develop], [`dc3a778`], [feat: code refactoring, addition of real endpoints], [-], [2026-10-10],
  )]
  , kind: table
  )

=== 5.2.2. Implemented Landing Page Evidence
<implemented-landing-page-evidence>
Durante el Sprint 1, se implementó exitosamente la #strong[Landing Page de SmartFinance Drive] utilizando #strong[HTML5, CSS3 y JavaScript (Vanilla)], cumpliendo estrictamente con el diseño previamente definido y los requisitos del proyecto. Este sitio web representa la cara pública del proyecto, desplegado eficientemente a través de #strong[Vercel] para garantizar una alta disponibilidad y tiempos de carga rápidos.

La landing page funciona como el punto de entrada principal, presentando la identidad visual de la marca y explicando de forma interactiva el valor del ecosistema para conectar a compradores con concesionarias de vehículos en un solo lugar.

A continuación, se presentan las capturas de pantalla del producto real en funcionamiento:

#strong[\1. Home / Hero Section]

La pantalla inicial presenta la propuesta de valor principal #strong["Tu próximo auto está más cerca"], junto con botones de llamado a la acción claros (#strong["Explorar vehículos"] y #strong["Soy concesionaria"]) y una barra de navegación superior (#emph[Sticky Navbar]) que incluye un selector de idioma.

#figure(image("../../assets/images/Chapter-5/LandingPage-1.png", alt: "Landing Page 1"),
  caption: [
    Landing Page 1
  ]
)

#strong[\2. Sección del Problema (Acordeón Interactivo)]

Se implementó un componente de acordeón interactivo en JavaScript que desglosa las fricciones del proceso actual de búsqueda y comercialización de vehículos, permitiendo al usuario desplegar preguntas como #strong["Qué problema existe"] o #strong["Cuándo ocurre"].

#figure(image("../../assets/images/Chapter-5/LandingPage-2.png", alt: "Landing Page 2"),
  caption: [
    Landing Page 2
  ]
)

#strong[\3. Perfiles y Segmentos Objetivo]

Se implementó un carrusel interactivo estructurado con botones de navegación que detalla los tres perfiles de la plataforma. En la imagen se aprecia la vista enfocada en la oferta B2B para #strong["Concesionarias de autos usados"], detallando sus puntos de dolor y necesidades.

#figure(image("../../assets/images/Chapter-5/LandingPage-3.png", alt: "Landing Page 3"),
  caption: [
    Landing Page 3
  ]
)

#strong[\4. Membresías B2B (Pricing)]

Se desarrolló una grilla de planes estructurada con #strong[CSS Grid] y convención #strong[BEM]. Esta sección muestra claramente el modelo de negocio para las concesionarias, resaltando visualmente en el centro la tarjeta del #strong["Panel de gestión B2B"], aplicable a ambos planes de venta (#strong[Nueva] y #strong[Usada]).

#figure(image("../../assets/images/Chapter-5/LandingPage-4.png", alt: "Landing Page 4"),
  caption: [
    Landing Page 4
  ]
)

#strong[\5. Equipo (Team Slider)]

Se presenta a los miembros del equipo #emph[tux-squad]. Se implementó un slider horizontal arrastrable (#emph[draggable]) con JavaScript que permite visualizar las fotografías, nombres, códigos universitarios y roles de los estudiantes de Ingeniería de Software involucrados en el desarrollo.

#figure(image("../../assets/images/Chapter-5/LandingPage-5.png", alt: "Landing Page 5"),
  caption: [
    Landing Page 5
  ]
)

#strong[URL de Despliegue en Producción]

La Landing Page se encuentra desplegada y disponible en producción mediante #strong[Vercel]:

- #strong[Enlace web activo:] #link("https://smartfinance-drive-landingpage.vercel.app/")

=== 5.2.3. Implemented Frontend-Web Application Evidence
<implemented-frontend-web-application-evidence>
Durante los Sprints 1 y 2, se desarrolló la aplicación web responsiva de #strong[SmartFinance Drive] utilizando el framework #strong[Vue.js 3] con Composition API, TypeScript, Vite, Pinia para el manejo reactivo del estado global y Vue Router para el enrutamiento protegido por tokens JWT.

La aplicación concentra las funcionalidades orientadas a los cuatro roles del ecosistema (compradores, concesionarias, entidades financieras y administradores), incluyendo autenticación, exploración de vehículos con filtros avanzados, visualización de fichas detalladas y simulación crediticia con el método francés.

- #strong[Repositorio Web:] #link("https://github.com/tux-squad/smartfinance-drive-webapp")
- #strong[Despliegue en producción (Vercel):] #link("https://smartfinance-drive-webapp.vercel.app/")

#strong[Evidencias de la aplicación web en producción:]

#strong[Log In View]

#figure(image("../../assets/images/Chapter-5/FrontEnd-1.png", alt: "FrontEnd_1"),
  caption: [
    FrontEnd\_1
  ]
)

#strong[Account creation view]

#figure(image("../../assets/images/Chapter-5/FrontEnd-2.png", alt: "FrontEnd_2"),
  caption: [
    FrontEnd\_2
  ]
)

#strong[Catalogue view]

#figure(image("../../assets/images/Chapter-5/FrontEnd-3.png", alt: "FrontEnd_3"),
  caption: [
    FrontEnd\_3
  ]
)

=== 5.2.4. Acuerdo de Servicio - SaaS
<acuerdo-de-servicio---saas>
Este acuerdo establece los términos de uso de la plataforma #strong[SmartFinance Drive] para las concesionarias aliadas (#strong[SaaS Agreement]).

- #strong[Propiedad Intelectual:] tux-squad mantiene la propiedad intelectual de la plataforma, otorgando a las concesionarias una licencia de uso mediante suscripción mensual. Se garantiza el acceso al panel B2B, herramientas de simulación y gestión de leads, sin derecho a replicar o extraer el código fuente.
- #strong[Compromiso de Disponibilidad (SLA):] Nos comprometemos a mantener el catálogo y los Web Services operativos un #strong[99.9 % del tiempo], asegurando que las integraciones con pasarelas (Stripe) y validaciones (SUNAT) funcionen ininterrumpidamente para no perder prospectos comerciales.
- #strong[Seguridad y Resguardo de Datos:] Garantizamos la protección de las credenciales, historiales crediticios de los compradores y datos de inventario mediante protocolos JWT y encriptación.
- #strong[Uso Aceptable:] SmartFinance Drive se reserva el derecho de dar de baja publicaciones de vehículos fraudulentos, con información engañosa o que incumplan las normativas de financiamiento vigentes.

=== 5.2.5. Implemented Native-Mobile Application Evidence
<implemented-native-mobile-application-evidence>
Durante el Sprint 1, se desarrolló la primera versión funcional de la aplicación nativa #strong[SmartFinance Drive] para Android, implementada en #strong[Kotlin] con #strong[Jetpack Compose] y una arquitectura modular orientada a separar responsabilidades por dominio y capa de presentación. La app incluye módulos de #strong[IAM, catálogo, financiación, perfiles, configuración y navegación principal]. Se incorporó consumo de APIs REST mediante #strong[Retrofit] y #strong[OkHttp], además de manejo seguro de autenticación con almacenamiento local de tokens. El alcance de la aplicación móvil está restringido exclusivamente al #strong[consumidor interesado en adquirir un vehículo (comprador)], permitiéndole iniciar sesión, registrar cuentas, explorar vehículos, consultar detalles, realizar pre-evaluaciones y simulaciones crediticias y gestionar su información de perfil; los flujos de concesionarias y entidades financieras se gestionan únicamente en la aplicación web.

- #strong[Repositorio GitHub:] #link("https://github.com/tux-squad/smartfinance-drive-mobile-app")
- #strong[Stack tecnológico:] Kotlin, Jetpack Compose, Material 3, Retrofit, OkHttp, Gradle, Android Studio.
- #strong[Módulos implementados:] IAM, Catalog, Financing, Profiles, Settings, Shared, Core.
- #strong[Evidencia de funcionalidades (alcance exclusivo de consumidor interesado en auto):]
  - Pantalla de Login y Registro de usuarios.
  - Catálogo de vehículos con vista de listado y filtros.
  - Detalle del vehículo con información relevante y acceso a simulación.
  - Pre-evaluación y simulación crediticia para consumidores interesados en adquirir un vehículo.
  - Perfil de usuario, configuración y navegación principal del comprador.

La aplicación móvil fue desarrollada como una solución nativa para Android, priorizando una experiencia visual moderna y un flujo de navegación sencillo e intuitivo para el usuario final. La estructura del proyecto refleja una organización por dominios funcionales, lo que facilita la escalabilidad y la futura integración con nuevos servicios del ecosistema SmartFinance Drive.

#strong[Evidencia visual de la aplicación móvil]

#box(image("../../assets/images/Chapter-5/mobile1.jpeg", alt: "Mobile App 1")) #box(image("../../assets/images/Chapter-5/mobile2.jpeg", alt: "Mobile App 1")) #box(image("../../assets/images/Chapter-5/mobile3.jpeg", alt: "Mobile App 1")) #box(image("../../assets/images/Chapter-5/mobile4.jpeg", alt: "Mobile App 1"))

=== 5.2.6. Implemented RESTful API and/or Serverless Backend Evidence
<implemented-restful-api-andor-serverless-backend-evidence>
El backend de SmartFinance Drive está desarrollado utilizando el framework Spring Boot (Java), estructurado bajo un diseño de Bounded Contexts (IAM, Catalog, Partners, Financing, Billing) y desplegado de manera continua en la plataforma de alojamiento en la nube Render.

- #strong[Persistencia y Migraciones:] Se utiliza PostgreSQL como base de datos relacional para garantizar la consistencia transaccional de los usuarios, el inventario de vehículos y el registro de simulaciones crediticias. El control de versiones y la evolución del esquema de la base de datos se gestionan de forma automatizada mediante scripts de Flyway.
- #strong[Seguridad:] Implementación de Spring Security respaldado por un esquema de tokens JWT (JSON Web Tokens) Bearer. Esto permite la autenticación sin estado (stateless) y una autorización granular basada en los roles del ecosistema (Comprador, Concesionaria, Entidad Financiera y Administrador).
- #strong[Integraciones y Lógica de Negocio:] El servidor cuenta con un motor de búsqueda difusa híbrida (Levenshtein + Trigram) para el catálogo, y se conecta síncronamente con servicios de terceros como la SUNAT para la validación de RUCs (con estrategias de #emph[caching] y #emph[rate limiting]) y Stripe Checkout para la facturación recurrente B2B.
- #strong[Enlace base de la API en Producción:] #link("https://smartfinance-drive-platform.onrender.com")

=== 5.2.7. RESTful API documentation
<restful-api-documentation>
Aquí se presenta el backend del proyecto completamente desplegado y documentado siguiendo el estándar de especificación OpenAPI (v3) a través de la interfaz gráfica de Swagger UI. Esta herramienta permite visualizar, comprender y probar de forma interactiva todos los endpoints de la API RESTful directamente desde el navegador web.

#figure(image("../../assets/images/Chapter-5/Swager-1.png", alt: "Swager 1"),
  caption: [
    Swager 1
  ]
)

#figure(image("../../assets/images/Chapter-5/Swager-2.png", alt: "Swager 2"),
  caption: [
    Swager 2
  ]
)

#figure(image("../../assets/images/Chapter-5/Swager-3.png", alt: "Swager 3"),
  caption: [
    Swager 3
  ]
)

#figure(image("../../assets/images/Chapter-5/Swager-4.png", alt: "Swager 4"),
  caption: [
    Swager 4
  ]
)

#figure(image("../../assets/images/Chapter-5/Swager-5.png", alt: "Swager 5"),
  caption: [
    Swager 5
  ]
)

#figure(image("../../assets/images/Chapter-5/Swager-6.png", alt: "Swager 6"),
  caption: [
    Swager 6
  ]
)

#figure(image("../../assets/images/Chapter-5/Swager-7.png", alt: "Swager 7"),
  caption: [
    Swager 7
  ]
)

#figure(image("../../assets/images/Chapter-5/Swager-8.png", alt: "Swager 8"),
  caption: [
    Swager 8
  ]
)

#figure(image("../../assets/images/Chapter-5/Swager-9.png", alt: "Swager 9"),
  caption: [
    Swager 9
  ]
)

=== 5.2.8. Team Collaboration Insights
<team-collaboration-insights>
- #strong[Landing Page]

#figure(image("../../assets/images/Chapter-5/TeamCollaborationInsightsLanding-1.png", alt: "Team Collaboration Insights 1 - Landing"),
  caption: [
    Team Collaboration Insights 1 - Landing
  ]
)

- #strong[Backend]

#figure(image("../../assets/images/Chapter-5/TeamCollaborationInsightsBackend-1.png", alt: "Team Collaboration Insights 1 - Backend"),
  caption: [
    Team Collaboration Insights 1 - Backend
  ]
)

#figure(image("../../assets/images/Chapter-5/TeamCollaborationInsightsBackend-2.png", alt: "Team Collaboration Insights 2 - Backend"),
  caption: [
    Team Collaboration Insights 2 - Backend
  ]
)

- #strong[Frontend]

#figure(image("../../assets/images/Chapter-5/TeamCollaborationInsightsFrontend-1.png", alt: "Team Collaboration Insights 1 - Frontend"),
  caption: [
    Team Collaboration Insights 1 - Frontend
  ]
)

#figure(image("../../assets/images/Chapter-5/TeamCollaborationInsightsFrontend-2.png", alt: "Team Collaboration Insights 2 - Frontend"),
  caption: [
    Team Collaboration Insights 2 - Frontend
  ]
)

== 5.3. Video About-the-Product
<video-about-the-product>
El equipo #strong[tux-squad] produjo el video demostrativo #strong[About-the-Product] de #strong[SmartFinance Drive], en el que se expone la problemática de fragmentación e incertidumbre financiera del mercado automotriz, seguida de una demostración funcional del ecosistema implementado: la Landing Page promocional (`smartfinance-drive-landingpage`), la aplicación web responsiva (`smartfinance-drive-webapp`), la gestión de inventario B2B para concesionarias, la exploración del catálogo de vehículos nuevos y usados, la pre-evaluación crediticia, la simulación de crédito vehicular con método francés y la comparación multi-banco soportada por la API RESTful en Spring Boot (`smartfinance-drive-platform`).

- #strong[Duración:] 01:02
- #strong[Enlace en Microsoft Stream / OneDrive:] #link("https://upcedupe-my.sharepoint.com/:v:/g/personal/u20231b120_upc_edu_pe/IQCiIrxiigojTL50is6BsCv0AVvRZbQKkRdem_S82pVe6_Q?nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJPbmVEcml2ZUZvckJ1c2luZXNzIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXciLCJyZWZlcnJhbFZpZXciOiJNeUZpbGVzTGlua0NvcHkifX0&e=5SwUta")[Ver video en OneDrive / Microsoft Stream]
- #strong[Enlace en YouTube:] #link("https://youtu.be/W6z82nCCfKE")

#figure(image("../../assets/images/Chapter-6/abouttheproduct.png", alt: "Video About-the-Product"),
  caption: [
    Video About-the-Product
  ]
)
