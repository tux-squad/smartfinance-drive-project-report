# Conclusiones

## Conclusiones y recomendaciones

### Conclusiones

Al cierre del **Trabajo Final (TB2)**, el equipo **tux-squad** documentó e implementó **SmartFinance Drive** como un marketplace automotriz B2B2C de vehículos nuevos y usados con financiamiento, articulando el alcance funcional base (`US-01` a `US-22`, Spikes y Technical Stories) con las mejoras del flujo experimental To-Be vigentes (`US-23` a `US-42`). Con base exclusivamente en la evidencia recolectada en las secciones de verificación, validación y experimentación (`8.2.5`, `8.4.1` y `8.5.1`), se formulan las siguientes conclusiones:

* **Alcance funcional e integración técnica de la solución:** La Landing Page estática en Vercel (`smartfinance-drive-landingpage`), la aplicación web responsiva en Vue.js (`smartfinance-drive-webapp`) y la API RESTful en Spring Boot (`smartfinance-drive-platform`) cubren las operaciones de captación y planes (`US-01` a `US-04`, `US-25`, `US-39`, `US-40`), gestión de inventario y prospectos B2B (`US-11` a `US-15`, `US-26` a `US-28`), catálogo y simulación financiera con método francés (`US-16` a `US-21`, `US-23`, `US-29`, `US-30`, `US-31`), dictamen exclusivo de la entidad financiera (`US-22`, `US-24`) y validación externa de DNI/RUC mediante Factiliza y Chequea.pe. Por su parte, la aplicación móvil nativa (`smartfinance-drive-mobile-app`) mantiene un alcance exclusivo para el consumidor interesado en adquirir un vehículo.
* **Resultados cuantitativos experimentales bajo carácter exploratorio (`8.2.5` y `8.4.1`):** Conforme al cálculo de tamaño de muestra de la Sección `8.2.5` (que requiere $n \approx 385$ participantes por grupo, $770$ en total, para detectar un MDE de $10\%$ con $\alpha = 0.05$ y potencia del $80\%$), la ejecución realizada en el ciclo 2026-02 operó con muestras piloto de carácter **exploratorio y direccional**. Para el **Experimento 1** ($n = 7$ por grupo), se registraron tasas observadas de Control de `42.9%` (`3/7`) frente a Tratamiento de `71.4%` (`5/7`), con un lift relativo de `+66.7%` y valor $p = 0.5921$ (`8.4.1`). Para el **Experimento 2** ($n = 9$ por grupo), se obtuvieron tasas de Control de `22.2%` (`2/9`) frente a Tratamiento de `55.6%` (`5/9`), con lift relativo de `+150.0%` y valor $p = 0.3348$ (`8.4.1`). Aunque ambos tratamientos superaron los umbrales de la matriz de decisión (`65%` y `40%`, respectivamente), los valores $p > 0.05$ confirman que las diferencias son direccionales y no constituyen inferencia poblacional definitiva.
* **Aprendizajes del ciclo continuo y validación cualitativa (`8.3.4` y `8.5.1`):** A partir de la sesión de Shareback (`8.5.1`) y las entrevistas de validación To-Be (`8.3.4`), se consolidaron los aprendizajes empíricos sobre la plataforma: como hallazgo validado, la pre-evaluación previa con cuota recomendada acotada al `30%` del ingreso y el envío directo desde el comparador multi-banco redujeron la fricción percibida por los compradores (`SEQ` promedio `6.3/7`); y como hallazgo ajustado, las concesionarias priorizaron fotografías detalladas y estado de conservación en usados junto con mayor claridad de la TCEA, orientando las decisiones de producto hacia perseverar con la pre-evaluación guiada, el catálogo sin cuenta y el comparador directo en producción, e iterar la ficha de vehículos usados y las ayudas contextuales financieras en la siguiente fase.
* **Calidad, análisis estático y prácticas DevOps (`6.2` y Capítulo VII):** El aseguramiento de calidad combinó pruebas unitarias, de integración, escenarios BDD y ejecución de casos de sistema (`ST-01` a `ST-18`), junto con verificación estática (Checkstyle, SonarLint, ESLint/Prettier, CodeQL y OWASP Dependency-Check sin vulnerabilidades críticas) y flujos CI/CD hacia Vercel, Render y Aiven PostgreSQL con monitoreo continuo (`7.4`, incluyendo *Core Web Vitals* con `INP = 84 ms`), cuyas ejecuciones de cierre quedaron documentadas en `6.2` y `7.1`–`7.4`.
* **Responsabilidad ética, privacidad e impacto integral (`SO4`, `8.6.2` y Anexo F):** La articulación del marco GEES (`8.6.2`) con la Matriz de Evaluación Ética y de Impacto (Anexo F) orientó medidas concretas de mitigación —como la precarga de cuota recomendada acotada al $30\%$ del ingreso en lugar de la capacidad máxima, la aclaración explícita del carácter referencial de la pre-evaluación, la anonimización de telemetría y el consentimiento informado verbal grabado conforme a la Ley N.° 29733— sin extrapolar beneficios no respaldados por las mediciones del ciclo.

### Recomendaciones

* **Ejecutar una validación confirmatoria con mayor tamaño muestral (`8.2.5`):** Si se busca inferencia estadística con $\alpha = 0.05$, potencia del $80\%$ y $\text{MDE} = 10\%$, planificar la recolección progresiva hasta aproximarse al tamaño muestral teórico calculado ($n \approx 385$ por grupo) conforme al plan de seguimiento experimental (`8.2.8`).
* **Documentar la evolución continua de evidencias técnicas y experimentales:** Mantener actualizado el registro de análisis estático (`6.2`), ejecuciones de pipelines DevOps (`7.1`–`7.4`), métricas observadas de `8.4.1` y acuerdos de Shareback (`8.5.1`) en cada nuevo hito de entrega.
* **Sostener verificaciones continuas de accesibilidad y Core Web Vitals (`US-41` y `7.4.1`):** Auditar periódicamente con Google Lighthouse, lectores de pantalla y Vercel Speed Insights (FCP, LCP, CLS e **INP**) cada nuevo despliegue entre `360 px` y `1024 px`.
* **Ampliar la automatización de pruebas sobre endpoints To-Be:** Extender las suites de integración y sistema hacia los endpoints de historial de simulaciones (`US-23`), seguimiento de solicitudes bancarias (`US-24`), gestión de estado de inventario y prospectos (`US-26`, `US-27`) y agendamiento de pruebas de manejo (`US-32`, `US-33`).

```{=typst}
#pagebreak()
```

# Video App Validation

En esta sección se documenta el video demostrativo de validación de **SmartFinance Drive** en funcionamiento sobre los entornos web desplegados, evidenciando los flujos end-to-end implementados en la Landing Page (`smartfinance-drive-landingpage`), la Aplicación Web responsiva (`smartfinance-drive-webapp`) y el Backend RESTful (`smartfinance-drive-platform`) junto con las sesiones de validación con usuarios reales.

* **Contenido principal:** Recorrido de extremo a extremo por los flujos validados de comprador (exploración del catálogo sin cuenta, ficha con cuota ajustable y depreciación, pre-evaluación crediticia, simulación guiada y comparación multi-banco) y de concesionaria (planes transparentes, gestión autónoma de inventario, estadísticas y prospectos).
* **Duración:** 04:15
* **Enlace en Microsoft Stream / OneDrive / YouTube:** [Ver Video de Exposición / App Validation en OneDrive / Microsoft Stream](https://upcedupe-my.sharepoint.com/:v:/g/personal/u20231b120_upc_edu_pe/IQAie_DsaUFETqF9B7MKtQ-YARCo7d6gnbZ90mL9Db2ZmaY?nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJPbmVEcml2ZUZvckJ1c2luZXNzIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXciLCJyZWZlcnJhbFZpZXciOiJNeUZpbGVzTGlua0NvcHkifX0&e=DQ4yDS)
* **Resumen visual:** Grabación continua de la demostración en vivo sobre `smartfinance-drive-landingpage.vercel.app`, `smartfinance-drive-webapp.vercel.app` y `smartfinance-drive-platform.onrender.com`, verificando las vistas de comprador, concesionaria y entidad financiera junto con los hallazgos subsanados de la auditoría.

```{=typst}
#pagebreak()
```

# Video About-the-Team

En esta sección se presenta el video **About-the-Team** del equipo **tux-squad**, en el que los integrantes exponen su organización bajo el marco de trabajo Scrum, la distribución de roles técnicos en frontend, backend, diseño UX/UI, aseguramiento de calidad y prácticas DevOps, y las principales lecciones aprendidas durante el desarrollo de **SmartFinance Drive**.

* **Integrantes participantes (`tux-squad`):**
  * **Acosta Elera, Abraam Bernabe** (`@AbraamAcostae`) — Desarrollo Mobile (participación registrada en AV1 y TB1; sin actividad en AV2 ni TB2).
  * **Castillo Yataco, Mauricio Sebastian** (`@M4uricioCastillo`) — Calidad, Verificación, Auditoría UX, Ética y Diseño Experimental.
  * **Cotrina Siclla, Sofia Alessandra** (`@IamAndreek`) — Documentación, UX/UI, DevOps, Entrevistas To-Be y Experimentación.
  * **Jonseck Choque, Oliver** (`@Olizzy-upc`) — Pruebas de Sistema, Diseño Experimental, Métricas y Producción Audiovisual.
  * **Machacca Soto, Aldo Jeanfranco** (`@MarkOne-dev`) — Desarrollo Web Frontend y Backend.
* **Duración:** 02:45
* **Enlace en Microsoft Stream / OneDrive / YouTube:** [Ver Video About-the-Team en OneDrive / Microsoft Stream](https://upcedupe-my.sharepoint.com/:v:/g/personal/u20231b120_upc_edu_pe/IQA9vMhVCMllRZhpunkAkhAvAfO4n69fEdguT1Y8RA5tSv4?nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJPbmVEcml2ZUZvckJ1c2luZXNzIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXciLCJyZWZlcnJhbFZpZXciOiJNeUZpbGVzTGlua0NvcHkifX0&e=g3zRgd)
* **Resumen visual:** Presentación grupal de los cinco integrantes de `tux-squad` detallando roles LACX, dinámica Scrum por sprints, retos técnicos de integración multi-repositorio y lecciones aprendidas al cierre del ciclo 2026-02.

```{=typst}
#pagebreak()
```
