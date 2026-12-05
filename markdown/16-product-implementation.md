# Capítulo V: Product Implementation

## 5.1. Software Configuration Management

### 5.1.1. Software Development Environment Configuration

En esta sección se presentan las principales herramientas utilizadas durante el desarrollo de **SmartFinance Drive**, organizadas según las actividades de UX/UI Design, arquitectura, modelado, gestión del producto y desarrollo de software.

**Product UX/UI Design**

Esta área comprende las actividades relacionadas con el análisis de usuarios, definición de experiencias, diseño de interfaces y validación de los flujos de interacción de SmartFinance Drive.

- **Canvas:** herramienta utilizada para desarrollar el **Lean UX Canvas**, permitiendo organizar el problema, los usuarios objetivo, las soluciones propuestas y las hipótesis que orientan el desarrollo del producto.

- **UxPressia:** plataforma utilizada para representar y analizar la experiencia de los usuarios. Se empleó para elaborar:
    - User Personas.
    - User Task Matrix.
    - User Journey Mapping.
    - Empathy Mapping.
    - Impact Mapping.

- **Miro:** herramienta colaborativa utilizada para representar visualmente los escenarios del producto. Se empleó principalmente para:
    - As-is Scenario Mapping.
    - To-Be Scenario Mapping.

- **Figma:** herramienta de diseño colaborativo utilizada para la elaboración de **Wireframes, Mock-ups y Prototypes**. Permitió representar las interfaces de SmartFinance Drive antes de su implementación y validar la estructura visual de las diferentes pantallas.

- **Overflow:** herramienta utilizada para desarrollar **Wireflows y User Flows**, permitiendo representar las rutas de navegación y las interacciones principales que puede realizar un usuario dentro de la plataforma.

**Software Architecture & Modeling**

Esta área comprende las herramientas utilizadas para definir y documentar la arquitectura y estructura interna de SmartFinance Drive.

- **DLS Editor / Structurizr:** herramientas utilizadas para la elaboración de los diagramas de arquitectura de software, incluyendo:
    - Software Architecture Context Diagram.
    - Software Architecture Container Diagrams.
    - Software Architecture Components Diagrams.

- **UML:** utilizado para representar los elementos relacionados con el diseño orientado a objetos y el diseño de la base de datos. Entre los principales artefactos desarrollados se encuentran:
    - Class Diagrams.
    - Class Dictionary.
    - Relational/Non-Relational Database Diagram.

**Product Management**

- **Jira:** herramienta utilizada para administrar el **Product Backlog**, organizar las historias de usuario y realizar el seguimiento de las actividades planificadas para los diferentes Sprints del proyecto.

**Software Development**

El desarrollo de SmartFinance Drive se divide principalmente en la **Landing Page, Frontend Web Application, Backend y Native Mobile Application**, utilizando tecnologías específicas para cada componente.

- **Landing Page:**
    - **HTML5:** utilizado para estructurar el contenido de la página.
    - **CSS3:** utilizado para definir los estilos y presentación visual.
    - **JavaScript:** utilizado para implementar la interacción y comportamiento dinámico.
    - **Material Design:** utilizado como referencia para los principios visuales y de diseño de la interfaz.

- **Frontend Web Application:**
    - **Vue Framework:** utilizado como framework principal para el desarrollo de la aplicación web.
    - **HTML5:** utilizado para la estructura de las interfaces.
    - **CSS3:** utilizado para los estilos y diseño visual.
    - **JavaScript:** utilizado para implementar la lógica e interactividad del frontend.
    - **PrimeVue:** utilizado como biblioteca de componentes de interfaz de usuario.
    - **Material Design:** utilizado como referencia para mantener una interfaz consistente y orientada a la usabilidad.

- **Backend:**
    - **Java 17:** utilizado como lenguaje principal para el desarrollo del backend, proporcionando tipado estático estricto, alto rendimiento y soporte empresarial.
    - **Spring Boot:** framework principal utilizado para implementar los microservicios y servicios RESTful, inyección de dependencias y configuración del servidor web.
    - **Spring Data JPA / Hibernate:** framework ORM utilizado para la persistencia de datos y el mapeo objeto-relacional entre las entidades de dominio y PostgreSQL.
    - **Spring Security + JWT:** componentes encargados de la autenticación sin estado (stateless) y autorización basada en roles (RBAC) para proteger los endpoints.
    - **Flyway:** herramienta de migración y versionado de base de datos para mantener la consistencia del esquema relacional en cada despliegue.
    - **Maven:** utilizado como gestor de dependencias, automatización de construcción y empaquetado del artefacto backend.

- **Native Mobile Application:**
    - **Android / Kotlin:** utilizado para el desarrollo de la aplicación móvil nativa para dispositivos Android.
    - **Jetpack Compose:** utilizado para la construcción de interfaces declarativas y reactivas.
    - **Material 3:** aplicado como sistema visual para mantener consistencia, accesibilidad y diseño moderno en la UI.
    - **Retrofit + OkHttp:** utilizados para la comunicación con la API REST del backend y la gestión de llamadas HTTP.
    - **Gradle / Android Studio:** utilizados para la configuración del proyecto, dependencias y ejecución del entorno de desarrollo móvil.
    - **MVVM / Clean Architecture Style:** utilizado como enfoque estructural para separar la lógica de negocio, los casos de uso y la capa de presentación.
    - **Auth + Catalog + Financing + Profiles + Settings:** módulos implementados para cubrir la autenticación de usuarios, catálogo de vehículos, simulación y preevaluación crediticia, perfiles y configuración.

**Database & Authentication**

- **PostgreSQL (Aiven):** sistema gestor de bases de datos relacional administrado en la nube utilizado para la persistencia íntegra de usuarios, vehículos, simulaciones y solicitudes de financiamiento.

- **Spring Data JPA / Hibernate:** ORM utilizado para interactuar con PostgreSQL mediante repositorios fuertemente tipados, facilitando transacciones seguras y optimización de consultas.

- **Spring Security + JWT:** arquitectura de autenticación y autorización basada en JSON Web Tokens, que valida la identidad del usuario y sus permisos de acceso en cada petición HTTP sin requerir almacenamiento de sesiones en servidor.

**Development Environment**

- **Git:** utilizado para el control de versiones del código fuente y el seguimiento de los cambios realizados durante el desarrollo.

- **GitHub:** plataforma utilizada para alojar los repositorios, gestionar el código fuente y facilitar la colaboración entre los integrantes del equipo.

- **IntelliJ IDEA:** entorno de desarrollo utilizado para trabajar principalmente con los componentes relacionados con el backend y la lógica de programación.

- **Antigravity IDE:** herramienta utilizada como apoyo durante las actividades de desarrollo y programación.

- **GitFlow Helper:** herramienta utilizada para facilitar la gestión del flujo de ramas basado en GitFlow.

### 5.1.2. Source Code Management

Para gestionar el código fuente de **SmartFinance Drive**, el equipo utiliza **Git** para el control de versiones y **GitHub** como plataforma de almacenamiento y colaboración.

**Enlace Organización tux-squad:** [https://github.com/tux-squad](https://github.com/tux-squad)

**Repositorios GitHub:**

* **Backend Services (Spring Boot):** [https://github.com/tux-squad/smartfinance-drive-platform](https://github.com/tux-squad/smartfinance-drive-platform)
* **Web Application (Vue.js):** [https://github.com/tux-squad/smartfinance-drive-webapp](https://github.com/tux-squad/smartfinance-drive-webapp)
* **Landing Page:** [https://github.com/tux-squad/smartfinance-drive-landingpage](https://github.com/tux-squad/smartfinance-drive-landingpage)
* **Native Mobile Application:** [https://github.com/tux-squad/smartfinance-drive-mobile-app](https://github.com/tux-squad/smartfinance-drive-mobile-app)
* **Project Report & Documentación:** [https://github.com/tux-squad/smartfinance-drive-project-report](https://github.com/tux-squad/smartfinance-drive-project-report)

**GitFlow Workflow**

El proyecto utiliza **GitFlow** para organizar el desarrollo mediante diferentes tipos de ramas:

| Rama | Uso |
| :--- | :--- |
| `main` | Versiones estables. |
| `develop` | Integración del desarrollo. |
| `feature/*` | Desarrollo de nuevas funcionalidades. |
| `release/*` | Preparación de nuevas versiones. |
| `hotfix/*` | Correcciones urgentes. |

Las ramas de funcionalidades siguen la estructura:

```text
feature/nombre-de-la-funcionalidad
```

**Conventional Commits**

Los commits siguen **Conventional Commits** para mantener un historial organizado:

| Tipo | Uso |
| :--- | :--- |
| `feat` | Nueva funcionalidad. |
| `fix` | Corrección de errores. |
| `docs` | Documentación. |
| `refactor` | Reestructuración del código. |
| `test` | Pruebas. |
| `chore` | Mantenimiento. |

### 5.1.3. Source Code Style Guide & Conventions

En esta sección, establecemos las convenciones y reglas para el estilo del código y convenciones de programación que usamos para la creación de la landing page y la plataforma web de SmartFinance Drive. Aplicamos estas prácticas con el fin de garantizar la coherencia, legibilidad y calidad del código durante el desarrollo del ecosistema digital.

En este proyecto, empleamos HTML5, CSS3 y Vanilla JavaScript puro para desarrollar la landing page estática, utilizando una arquitectura CSS basada en variables y convención BEM para el diseño responsivo sin depender de frameworks pesados. Por otro lado, utilizamos **Vue.js** (junto con TypeScript) para la aplicación web principal (el portal B2C y B2B). Utilizamos Gherkin para los casos de prueba del proyecto.

**Nomenclatura y Convenciones Generales**
Los nombres asignados a variables, funciones, clases y elementos se definirán en idioma inglés, procurando que tengan relación directa con las secciones y funcionalidades de la plataforma. Se evitará el uso inconsistente de mayúsculas y minúsculas, priorizando:

* `camelCase` para variables y funciones en JavaScript/TypeScript.
* `PascalCase` para los componentes de Vue (Single-File Components, ej. `VehicleCard.vue`) e interfaces.
* `kebab-case` para CSS.

Ejemplo:

```css
.site-header {} /* Buena práctica para sección principal */
.pricing-card {} /* Buena práctica para tarjetas de membresías */
.feature-slide {} /* Buena práctica para slider de características */
```

**Sangría e Identación**
Utilizamos 4 espacios para la sangría en lugar de tabulaciones en los archivos HTML, CSS y JS de la landing page, y 2 espacios para los componentes `.vue` de la aplicación web, siguiendo la *Vue Style Guide* oficial para mantener consistencia.

**HTML5 - Estructura para Landing Page SmartFinance Drive**

**Document Type:** Utilizamos `<!DOCTYPE html>` para HTML5.

**Etiquetas Semánticas:** Empleamos etiquetas semánticas apropiadas para la estructura de la landing page:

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

**Atributos Semánticos y de Accesibilidad:**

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

**CSS3 - Estilos para Landing Page**

**Variables CSS para Consistencia:**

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

**Vanilla JavaScript - Funcionalidades de Landing Page**

**Convenciones para Interactividad:**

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

**TypeScript y Vue.js - Arquitectura de la Web App**

Para el desarrollo del frontend de la aplicación principal (Dashboard de concesionarias y panel de comprador), nos adherimos a la *Vue Style Guide*. Utilizamos el *Composition API* con `<script setup>` para encapsular la lógica y *Pinia* para la gestión del estado global.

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

**Gherkin - Casos de Prueba para el Proyecto**
Aplicamos las siguientes convenciones para los escenarios de prueba BDD:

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

### 5.1.4. Software Deployment Configuration

En esta sección presentamos los pasos que seguimos para desplegar los proyectos incluidos en este trabajo:

**Landing Page:**
Para el despliegue de la landing page, escogimos **Vercel**, un servicio de hosting en la nube especializado en experiencias frontend que permite publicar sitios web estáticos directamente desde repositorios de GitHub. Esta alternativa nos permitió centralizar el código fuente (HTML, CSS, JS) en un mismo entorno, facilitando el control de versiones y asegurando que cada actualización realizada en el repositorio se refleje automáticamente en el sitio publicado con tiempos de carga óptimos gracias a su CDN (Content Delivery Network).

**Base de Datos:**
Para el despliegue de la base de datos relacional de la plataforma, optamos por **Aiven PostgreSQL** como servicio administrado. Esta solución simplifica el aprovisionamiento, permitiendo crear instancias de PostgreSQL en la nube con alta disponibilidad, copias de seguridad automáticas y monitoreo integrado, facilitando la protección del inventario vehicular y los datos transaccionales del sistema.

**Backend:**
El backend fue desplegado en **Render** mediante contenedores Docker, aprovechando la facilidad que ofrece esta plataforma para alojar APIs y Web Services dentro de un entorno escalable y de alta disponibilidad. Para ello, conectamos el repositorio del backend a los Web Services de Render, el cual detecta automáticamente el código, ejecuta el `Dockerfile` y realiza el despliegue correspondiente bajo el dominio `smartfinance-drive-platform.onrender.com`. De este modo, pudimos definir las variables de entorno (como parámetros de JWT y cadenas de conexión a Aiven PostgreSQL) directamente desde el panel de la plataforma, beneficiándonos de certificados SSL integrados, despliegues continuos (CI/CD) y monitoreo en tiempo real.

**Frontend (Vue.js Web Application):**
Para el despliegue de la aplicación web principal (el portal B2C y B2B desarrollado en **Vue.js**), también elegimos **Vercel**, aprovechando su excelente integración nativa con frameworks de Single Page Applications (SPA). Esta plataforma automatiza el proceso de compilación (`npm run build`) mediante herramientas como Vite, de manera que cada *Pull Request* genera una vista previa, y cada *merge* a la rama principal genera una nueva versión estable de la aplicación en producción. Además, Vercel gestiona automáticamente el enrutamiento del lado del cliente (Vue Router) mediante configuraciones de reescritura (`rewrites`) para asegurar que la navegación entre las vistas (ej. inventario, panel de prospectos) funcione correctamente sin devolver errores 404.

* **Enlace web activo:** [https://smartfinance-drive-webapp.vercel.app/](https://smartfinance-drive-webapp.vercel.app/)

## 5.2. Product Implementation & Deployment

En esta sección se documenta la gestión del tiempo, tareas y recursos mediante el marco de trabajo Scrum para el desarrollo del ecosistema SmartFinance Drive. **Cabe resaltar que todas las User Stories abordadas, desarrolladas y verificadas a lo largo de los Sprints van dirigidas a la versión Web del producto (Landing Page promocional y Aplicación Web desarrollada en Vue.js con soporte del backend RESTful en Spring Boot).**

### 5.2.1. Sprint Backlogs

**Sprint 1**


**Sprint Planning 1**


En este primer hito, el equipo definió como objetivo principal sentar las bases arquitectónicas de la plataforma y desarrollar la interfaz responsiva inicial de la Landing Page promocional para presentar el valor del producto al mercado.

| Sprint # | Sprint 1 |
| :--- | :--- |
| **Date** | 2026-09-13 |
| **Time** | 03:00 PM |
| **Location** | Reunión Virtual - Discord |
| **Prepared By** | Machacca Soto, Aldo Jeanfranco |
| **Attendees** | Castillo Yataco, Mauricio Sebastian / Cotrina Siclla, Sofia Alessandra / Jonseck Choque, Oliver / Machacca Soto, Aldo Jeanfranco / Acosta Elera, Abraam Bernabe |
| **Sprint 0 Review Summary** | Configuración inicial de repositorios en GitHub, elección del stack tecnológico (Vue.js, Java Spring Boot, PostgreSQL en Aiven, Render, Vercel) y definición preliminar del catálogo B2B. |
| **Sprint 0 Retrospective Summary** | Se identificó la necesidad de automatizar la validación de código (Linters) antes de realizar *Push* a la rama `develop` para evitar conflictos tempranos. |
| **Sprint 1 Goal** | Our focus is on establishing core microservices architecture and a responsive presentation for the landing page. We believe it delivers a solid foundation and clear business scope to potential clients (dealers and buyers). This will be confirmed when a user successfully views the unified catalog structure. |
| **Sprint 1 Velocity** | 29 Story Points |
| **Sum of Story Points** | 29 Story Points |

**Aspects Leader Collaboration**


Se estableció la matriz **LACX (Leader, Assistant, Collaborator, Executive)** para delegar responsabilidades técnicas específicas sobre los distintos componentes arquitectónicos del sistema y la documentación. Esto asegura la participación activa y estructurada de todo el equipo de ingeniería.

| **Team Member** | **GitHub Username** | **Backend Services** | **Frontend** | **Native Mobile Application** | **Software Documentation & Reporting** |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Machacca Soto, Aldo Jeanfranco | **\@MarkOne-dev** | Leader (L) | Leader (L) | Collaborator (C) | Collaborator (C) |
| Acosta Elera, Abraam Bernabe | **\@AbraamAcostae** | Collaborator (C) | Collaborator (C) | Leader (L) | Collaborator (C) |
| Cotrina Siclla, Sofia Alessandra | **\@IamAndreek** | Collaborator (C) | Collaborator (C) | Collaborator (C) | Leader (L) |
| Castillo Yataco, Mauricio Sebastian | **\@M4uricioCastillo** | Collaborator (C) | Collaborator (C) | Collaborator (C) | Collaborator (C) |
| Jonseck Choque, Oliver | **\@Olizzy-upc** | Collaborator (C) | Collaborator (C) | Collaborator (C) | Collaborator (C) |

**Sprint Backlog 1**


| **User Story Id** | **Title** | **Work-Item / Task Id** | **Title / Description** | **Estimation (Hours)** | **Assigned To** | **Status** |
| :--- | :--- | :--- | :--- | ---: | :--- | :--- |
| US-01 | Visualizar información de la plataforma | TS1-01 | Maquetar estructura HTML5/CSS3 del Hero y sección Solución de la Landing Page | 4 | Castillo Yataco, Mauricio | Done |
| US-02 | Conocer beneficios de la plataforma | TS1-02 | Construir componente interactivo de acordeón de problemas y beneficios | 3 | Castillo Yataco, Mauricio | Done |
| US-03 | Conocer beneficios de los planes para concesionarias | TS1-03 | Construir componente de Pricing Cards con convención BEM para planes B2B | 3 | Castillo Yataco, Mauricio | Done |
| US-04 | Acceder al registro | TS1-04 | Implementar script Vanilla JS para Sticky Navbar, Smooth Scroll y acceso al registro | 3 | Castillo Yataco, Mauricio | Done |
| US-16 | Buscar y filtrar vehículos por precio máximo, año de fabricación, condición y marca | TS1-05 | Desarrollar catálogo base de vehículos con filtros iniciales en la Web App (Vue) | 5 | Machacca Soto, Aldo | Done |
| US-16 | Buscar y filtrar vehículos por precio máximo, año de fabricación, condición y marca | TS1-06 | Implementar servicio de consulta y filtrado de catálogo en el backend (Spring Boot) | 4 | Machacca Soto, Aldo | Done |
| US-18 | Ver detalle de vehículo | TS1-07 | Maquetar ruta dinámica y vista de ficha detallada del vehículo en la Web App | 4 | Machacca Soto, Aldo | Done |
| US-18 | Ver detalle de vehículo | TS1-08 | Diseñar endpoint y servicio de detalle de vehículo en el backend | 4 | Machacca Soto, Aldo | Done |
| SP-01 | Investigar el cálculo de simulaciones de crédito vehicular | TS1-09 | Investigar fórmulas financieras de mercado y documentar algoritmo del método francés | 6 | Machacca Soto, Aldo | Done |
| US-19 | Crear simulación de crédito vehicular | TS1-10 | Implementar simulador base de cuotas en la Web App y servicio de cálculo | 6 | Machacca Soto, Aldo | Done |
| TS-01 | Integrar API de Factiliza para verificar DNI | TS1-11 | Configurar cliente HTTP y mapeo de datos con la API de Factiliza para verificación de DNI | 5 | Cotrina Siclla, Sofia | Done |
| TS-03 | Integrar API de Brevo para correos transaccionales y verificación de correo | TS1-12 | Implementar integración de Brevo para envío de notificaciones y verificación por correo | 4 | Cotrina Siclla, Sofia | Done |
| US-05 | Registrar cuenta y perfil personal | TS1-13 | Maquetar formulario de Sign Up B2C e integración con servicio de autenticación | 4 | Machacca Soto, Aldo | Done |
| US-05 | Registrar cuenta y perfil personal | TS1-14 | Inicializar proyecto Android con Jetpack Compose y flujo de registro móvil | 5 | Acosta Elera, Abraam | Done |
| US-07 | Iniciar sesión | TS1-15 | Implementar pantalla de Login y manejo de tokens en la aplicación móvil | 5 | Acosta Elera, Abraam | Done |

**Evidencia del Sprint Backlog 1 en Jira:**

![Sprint Backlog 1](../assets/Chapter-5/Sprint1-jira.png)

El tablero de control del Sprint 1 se encuentra disponible de manera pública en el siguiente enlace de Jira: [https://smartdrive-finance.atlassian.net/jira/software/projects/PB/boards/2/backlog](https://smartdrive-finance.atlassian.net/jira/software/projects/PB/boards/2/backlog)


**Development Evidence for Sprint Review**


La implementación en los repositorios oficiales del proyecto se rigió por el modelo GitFlow y la nomenclatura de Conventional Commits, dejando la siguiente evidencia técnica en las ramas principales de la Landing Page, Backend y aplicación móvil nativa:

| Repository | Branch | Commit Id | Commit Message | Commit Message Body | Committed on (Date) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| tux-squad/smartfinance-drive-landingpage | main | `9532c56` | feat: initial landing page commit | - | 2026-09-16 |
| tux-squad/smartfinance-drive-platform | main | `ed259bc` | feat(catalog): add hybrid fuzzy search (Levenshtein + Trigram) and Fallback Ampliado to vehicles catalog | - | 2026-09-14 |
| tux-squad/smartfinance-drive-platform | main | `a79803f` | feat(openapi): configure OpenAPI documentation bean with JWT Bearer SecurityScheme for Swagger UI | - | 2026-09-12 |
| tux-squad/smartfinance-drive-platform | main | `d957e21` | feat(db): add Flyway migration dependency and V1 billing schema migration script | - | 2026-09-12 |
| tux-squad/smartfinance-drive-platform | main | `eeb7283` | feat(billing): add Stripe Checkout Session endpoint and document manual invoice payment shortcut | - | 2026-09-12 |
| tux-squad/smartfinance-drive-platform | main | `a0a1f17` | feat(iam): add request financial institution role endpoint with SUNAT CIIU verification | - | 2026-09-12 |
| tux-squad/smartfinance-drive-platform | main | `a6c67d1` | feat(partners): add timeouts, caching and structured error handling to sunat ruc verifier service | - | 2026-09-12 |
| tux-squad/smartfinance-drive-platform | main | `191992e` | feat(shared): enable spring caching and add rate limiting to sunat ruc lookup endpoints | - | 2026-09-12 |
| tux-squad/smartfinance-drive-mobile-app | develop | `f142f42` | Document and prepare SmartFinance Drive mobile app | - | 2026-09-19 |
| tux-squad/smartfinance-drive-mobile-app | develop | `4a7a833` | feat: removal of unnecessary mds | - | 2026-09-19 |

**Sprint 2**


**Sprint Planning 2**


En este primer hito, el equipo definió como objetivo principal sentar las bases arquitectónicas de la plataforma y desarrollar la interfaz responsiva inicial de la Landing Page promocional para presentar el valor del producto al mercado.

| Sprint # | Sprint 2 |
| :--- | :--- |
| **Date** | 2026-09-27 |
| **Time** | 04:00 PM |
| **Location** | Reunión Virtual - Discord |
| **Prepared By** | Machacca Soto, Aldo Jeanfranco |
| **Attendees** | Castillo Yataco, Mauricio Sebastian / Cotrina Siclla, Sofia Alessandra / Jonseck Choque, Oliver / Machacca Soto, Aldo Jeanfranco / Acosta Elera, Abraam Bernabe |
| **Sprint 1 Review Summary** | . |
| **Sprint 1 Retrospective Summary** | . |
| **Sprint 2 Goal** | Our focus is on establishing core microservices architecture and a responsive presentation for the landing page. We believe it delivers a solid foundation and clear business scope to potential clients (dealers and buyers). This will be confirmed when a user successfully views the unified catalog structure. |
| **Sprint 1 Velocity** | 29 Story Points |
| **Sum of Story Points** | 29 Story Points |

**Aspects Leader Collaboration**


Se estableció la matriz **LACX (Leader, Assistant, Collaborator, Executive)** para delegar responsabilidades técnicas específicas sobre los distintos componentes arquitectónicos del sistema y la documentación. Esto asegura la participación activa y estructurada de todo el equipo de ingeniería.

| **Team Member** | **GitHub Username** | **Backend Services** | **Frontend** | **Native Mobile Application** | **Software Documentation & Reporting** |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Machacca Soto, Aldo Jeanfranco | **\@MarkOne-dev** | Leader (L) | Leader (L) | Collaborator (C) | Collaborator (C) |
| Acosta Elera, Abraam Bernabe | **\@AbraamAcostae** | Collaborator (C) | Collaborator (C) | Leader (L) | Collaborator (C) |
| Cotrina Siclla, Sofia Alessandra | **\@IamAndreek** | Collaborator (C) | Collaborator (C) | Collaborator (C) | Leader (L) |
| Castillo Yataco, Mauricio Sebastian | **\@M4uricioCastillo** | Collaborator (C) | Collaborator (C) | Collaborator (C) | Collaborator (C) |
| Jonseck Choque, Oliver | **\@Olizzy-upc** | Collaborator (C) | Collaborator (C) | Collaborator (C) | Collaborator (C) |

**Sprint Backlog 2**


Durante el Sprint 2, el equipo se enfocó en implementar los módulos de gestión de perfiles, inventario de vehículos, publicación, consulta y eliminación de simulaciones, evaluación de solicitudes de crédito e integraciones externas.

| **User Story Id** | **Title** | **Work-Item / Task Id** | **Title / Description** | **Estimation (Hours)** | **Assigned To** | **Status** |
| :--- | :--- | :--- | :--- | ---: | :--- | :--- |
| US-06 | Verificar correo electrónico | TS2-01 | Diseñar y maquetar pantalla de verificación de código/OTP en la App Web (Vue) | 3 | Machacca Soto, Aldo | Done |
| US-06 | Verificar correo electrónico | TS2-02 | Implementar lógica de reenvío de código y expiración de tokens en el backend | 4 | Machacca Soto, Aldo | Done |
| US-09 | Visualizar perfil | TS2-03 | Maquetar vista de perfil de usuario en la App Web | 3 | Jonseck Choque, Oliver | Done |
| US-09 | Visualizar perfil | TS2-04 | Crear endpoint para consultar datos de cuenta y roles desde base de datos | 4 | Machacca Soto, Aldo | Done |
| US-10 | Editar perfil | TS2-05 | Desarrollar formularios reactivos de edición de datos personales con validación en Vue | 4 | Jonseck Choque, Oliver | Done |
| US-10 | Editar perfil | TS2-06 | Implementar servicio en backend para actualizar campos e informar errores de data | 4 | Machacca Soto, Aldo | Done |
| US-11 | Listar inventario de vehículos | TS2-07 | Diseñar interfaz de inventario de vehículos para concesionarias en la Web App | 4 | Jonseck Choque, Oliver | Done |
| US-11 | Listar inventario de vehículos | TS2-08 | Implementar consulta de inventario por concesionaria en el backend | 4 | Machacca Soto, Aldo | Done |
| US-12 | Registrar vehículo | TS2-09 | Maquetar formulario de registro de nueva unidad en el panel de concesionarias | 5 | Jonseck Choque, Oliver | Done |
| US-12 | Registrar vehículo | TS2-10 | Desarrollar endpoint de registro de vehículo con validación de datos en el backend | 5 | Machacca Soto, Aldo | Done |
| US-13 | Publicar vehículo | TS2-11 | Implementar acción de publicación y cambio de visibilidad en el catálogo | 3 | Jonseck Choque, Oliver | Done |
| US-13 | Publicar vehículo | TS2-12 | Desarrollar lógica de publicación y estado de vehículos en el backend | 4 | Machacca Soto, Aldo | Done |
| US-14 | Editar vehículo publicado | TS2-13 | Desarrollar vista de edición de campos comerciales y técnicos del vehículo | 4 | Jonseck Choque, Oliver | Done |
| US-14 | Editar vehículo publicado | TS2-14 | Integrar servicio en backend para actualización de datos del vehículo | 4 | Machacca Soto, Aldo | Done |
| US-15 | Eliminar vehículo | TS2-15 | Crear modal de confirmación de eliminación de unidades en el inventario B2B | 3 | Jonseck Choque, Oliver | Done |
| US-15 | Eliminar vehículo | TS2-16 | Implementar lógica de borrado lógico y verificación de procesos activos | 4 | Machacca Soto, Aldo | Done |
| US-17 | Ordenar resultados de búsqueda | TS2-17 | Agregar selectores de ordenamiento (precio, año, marca) en la UI del catálogo | 3 | Jonseck Choque, Oliver | Done |
| US-17 | Ordenar resultados de búsqueda | TS2-18 | Implementar lógica de ordenamiento en backend y ordenamiento en cliente | 3 | Machacca Soto, Aldo | Done |
| US-20 | Consultar simulaciones guardadas | TS2-19 | Diseñar sección de historial y listado de simulaciones crediticias previas del cliente | 4 | Machacca Soto, Aldo | Done |
| US-20 | Consultar simulaciones guardadas | TS2-20 | Implementar servicio para recuperar colecciones de simulaciones guardadas por usuario | 4 | Machacca Soto, Aldo | Done |
| US-21 | Eliminar simulación guardada | TS2-21 | Añadir botón de remoción y flujo de confirmación en la lista de simulaciones | 3 | Machacca Soto, Aldo | Done |
| US-21 | Eliminar simulación guardada | TS2-22 | Crear endpoint en backend para eliminar registros específicos de simulaciones | 3 | Machacca Soto, Aldo | Done |
| US-22 | Evaluar solicitud de crédito | TS2-23 | Diseñar bandeja de trabajo para Entidades Financieras con listado de expedientes | 5 | Castillo Yataco, Mauricio | Done |
| US-22 | Evaluar solicitud de crédito | TS2-24 | Implementar flujo de dictamen (Aprobar/Rechazar) con guardado de causales | 6 | Castillo Yataco, Mauricio | Done |
| TS-02 | Integrar API de Chequea.pe para verificar RUC | TS2-25 | Configurar la integración con los endpoints de Chequea.pe y validación de RUC | 5 | Cotrina Siclla, Sofia | Done |
| TS-02 | Integrar API de Chequea.pe para verificar RUC | TS2-26 | Desarrollar lógica de auto-llenado de datos empresariales tras validación de SUNAT | 4 | Cotrina Siclla, Sofia | Done |
| SP-02 | Investigar servicios de notificaciones por correo y push | TS2-27 | Realizar matriz comparativa de pasarelas de notificaciones y correo (SendGrid, Firebase, Brevo) | 4 | Cotrina Siclla, Sofia | Done |
| SP-02 | Investigar servicios de notificaciones por correo y push | TS2-28 | Construir prototipo funcional de envío de correos transaccionales automatizados | 5 | Cotrina Siclla, Sofia | Done |

**Evidencia del Sprint Backlog 2 en Jira:**

![Sprint Backlog 2](../assets/Chapter-5/Sprint2-jira.png)

El tablero de control del Sprint 2 se encuentra disponible de manera pública en el siguiente enlace de Jira: [https://smartdrive-finance.atlassian.net/jira/software/projects/PB/boards/2/backlog](https://smartdrive-finance.atlassian.net/jira/software/projects/PB/boards/2/backlog)


**Development Evidence for Sprint Review**


| Repository | Branch | Commit Id | Commit Message | Commit Message Body | Committed on (Date) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| tux-squad/smartfinance-drive-landingpage | main | `9532c56` | feat: initial landing page commit | - | 2026-09-16 |
| tux-squad/smartfinance-drive-platform | main | `ed259bc` | feat(catalog): add hybrid fuzzy search (Levenshtein + Trigram) and Fallback Ampliado to vehicles catalog | - | 2026-09-14 |
| tux-squad/smartfinance-drive-platform | main | `a79803f` | feat(openapi): configure OpenAPI documentation bean with JWT Bearer SecurityScheme for Swagger UI | - | 2026-09-12 |
| tux-squad/smartfinance-drive-platform | main | `d957e21` | feat(db): add Flyway migration dependency and V1 billing schema migration script | - | 2026-09-12 |
| tux-squad/smartfinance-drive-platform | main | `eeb7283` | feat(billing): add Stripe Checkout Session endpoint and document manual invoice payment shortcut | - | 2026-09-12 |
| tux-squad/smartfinance-drive-platform | main | `a0a1f17` | feat(iam): add request financial institution role endpoint with SUNAT CIIU verification | - | 2026-09-12 |
| tux-squad/smartfinance-drive-platform | main | `a6c67d1` | feat(partners): add timeouts, caching and structured error handling to sunat ruc verifier service | - | 2026-09-12 |
| tux-squad/smartfinance-drive-platform | main | `191992e` | feat(shared): enable spring caching and add rate limiting to sunat ruc lookup endpoints | - | 2026-09-12 |
| tux-squad/smartfinance-drive-mobile-app | develop | `f142f42` | Document and prepare SmartFinance Drive mobile app | - | 2026-09-19 |
| tux-squad/smartfinance-drive-mobile-app | develop | `4a7a833` | feat: removal of unnecessary mds | - | 2026-09-19 |
| tux-squad/smartfinance-drive-platform | develop | `14bd809` | feat(sunat): add Factiliza API fallback for SUNAT RUC verification when Chequea fails | - | 2026-10-09 |
| tux-squad/smartfinance-drive-platform | develop | `85676be` | fix(cache): fix SpEL expression in `@Cacheable` annotation for DNI and RUC verification services | - | 2026-10-09 |
| tux-squad/smartfinance-drive-platform | develop | `c7d574c` | test(iam): add comprehensive unit and integration tests for email verification flow | - | 2026-10-03 |
| tux-squad/smartfinance-drive-platform | develop | `a961526` | feat(iam): expose public email verification send and verify endpoints | - | 2026-10-03 |
| tux-squad/smartfinance-drive-platform | develop | `227f28c` | feat(iam): implement email verification domain aggregate, session repository, and command service | - | 2026-10-03 |
| tux-squad/smartfinance-drive-mobile-app | develop | `6103244` | fix: resolve merge conflicts and restore debug build | - | 2026-10-10 |
| tux-squad/smartfinance-drive-mobile-app | develop | `9aef325` | feat: delete mds | - | 2026-10-10 |
| tux-squad/smartfinance-drive-mobile-app | develop | `dc3a778` | feat: code refactoring, addition of real endpoints | - | 2026-10-10 |

### 5.2.2. Implemented Landing Page Evidence

Durante el Sprint 1, se implementó exitosamente la **Landing Page de SmartFinance Drive** utilizando **HTML5, CSS3 y JavaScript (Vanilla)**, cumpliendo estrictamente con el diseño previamente definido y los requisitos del proyecto. Este sitio web representa la cara pública del proyecto, desplegado eficientemente a través de **Vercel** para garantizar una alta disponibilidad y tiempos de carga rápidos.

La landing page funciona como el punto de entrada principal, presentando la identidad visual de la marca y explicando de forma interactiva el valor del ecosistema para conectar a compradores con concesionarias de vehículos en un solo lugar.

A continuación, se presentan las capturas de pantalla del producto real en funcionamiento:

**1. Home / Hero Section**


La pantalla inicial presenta la propuesta de valor principal **"Tu próximo auto está más cerca"**, junto con botones de llamado a la acción claros (**"Explorar vehículos"** y **"Soy concesionaria"**) y una barra de navegación superior (*Sticky Navbar*) que incluye un selector de idioma.

![Landing Page 1](../assets/Chapter-5/LandingPage-1.png)

**2. Sección del Problema (Acordeón Interactivo)**


Se implementó un componente de acordeón interactivo en JavaScript que desglosa las fricciones del proceso actual de búsqueda y comercialización de vehículos, permitiendo al usuario desplegar preguntas como **"Qué problema existe"** o **"Cuándo ocurre"**.

![Landing Page 2](../assets/Chapter-5/LandingPage-2.png)

**3. Perfiles y Segmentos Objetivo**


Se implementó un carrusel interactivo estructurado con botones de navegación que detalla los tres perfiles de la plataforma. En la imagen se aprecia la vista enfocada en la oferta B2B para **"Concesionarias de autos usados"**, detallando sus puntos de dolor y necesidades.

![Landing Page 3](../assets/Chapter-5/LandingPage-3.png)

**4. Membresías B2B (Pricing)**


Se desarrolló una grilla de planes estructurada con **CSS Grid** y convención **BEM**. Esta sección muestra claramente el modelo de negocio para las concesionarias, resaltando visualmente en el centro la tarjeta del **"Panel de gestión B2B"**, aplicable a ambos planes de venta (**Nueva** y **Usada**).

![Landing Page 4](../assets/Chapter-5/LandingPage-4.png)

**5. Equipo (Team Slider)**


Se presenta a los miembros del equipo *tux-squad*. Se implementó un slider horizontal arrastrable (*draggable*) con JavaScript que permite visualizar las fotografías, nombres, códigos universitarios y roles de los estudiantes de Ingeniería de Software involucrados en el desarrollo.

![Landing Page 5](../assets/Chapter-5/LandingPage-5.png)

**URL de Despliegue en Producción**

La Landing Page se encuentra desplegada y disponible en producción mediante **Vercel**:

* **Enlace web activo:** [https://smartfinance-drive-landingpage.vercel.app/](https://smartfinance-drive-landingpage.vercel.app/)

### 5.2.3. Implemented Frontend-Web Application Evidence

Durante los Sprints 1 y 2, se desarrolló la aplicación web responsiva de **SmartFinance Drive** utilizando el framework **Vue.js 3** con Composition API, TypeScript, Vite, Pinia para el manejo reactivo del estado global y Vue Router para el enrutamiento protegido por tokens JWT.

La aplicación concentra las funcionalidades orientadas a los cuatro roles del ecosistema (compradores, concesionarias, entidades financieras y administradores), incluyendo autenticación, exploración de vehículos con filtros avanzados, visualización de fichas detalladas y simulación crediticia con el método francés.

* **Repositorio Web:** [https://github.com/tux-squad/smartfinance-drive-webapp](https://github.com/tux-squad/smartfinance-drive-webapp)
* **Despliegue en producción (Vercel):** [https://smartfinance-drive-webapp.vercel.app/](https://smartfinance-drive-webapp.vercel.app/)

**Evidencias de la aplicación web en producción:**

**Log In View**

![FrontEnd_1](../assets/Chapter-5/FrontEnd-1.png)

**Account creation view**

![FrontEnd_2](../assets/Chapter-5/FrontEnd-2.png)

**Catalogue view**

![FrontEnd_3](../assets/Chapter-5/FrontEnd-3.png)

### 5.2.4. Acuerdo de Servicio - SaaS

Este acuerdo establece los términos de uso de la plataforma **SmartFinance Drive** para las concesionarias aliadas (**SaaS Agreement**).

* **Propiedad Intelectual:** tux-squad mantiene la propiedad intelectual de la plataforma, otorgando a las concesionarias una licencia de uso mediante suscripción mensual. Se garantiza el acceso al panel B2B, herramientas de simulación y gestión de leads, sin derecho a replicar o extraer el código fuente.
* **Compromiso de Disponibilidad (SLA):** Nos comprometemos a mantener el catálogo y los Web Services operativos un **99.9 % del tiempo**, asegurando que las integraciones con pasarelas (Stripe) y validaciones (SUNAT) funcionen ininterrumpidamente para no perder prospectos comerciales.
* **Seguridad y Resguardo de Datos:** Garantizamos la protección de las credenciales, historiales crediticios de los compradores y datos de inventario mediante protocolos JWT y encriptación.
* **Uso Aceptable:** SmartFinance Drive se reserva el derecho de dar de baja publicaciones de vehículos fraudulentos, con información engañosa o que incumplan las normativas de financiamiento vigentes.

### 5.2.5. Implemented Native-Mobile Application Evidence

Durante el Sprint 1, se desarrolló la primera versión funcional de la aplicación nativa **SmartFinance Drive** para Android, implementada en **Kotlin** con **Jetpack Compose** y una arquitectura modular orientada a separar responsabilidades por dominio y capa de presentación. La app incluye módulos de **IAM, catálogo, financiación, perfiles, configuración y navegación principal**. Se incorporó consumo de APIs REST mediante **Retrofit** y **OkHttp**, además de manejo seguro de autenticación con almacenamiento local de tokens. El alcance de la aplicación móvil está restringido exclusivamente al **consumidor interesado en adquirir un vehículo (comprador)**, permitiéndole iniciar sesión, registrar cuentas, explorar vehículos, consultar detalles, realizar pre-evaluaciones y simulaciones crediticias y gestionar su información de perfil; los flujos de concesionarias y entidades financieras se gestionan únicamente en la aplicación web.

* **Repositorio GitHub:** [https://github.com/tux-squad/smartfinance-drive-mobile-app](https://github.com/tux-squad/smartfinance-drive-mobile-app)
* **Stack tecnológico:** Kotlin, Jetpack Compose, Material 3, Retrofit, OkHttp, Gradle, Android Studio.
* **Módulos implementados:** IAM, Catalog, Financing, Profiles, Settings, Shared, Core.
* **Evidencia de funcionalidades (alcance exclusivo de consumidor interesado en auto):**
    - Pantalla de Login y Registro de usuarios.
    - Catálogo de vehículos con vista de listado y filtros.
    - Detalle del vehículo con información relevante y acceso a simulación.
    - Pre-evaluación y simulación crediticia para consumidores interesados en adquirir un vehículo.
    - Perfil de usuario, configuración y navegación principal del comprador.

La aplicación móvil fue desarrollada como una solución nativa para Android, priorizando una experiencia visual moderna y un flujo de navegación sencillo e intuitivo para el usuario final. La estructura del proyecto refleja una organización por dominios funcionales, lo que facilita la escalabilidad y la futura integración con nuevos servicios del ecosistema SmartFinance Drive.

**Evidencia visual de la aplicación móvil**

![Mobile App 1](../assets/Chapter-5/mobile1.jpeg)
![Mobile App 1](../assets/Chapter-5/mobile2.jpeg)
![Mobile App 1](../assets/Chapter-5/mobile3.jpeg)
![Mobile App 1](../assets/Chapter-5/mobile4.jpeg)

### 5.2.6. Implemented RESTful API and/or Serverless Backend Evidence

El backend de SmartFinance Drive está desarrollado utilizando el framework Spring Boot (Java), estructurado bajo un diseño de Bounded Contexts (IAM, Catalog, Partners, Financing, Billing) y desplegado de manera continua en la plataforma de alojamiento en la nube Render.

* **Persistencia y Migraciones:** Se utiliza PostgreSQL como base de datos relacional para garantizar la consistencia transaccional de los usuarios, el inventario de vehículos y el registro de simulaciones crediticias. El control de versiones y la evolución del esquema de la base de datos se gestionan de forma automatizada mediante scripts de Flyway.
* **Seguridad:** Implementación de Spring Security respaldado por un esquema de tokens JWT (JSON Web Tokens) Bearer. Esto permite la autenticación sin estado (stateless) y una autorización granular basada en los roles del ecosistema (Comprador, Concesionaria, Entidad Financiera y Administrador).
* **Integraciones y Lógica de Negocio:** El servidor cuenta con un motor de búsqueda difusa híbrida (Levenshtein + Trigram) para el catálogo, y se conecta síncronamente con servicios de terceros como la SUNAT para la validación de RUCs (con estrategias de *caching* y *rate limiting*) y Stripe Checkout para la facturación recurrente B2B.
* **Enlace base de la API en Producción:** [https://smartfinance-drive-platform.onrender.com](https://smartfinance-drive-platform.onrender.com)

### 5.2.7. RESTful API documentation

Aquí se presenta el backend del proyecto completamente desplegado y documentado siguiendo el estándar de especificación OpenAPI (v3) a través de la interfaz gráfica de Swagger UI. Esta herramienta permite visualizar, comprender y probar de forma interactiva todos los endpoints de la API RESTful directamente desde el navegador web.

![Swager 1](../assets/Chapter-5/Swager-1.png)

![Swager 2](../assets/Chapter-5/Swager-2.png)

![Swager 3](../assets/Chapter-5/Swager-3.png)

![Swager 4](../assets/Chapter-5/Swager-4.png)

![Swager 5](../assets/Chapter-5/Swager-5.png)

![Swager 6](../assets/Chapter-5/Swager-6.png)

![Swager 7](../assets/Chapter-5/Swager-7.png)

![Swager 8](../assets/Chapter-5/Swager-8.png)

![Swager 9](../assets/Chapter-5/Swager-9.png)

### 5.2.8. Team Collaboration Insights

* **Landing Page**

![Team Collaboration Insights 1 - Landing](../assets/Chapter-5/TeamCollaborationInsightsLanding-1.png)

* **Backend**

![Team Collaboration Insights 1 - Backend](../assets/Chapter-5/TeamCollaborationInsightsBackend-1.png)

![Team Collaboration Insights 2 - Backend](../assets/Chapter-5/TeamCollaborationInsightsBackend-2.png)

* **Frontend**

![Team Collaboration Insights 1 - Frontend](../assets/Chapter-5/TeamCollaborationInsightsFrontend-1.png)

![Team Collaboration Insights 2 - Frontend](../assets/Chapter-5/TeamCollaborationInsightsFrontend-2.png)

## 5.3. Video About-the-Product

El equipo **tux-squad** produjo el video demostrativo **About-the-Product** de **SmartFinance Drive**, en el que se expone la problemática de fragmentación e incertidumbre financiera del mercado automotriz, seguida de una demostración funcional del ecosistema implementado: la Landing Page promocional (`smartfinance-drive-landingpage`), la aplicación web responsiva (`smartfinance-drive-webapp`), la gestión de inventario B2B para concesionarias, la exploración del catálogo de vehículos nuevos y usados, la pre-evaluación crediticia, la simulación de crédito vehicular con método francés y la comparación multi-banco soportada por la API RESTful en Spring Boot (`smartfinance-drive-platform`).

* **Duración:** 01:02
* **Enlace en Microsoft Stream / OneDrive:** [Ver video en OneDrive / Microsoft Stream](https://upcedupe-my.sharepoint.com/:v:/g/personal/u20231b120_upc_edu_pe/IQCiIrxiigojTL50is6BsCv0AVvRZbQKkRdem_S82pVe6_Q?nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJPbmVEcml2ZUZvckJ1c2luZXNzIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXciLCJyZWZlcnJhbFZpZXciOiJNeUZpbGVzTGlua0NvcHkifX0&e=5SwUta)
* **Enlace en YouTube:** [https://youtu.be/W6z82nCCfKE](https://youtu.be/W6z82nCCfKE)

![Video About-the-Product](../assets/Chapter-6/abouttheproduct.png)
