# Conclusiones

## Conclusiones y recomendaciones

### Conclusiones

Al cierre del **Trabajo Final (TB2)**, el equipo **tux-squad** consolidó **SmartFinance Drive** como un marketplace automotriz B2B2C de vehículos nuevos y usados con financiamiento, integrando su arquitectura base (`US-01` a `US-22`, Spikes y Technical Stories) con las mejoras e instrumentación experimental del flujo To-Be (`US-23` a `US-54`, `SP-03`). A partir del desarrollo, verificación, validación con usuarios reales y experimentación ejecutada a lo largo de los Sprints 1 a 4, se establecen las siguientes conclusiones:

* **Propuesta de valor y captación en Landing Page (As-Is y To-Be):** La Landing Page estática desplegada en Vercel (`smartfinance-drive-landingpage`) comunica con claridad la propuesta comercial para compradores y concesionarias (`US-01` a `US-04`), incorpora planes transparentes con precios y solicitud de demo (`US-28`, `US-29`), suprime textos provisionales o avisos de demostración en producción (`US-51`, `US-52`) y captura eventos de navegación del plan de seguimiento (`US-45`).
* **Catálogo unificado, financiamiento y evaluación bancaria (Web / Backend):** La aplicación web responsiva en Vue.js (`smartfinance-drive-webapp`) y la API RESTful en Spring Boot (`smartfinance-drive-platform`) cubren de extremo a extremo la gestión de inventario de concesionarias (`US-11` a `US-15`, `US-31` a `US-33`), la exploración sin fricción de catálogo y detalle (`US-16` a `US-18`, `US-41`, `US-42`), la pre-evaluación crediticia previa y simulación bajo el método francés con TCEA, TIR, VAN y depreciación (`US-19` a `US-21`, `US-23` a `US-25`, `US-34` a `US-38`) y el dictamen oficial exclusivo por parte de la entidad financiera (`US-22`, `US-26`, `US-27`), verificando identidad con Factiliza (DNI) y Chequea.pe (RUC).
* **Calidad verificada y entrega continua (Part II):** La estrategia integral de pruebas del Capítulo VI —pruebas unitarias de entidades, pruebas de integración, escenarios BDD y ejecución de las pruebas de sistema `ST-01` a `ST-18`—, junto con el análisis estático (Checkstyle, SonarLint, ESLint/Prettier, CodeQL, OWASP Dependency-Check) y las auditorías de experiencia de usuario con subsanación de hallazgos (`6.4`), garantiza trazabilidad técnica y funcional. Asimismo, los pipelines de GitHub Actions hacia Vercel, Render y PostgreSQL en Aiven, complementados con monitoreo y alertas continuas (`7.4`), sostienen despliegues reproducibles y observables.
* **Enfoque experimental y centrado en el usuario (Part III):** La definición de 10 experimentos con hipótesis falsables (`8.1`–`8.2`), la unificación de las To-Be User Stories al ecosistema web (escritorio y vista web móvil responsiva en Vue.js, soportadas por Spring Boot) y la ejecución de entrevistas de validación To-Be (`8.3.4`) permitieron comprobar mejoras clave de usabilidad, accesibilidad y transparencia en los flujos de compra y gestión B2B.
* **Responsabilidad ética e impacto integral (SO4 y GEES):** La evaluación conjunta mediante el marco GEES (`8.6.2`) y la Matriz de Evaluación Ética y de Impacto confirma que SmartFinance Drive protege datos personales y financieros bajo la Ley N.° 29733, distingue con claridad la pre-evaluación referencial frente a la aprobación bancaria real y reduce desplazamientos presenciales innecesarios en el proceso de compra vehicular.

### Recomendaciones

* **Consolidar la recolección cuantitativa de los experimentos restantes:** Mantener activa la telemetría anónima (`POST /api/v1/analytics/events`) y la asignación balanceada de cohortes (`GET /api/v1/experiments/{experimentId}/assignment`) hasta alcanzar los tamaños muestrales objetivos y completar el análisis estadístico comparativo y los aprendizajes en la sesión de Shareback (`8.4`–`8.5`).
* **Sostener mejoras continuas de accesibilidad y rendimiento web móvil:** Ejecutar auditorías periódicas con Google Lighthouse y lectores de pantalla tras cada despliegue para garantizar etiquetas de formulario, atributos ARIA, contraste WCAG 2.2 y correcta visualización entre 360 px y 1024 px (`US-53`).
* **Ampliar la cobertura automatizada sobre flujos To-Be:** Extender las pruebas de integración y extremo a extremo hacia los nuevos endpoints de analítica experimental, comparación multi-banco (`US-26`), resumen semanal por correo (`US-30`) y agendamiento de pruebas de manejo (`US-39`, `US-40`).
* **Preservar la gobernanza de datos y observabilidad en producción:** Mantener la anonimización estricta en la analítica de producto, conservar los secretos fuera del repositorio y monitorear de forma continua las alertas de latencia y disponibilidad en Render y Aiven.

```{=typst}
#pagebreak()
```

# Video App Validation

En esta sección se documenta el video demostrativo de validación de **SmartFinance Drive** en funcionamiento sobre los entornos web desplegados, evidenciando los flujos end-to-end implementados en la Landing Page (`smartfinance-drive-landingpage`), la Aplicación Web responsiva (`smartfinance-drive-webapp`) y el Backend RESTful (`smartfinance-drive-platform`) junto con las sesiones de validación con usuarios reales.

* **Contenido principal:** Recorrido de extremo a extremo por los flujos validados de comprador (exploración del catálogo sin cuenta, ficha con cuota ajustable y depreciación, pre-evaluación crediticia, simulación guiada y comparación multi-banco) y de concesionaria (planes transparentes, gestión autónoma de inventario, estadísticas y prospectos).
* **Duración:** [POR COMPLETAR: mm:ss]
* **Enlace en Microsoft Stream / OneDrive / YouTube:** [POR COMPLETAR: URL del Video App Validation]

**[POR COMPLETAR: Captura de pantalla representativa (thumbnail) del Video App Validation]**

```{=typst}
#pagebreak()
```

# Video About-the-Team

En esta sección se presenta el video **About-the-Team** del equipo **tux-squad**, en el que los integrantes exponen su organización bajo el marco de trabajo Scrum, la distribución de roles técnicos en frontend, backend, diseño UX/UI, aseguramiento de calidad y prácticas DevOps, y las principales lecciones aprendidas durante el desarrollo de **SmartFinance Drive**.

* **Integrantes participantes (`tux-squad`):**
  * **Acosta Elera, Abraam Bernabe** (`@AbraamAcostae`) — Desarrollo Mobile.
  * **Castillo Yataco, Mauricio Sebastian** (`@M4uricioCastillo`) — Calidad, Verificación, Auditoría UX, Ética y Diseño Experimental.
  * **Cotrina Siclla, Sofia Alessandra** (`@IamAndreek`) — Documentación, UX/UI, DevOps, Entrevistas To-Be y Experimentación.
  * **Jonseck Choque, Oliver** (`@Olizzy-upc`) — Pruebas de Sistema, Diseño Experimental, Métricas y Producción Audiovisual.
  * **Machacca Soto, Aldo Jeanfranco** (`@MarkOne-dev`) — Desarrollo Web Frontend y Backend.
* **Duración:** [POR COMPLETAR: mm:ss]
* **Enlace en Microsoft Stream / OneDrive / YouTube:** [POR COMPLETAR: URL del Video About-the-Team]

**[POR COMPLETAR: Captura de pantalla representativa (thumbnail) del Video About-the-Team]**

```{=typst}
#pagebreak()
```
