= Capítulo IV: Product Design
<capítulo-iv-product-design>
== 4.1. Style Guidelines
<style-guidelines>
=== 4.1.1. General Style Guidelines
<general-style-guidelines>
El sistema de diseño de SmartFinance Drive se ha construido para transmitir confianza, innovación y fluidez. Al ser una plataforma que maneja decisiones financieras importantes y un inventario de alto valor, el diseño visual debe equilibrar la formalidad del sector automotriz con la agilidad de una startup tecnológica.

#strong[A. Branding y Logotipo]

El isotipo y logotipo reflejan la conexión digital entre la oferta y la demanda. Se emplean versiones monocromáticas (blanco) para fondos oscuros como el Hero de la landing page, y a color para fondos claros.

- #strong[Isotipo:] Silueta de un vehículo fusionada con nodos de red, representando la inmediatez de la conexión B2B y B2C.
- #strong[Logotipo (Wordmark):] Texto "SmartFinance" seguido de "#emph[Drive]" en itálica, enfatizando el dinamismo.

#v(0.5em)
#align(center)[
  #grid(
    columns: (auto, auto),
    gutter: 30pt,
    align: horizon + center,
    image("../../assets/images/Chapter-4/logo.png", height: 50pt),
    image("../../assets/images/Chapter-4/Logo-letras.png", height: 50pt)
  )
]
#v(0.5em)
#strong[B. Tipografía (Typography)]

Se utiliza la familia tipográfica #strong[Inter] de Google Fonts en pesos de 400, 500, 600, 700 y 800. Esta fuente #emph[sans-serif] maximiza la legibilidad en interfaces digitales densas en datos (como catálogos de autos y calculadoras de crédito).

- #strong[Display / Hero:] `Inter Bold (700)` o `ExtraBold (800)` para los encabezados principales (ej. "Tu próximo auto está más cerca").
- #strong[Headings (H2, H3):] `Inter SemiBold (600)` para títulos de secciones modulares.
- #strong[Cuerpo (Body) y Metadatos:] `Inter Regular (400)` para descripciones largas y `Medium (500)` para etiquetas de UI y botones.

#v(0.5em)
#align(center)[
  #image("../../assets/images/Chapter-4/Letras.jpeg", width: 60%)
]
#v(0.5em)
#strong[C. Paleta de Colores (Color Palette)]

La paleta se divide en colores de confianza y colores de acción, aplicados a través de variables CSS para facilitar el mantenimiento y la consistencia temática.

- #strong[Primary Blue (`#1E56A0`) & Dark Blue (`#0D2149`):] Establecen la base visual de seguridad y profesionalismo. Utilizados en textos principales, fondos de sección y el pie de página.
- #strong[Teal / Cyan (`#00A896`):] Actúa como color de acento tecnológico (usado en la clase `liquid-glass--teal` y `badge--teal`). Representa las funciones de simulación financiera y validación crediticia.
- #strong[Orange / Warm (`#F4A261`):] Color de contraste para conversiones principales. Se aplica en botones de llamada a la acción primarios (clase `btn--warm` y `badge--orange`).
- #strong[Off-White (`#F8F9FA`):] Fondo base neutral que reduce la fatiga visual (usado en la variable `--bg-light` o similar).

#v(0.5em)
#align(center)[
  #image("../../assets/images/Chapter-4/colores-smartdrive.png", width: 60%)
]
#v(0.5em)
#strong[D. Micro-interacciones y Animaciones]

El diseño general integra interacciones fluidas mediante JavaScript nativo, diseñadas para usuarios con punteros precisos (mouse/trackpad):

- #strong[Custom Cursor:] Un cursor magnético compuesto por un punto (`data-cursor-dot`) y un anillo (`data-cursor-ring`) que reacciona de forma elástica al pasar sobre enlaces y botones.
- #strong[Magnetic Buttons:] Los botones principales (`data-magnetic`) se desplazan sutilmente hacia el cursor del usuario, mejorando la sensación táctil digital.
- #strong[Liquid Glass Glow:] Un efecto de iluminación dinámica en tarjetas y menús de navegación (`data-liquid-glass`) que sigue las coordenadas `X` e `Y` del puntero, otorgando un aspecto premium.

=== 4.1.2. Web Style Guidelines
<web-style-guidelines>
La interfaz web (incluyendo la Landing Page y futuras Web Apps) aplica un enfoque #emph[Responsive] y prioriza la inmersión del usuario.

- #strong[Estructura Base (Reset & Variables):] Separación modular de estilos en archivos dedicados (`reset.css`, `variables.css`, `typography.css`, `components.css`) para garantizar la escalabilidad.
- #strong[Efectos de Scroll (Scroll Reveal):] Los elementos clave (títulos, tarjetas de beneficios) ingresan al #emph[viewport] con animaciones escalonadas controladas por `IntersectionObserver` (`data-reveal`), manteniendo la atención del usuario a medida que navega hacia abajo.
- #strong[Parallax:] El fondo de la sección Hero (`data-parallax-bg`) se desplaza a una velocidad diferente al contenido, generando profundidad.
- #strong[Componentes Modulares:] Uso intensivo de carruseles arrastrables (`data-drag-track`), acordeones para preguntas frecuentes (`data-accordion`) y selectores de idioma (`lang-switch`) para maximizar el uso del espacio.

=== 4.1.3. Mobile Style Guidelines
<mobile-style-guidelines>
El ecosistema móvil demanda adaptaciones específicas para mantener la usabilidad sin comprometer el estilo visual de la marca.

==== 4.1.3.1. iOS Mobile Style Guidelines
<ios-mobile-style-guidelines>
- #strong[Navegación Táctil:] Reemplazo de los efectos de #emph[hover] y cursores magnéticos (deshabilitados vía media queries táctiles) por #emph[Tap Highlights] nativos.
- #strong[Componentes Modales:] Implementación de modales de pantalla inferior (Bottom Sheets) para la pre-evaluación crediticia externa, respetando las #emph[Human Interface Guidelines] de Apple y evitando salidas disruptivas del flujo principal.
- #strong[Safe Areas:] Respeto estricto del #emph[notch] superior y el indicador de inicio inferior en la estructura de vistas de la aplicación iOS.

==== 4.1.3.2. Android Mobile Style Guidelines
<android-mobile-style-guidelines>
- #strong[Material Design 3:] Adopción de sombras modulares (Elevation) y efectos de ondas táctiles (Ripple effect) en listas de vehículos y botones de acción.
- #strong[Barra de Navegación (Bottom Navigation):] Controles fijos en la parte inferior para acceder rápidamente a: #emph[Búsqueda, Catálogo, Mi Perfil].
- #strong[Gestos:] Soporte total para gestos de deslizamiento horizontal (Swipe) en galerías de imágenes de los autos y navegación entre fichas de vehículos.

#divider()

== 4.2. Information Architecture
<information-architecture>
En esta sección el equipo plantea las decisiones y el sustento que dirigen la manera en que se organizará el contenido en las experiencias web y móvil, abarcando tanto el Landing Page promocional como la Aplicación Web (Marketplace/B2B). Estas propuestas están estrictamente orientadas a que los visitantes (compradores y concesionarias) se adapten con facilidad a la funcionalidad de cada producto, minimicen su carga cognitiva y encuentren rápidamente lo que necesitan sin esfuerzo.

=== 4.2.1. Organization Systems
<organization-systems>
Para garantizar que los usuarios encuentren la información adecuada en el momento preciso, SmartFinance Drive implementa los siguientes esquemas de organización visual y categorización de contenido:

#strong[Organización visual del contenido:]

- #strong[De forma jerárquica (Visual Hierarchy):] Se aplica intensivamente en el Dashboard B2B y en las fichas de detalle de vehículos de la aplicación. La información crítica (Precio del vehículo, Estado de pre-aprobación del lead) se ubica en la parte superior con tipografía de mayor peso, mientras que los datos secundarios (kilometraje, tracción, historial) se agrupan en niveles inferiores.
- #strong[Organización secuencial (Step-by-step):] Se utiliza exclusivamente para procesos transaccionales complejos que requieren alta concentración, como el embudo de pre-evaluación crediticia y el registro o #emph[onboarding] de una nueva concesionaria. Dividir estos procesos en pasos secuenciales reduce drásticamente la tasa de abandono.
- #strong[Organización matricial:] Implementada en la Landing Page mediante el "Segments Pager". En lugar de crear una página extensa, se utiliza una matriz horizontal deslizable que permite al visitante interactuar y alternar entre los tres perfiles del mercado (Compradores, Concesionarias Nuevos, Concesionarias Usados) dentro de un mismo bloque visual de la pantalla.

#strong[Esquemas de categorización:]

- #strong[Según audiencia (Audience-based):] Es el pilar del Landing Page. El contenido se bifurca desde el Hero Section con llamados a la acción distintos ("Explorar vehículos" para la demanda vs.~"Soy concesionaria" para la oferta B2B).
- #strong[Por tópicos:] Utilizado en el motor de búsqueda y catálogo de la Web App, agrupando el inventario en categorías universales como SUVs, Sedanes, Pick-ups y Hatchbacks.
- #strong[Alfabético:] Empleado estrictamente en los menús desplegables (dropdowns) de selección de Marcas y Modelos vehiculares para facilitar la ubicación rápida.
- #strong[Cronológico:] Utilizado en el Panel B2B para listar los #emph[Leads] (prospectos) recibidos, priorizando visualmente a los clientes más recientes.

=== 4.2.2. Labeling Systems
<labeling-systems>
Las etiquetas de la plataforma están diseñadas con el mínimo número de palabras posibles, utilizando terminología estandarizada para evitar curvas de aprendizaje y establecer asociaciones mentales directas.

- #strong[Asociación de Negocio:] La etiqueta #strong["Membresías"] en la navegación asocia inmediatamente en la mente del usuario corporativo que encontrará los planes de precios, los beneficios B2B de la plataforma y el modelo de negocio, sin necesidad de usar títulos largos como "Planes para concesionarias".
- #strong[Asociación Institucional:] La etiqueta #strong["Equipo"] agrupa los perfiles, roles y códigos de los seis estudiantes fundadores (tux-squad) encargados del desarrollo del sistema.
- #strong[Llamados a la Acción (CTAs):] Se utilizan verbos imperativos directos. En la cabecera, #strong["Comenzar"] funciona como la entrada principal a la aplicación web. En el catálogo, se usarán etiquetas como #strong["Pre-evaluar Crédito"] (asociado al formulario financiero) y #strong["Agendar Test Drive"] (asociado al contacto físico).
- #strong[Asociación Legal Oculta:] Las etiquetas #strong["Términos"] y #strong["Privacidad"] ubicadas en el pie de página abren un panel lateral superpuesto (#emph[Legal Drawer]) que asocia los documentos normativos sin redirigir al usuario a una nueva pestaña ni abrumarlo con texto en la página principal.

=== 4.2.3. SEO Tags and Meta Tags
<seo-tags-and-meta-tags>
Para asegurar la correcta indexación y posicionamiento orgánico en motores de búsqueda, se han definido las siguientes etiquetas estructuradas para los dos entornos principales del ecosistema digital.

#strong[Sitio Web Estático (Landing Page)]

- #strong[Title:] `SmartFinance Drive | Marketplace inteligente de vehículos`
- #strong[Description:] `SmartFinance Drive conecta compradores y concesionarias con recomendaciones por presupuesto, un catálogo unificado de vehículos nuevos y usados, y pre-evaluación crediticia externa.`
- #strong[Keywords:] `marketplace automotriz, comprar auto peru, autos nuevos, autos usados, financiamiento vehicular, pre-evaluación crediticia, filtros avanzados por presupuesto`
- #strong[Author:] `tux-squad`

#strong[Web Application (Catálogo y Panel B2B)]

- #strong[Title:] `Catálogo Unificado de Vehículos | SmartFinance Drive`
- #strong[Description:] `Explora el catálogo de vehículos nuevos y seminuevos. Descubre autos que se ajustan a tu presupuesto y obtén tu pre-aprobación crediticia 100% digital.`
- #strong[Keywords:] `catálogo de autos, crédito vehicular online, autos financiados, simulador de cuotas vehiculares, gestión de leads automotriz`
- #strong[Author:] `tux-squad`

=== 4.2.4. Searching Systems
<searching-systems>
Dado el alto volumen de información que maneja un mercado unificado de vehículos, SmartFinance Drive provee herramientas de búsqueda robustas para evitar que el comprador se sienta abrumado o perdido.

- #strong[Opciones de Búsqueda Ofrecidas:]
  - #strong[Búsqueda Paramétrica por Presupuesto:] El usuario puede explorar opciones ingresando su presupuesto mensual y tipo de vehículo, permitiendo encontrar modelos acordes a su capacidad de pago de forma directa y estructurada.
  - #strong[Búsqueda Directa (Predictiva):] Una barra de búsqueda libre con autocompletado en tiempo real que sugiere marcas, modelos o concesionarias a medida que el usuario teclea (ej. al escribir "Yar", despliega "Toyota Yaris").
  - #strong[Filtros Facetados (Faceted Search):] Los usuarios más experimentados contarán con un panel lateral en el catálogo para aplicar filtros acumulativos: #emph[Condición] (Nuevo/Usado), #emph[Presupuesto] (Rango de precios), #emph[Año de fabricación], #emph[Transmisión] (Automática/Manual) y #emph[Tipo de combustible].
- #strong[Visualización de Datos Tras la Búsqueda:] Los resultados se presentan en una cuadrícula (#emph[Grid]) de tarjetas de vehículos (Cards). Cada tarjeta resalta visualmente la fotografía principal, la marca/modelo, el precio total y un cálculo estimado de la cuota mensual. Si no hay resultados exactos, el sistema sugiere automáticamente vehículos con características similares o precios ligeramente superiores.

=== 4.2.5. Navigation Systems
<navigation-systems>
El sistema de navegación define las acciones y técnicas que guían a los usuarios fluidamente desde su llegada al ecosistema hasta el cumplimiento de sus objetivos transaccionales.

- #strong[Navegación del Landing Page:]
  - #strong[Sticky Global Header:] Una barra superior persistente que acompaña al usuario al hacer scroll hacia abajo, permitiéndole saltar a diferentes anclas de la página (Inicio, Cómo funciona, Segmentos) sin tener que regresar manualmente arriba.
  - #strong[Smooth Scrolling:] Los hipervínculos utilizan anclajes dinámicos que deslizan la pantalla suavemente hacia la sección de interés, calculando el margen exacto para no ocultar el título debajo de la cabecera fija.
  - #strong[Mobile Drawer Menu:] En dispositivos móviles, la navegación se oculta tras un botón #emph[hamburger] que despliega un panel superpuesto de pantalla completa, optimizando el espacio de lectura sin sacrificar acceso a las secciones.
- #strong[Navegación de la Web Application:]
  - #strong[Global Navigation:] Barra superior constante con acceso directo al Catálogo Unificado, Simulador de Crédito y Perfil de Usuario.
  - #strong[Local Navigation (B2B):] Las concesionarias interactúan a través de un menú lateral izquierdo (#emph[Sidebar]) que les permite navegar rápidamente entre los sub-módulos de su entorno privado: Dashboard, Mi Inventario (Stock), Gestión de Leads y Configuración de Cuenta.
  - #strong[Contextual Navigation (Breadcrumbs):] Para evitar que el comprador se desoriente en el catálogo, se implementan migas de pan en la parte superior de las fichas técnicas (ej. `Inicio > Autos Usados > Toyota > Yaris 2021`), permitiendo retroceder a categorías superiores con un solo clic.

#divider()

== 4.3. Landing Page UI Design
<landing-page-ui-design>
En esta sección se traducen la arquitectura de la información y las decisiones de diseño en interfaces visuales para la página de aterrizaje (Landing Page) de SmartFinance Drive. Para permitir una inspección detallada sin pérdidas de resolución ni saltos de página con títulos aislados, los diseños estructurales y de alta fidelidad se presentan divididos en dos partes correlativas.

=== 4.3.1. Landing Page Wireframe
<landing-page-wireframe>
#figure(image("../../assets/images/Chapter-4/smartfinance-drive-landing-wireframe-part1.png", width: 65.0%, alt: "smartfinance-drive-landing-wireframe-part1"),
  caption: [
    smartfinance-drive-landing-wireframe-part1
  ]
)

#figure(image("../../assets/images/Chapter-4/smartfinance-drive-landing-wireframe-part2.png", width: 65.0%, alt: "smartfinance-drive-landing-wireframe-part2"),
  caption: [
    smartfinance-drive-landing-wireframe-part2
  ]
)

=== 4.3.2. Landing Page Mock-up
<landing-page-mock-up>
#figure(image("../../assets/images/Chapter-4/smartfinance-drive-landing-mockup-part1.png", width: 65.0%, alt: "smartfinance-drive-landing-mockup-part1"),
  caption: [
    smartfinance-drive-landing-mockup-part1
  ]
)

#figure(image("../../assets/images/Chapter-4/smartfinance-drive-landing-mockup-part2.png", width: 65.0%, alt: "smartfinance-drive-landing-mockup-part2"),
  caption: [
    smartfinance-drive-landing-mockup-part2
  ]
)

== 4.4. Mobile Applications UX/UI Design
<mobile-applications-uxui-design>
El alcance de diseño de la aplicación móvil se limita exclusivamente al #strong[consumidor interesado en adquirir un vehículo (comprador)], abarcando la exploración del catálogo, detalle vehicular, simulación crediticia y gestión de su perfil; los flujos de concesionarias y entidades financieras se diseñan únicamente para la aplicación web.

=== 4.4.1. Mobile Applications Wireframes
<mobile-applications-wireframes>
#figure(image("../../assets/images/Chapter-4/mobile-wireframe-1.png", width: 45.0%, alt: "mobile-wireframe-1"),
  caption: [
    mobile-wireframe-1
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-2.png", width: 45.0%, alt: "mobile-wireframe-2"),
  caption: [
    mobile-wireframe-2
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-3.png", width: 45.0%, alt: "mobile-wireframe-3"),
  caption: [
    mobile-wireframe-3
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-4.png", width: 45.0%, alt: "mobile-wireframe-4"),
  caption: [
    mobile-wireframe-4
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-5.png", width: 45.0%, alt: "mobile-wireframe-5"),
  caption: [
    mobile-wireframe-5
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-6.png", width: 45.0%, alt: "mobile-wireframe-6"),
  caption: [
    mobile-wireframe-6
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-7.png", width: 45.0%, alt: "mobile-wireframe-7"),
  caption: [
    mobile-wireframe-7
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-8.png", width: 45.0%, alt: "mobile-wireframe-8"),
  caption: [
    mobile-wireframe-8
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-9.png", width: 45.0%, alt: "mobile-wireframe-9"),
  caption: [
    mobile-wireframe-9
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-10.png", width: 45.0%, alt: "mobile-wireframe-10"),
  caption: [
    mobile-wireframe-10
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-11.png", width: 45.0%, alt: "mobile-wireframe-11"),
  caption: [
    mobile-wireframe-11
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-12.png", width: 45.0%, alt: "mobile-wireframe-12"),
  caption: [
    mobile-wireframe-12
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-13.png", width: 45.0%, alt: "mobile-wireframe-13"),
  caption: [
    mobile-wireframe-13
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-14.png", width: 45.0%, alt: "mobile-wireframe-14"),
  caption: [
    mobile-wireframe-14
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-15.png", width: 45.0%, alt: "mobile-wireframe-15"),
  caption: [
    mobile-wireframe-15
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-16.png", width: 45.0%, alt: "mobile-wireframe-16"),
  caption: [
    mobile-wireframe-16
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-17.png", width: 45.0%, alt: "mobile-wireframe-17"),
  caption: [
    mobile-wireframe-17
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-18.png", width: 45.0%, alt: "mobile-wireframe-18"),
  caption: [
    mobile-wireframe-18
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-19.png", width: 45.0%, alt: "mobile-wireframe-19"),
  caption: [
    mobile-wireframe-19
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-20.png", width: 45.0%, alt: "mobile-wireframe-20"),
  caption: [
    mobile-wireframe-20
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-21.png", width: 45.0%, alt: "mobile-wireframe-21"),
  caption: [
    mobile-wireframe-21
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-22.png", width: 45.0%, alt: "mobile-wireframe-22"),
  caption: [
    mobile-wireframe-22
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-23.png", width: 45.0%, alt: "mobile-wireframe-23"),
  caption: [
    mobile-wireframe-23
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-24.png", width: 45.0%, alt: "mobile-wireframe-24"),
  caption: [
    mobile-wireframe-24
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-25.png", width: 45.0%, alt: "mobile-wireframe-25"),
  caption: [
    mobile-wireframe-25
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-wireframe-26.png", width: 45.0%, alt: "mobile-wireframe-26"),
  caption: [
    mobile-wireframe-26
  ]
)

- #strong[Enlace interactivo de Wireframes Móviles en Figma:] #link("https://www.figma.com/design/IsJBORA34fGF5Yn55ItYDy/SmartFinance-Drive?node-id=43-2&p=f&t=1a39oiBBrjhbTbCe-0")

=== 4.4.2. Mobile Applications Wireflow Diagrams
<mobile-applications-wireflow-diagrams>
Esta sección presenta los Wireflows propuestos para la aplicación móvil. Cada diagrama refleja un User Goal específico para los distintos User Personas, mostrando cómo la interacción en la pantalla táctil genera representaciones de nuevos estados en el flujo de la aplicación.

#strong[Wireflow 1: Descubrimiento y Pre-evaluación Crediticia Móvil]

#figure(image("../../assets/images/Chapter-4/mobile-wireflow-1.png", alt: "mobile-wireflow-1"),
  caption: [
    mobile-wireflow-1
  ]
)

- #strong[User Persona:] Carlos Mendoza (Comprador Interesado)

- #strong[User Goal:] Explorar el catálogo de vehículos filtrando por presupuesto, comparar opciones y solicitar la pre-evaluación crediticia desde su smartphone.

- #strong[Explicación del Flujo y Estados UI:] El flujo inicia en la pantalla de "Bienvenida" del comprador, donde se destacan vehículos según rango de precio. El usuario navega hacia el catálogo y aplica filtros por presupuesto y características. A partir de los resultados, accede a la vista de "Detalle del Vehículo". Si desea contrastar opciones, activa la función de "Comparar Vehículos", dividiendo la pantalla para evaluar dos unidades simultáneamente. Finalmente, al decidirse, avanza al formulario de "Pre-evaluación Crediticia", completando sus datos de identidad y financieros para estimar su capacidad crediticia.

#strong[Wireflow 2: Monitoreo de Rendimiento y Creación de Campañas (B2B)]

#figure(image("../../assets/images/Chapter-4/mobile-wireflow-2.png", alt: "mobile-wireflow-2"),
  caption: [
    mobile-wireflow-2
  ]
)

- #strong[User Persona:] Valeria Rojas (Concesionaria de Autos Nuevos)

- #strong[User Goal:] Revisar las métricas de captación de leads en tiempo real y aplicar bonos de descuento inmediatos a su inventario para acelerar ventas.

- #strong[Explicación del Flujo y Estados UI:] El flujo comienza en el "Resumen Mensual" del panel de administración (Drive Admin), donde la concesionaria visualiza métricas clave como Prospectos calificados e Interacciones Diarias. Desde allí, el usuario transita a la pantalla "Bono de Descuento" para configurar una campaña especial, ingresando el nombre y el monto del descuento. Al presionar "Crear y Aplicar Bono", el sistema genera un estado de vista previa en tarjeta. El flujo concluye actualizando la vista de "Inventario Activo", donde el vehículo seleccionado refleja el nuevo precio ajustado y la etiqueta de disponibilidad.

#strong[Wireflow 3: Gestión de Inventario y Certificación de Seminuevos (B2B)]

#figure(image("../../assets/images/Chapter-4/mobile-wireflow-3.png", alt: "mobile-wireflow-3"),
  caption: [
    mobile-wireflow-3
  ]
)

- #strong[User Persona:] Roberto García (Concesionaria de Autos Usados)

- #strong[User Goal:] Administrar el catálogo de seminuevos desde el patio de ventas, actualizar estados y registrar nuevas certificaciones de inspección.

- #strong[Explicación del Flujo y Estados UI:] El flujo inicia en el módulo de "Gestión de Seminuevos", que muestra indicadores de rotación y calidad de inventario. El usuario navega hacia el "Inventario Activo", visualizando la lista completa de unidades publicadas. Al seleccionar una unidad para certificar, la aplicación transita al formulario de "Nueva Certificación", permitiendo registrar los detalles de la inspección mecánica y legal. Finalmente, tras confirmar la certificación, el sistema avanza a la pantalla de "Datos del Vehículo" para completar la publicación, alterando el estado de la unidad en la base de datos a "Certificado".

- #strong[Enlace interactivo de Wireflows Móviles en Overflow:] #link("https://overflow.io/s/JPKMSWFD")

=== 4.4.3. Mobile Applications Mock-ups
<mobile-applications-mock-ups>
#figure(image("../../assets/images/Chapter-4/mobile-mockups-1.png", width: 45.0%, alt: "mobile-mockups-1"),
  caption: [
    mobile-mockups-1
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-2.png", width: 45.0%, alt: "mobile-mockups-2"),
  caption: [
    mobile-mockups-2
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-3.png", width: 45.0%, alt: "mobile-mockups-3"),
  caption: [
    mobile-mockups-3
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-4.png", width: 45.0%, alt: "mobile-mockups-4"),
  caption: [
    mobile-mockups-4
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-5.png", width: 45.0%, alt: "mobile-mockups-5"),
  caption: [
    mobile-mockups-5
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-6.png", width: 45.0%, alt: "mobile-mockups-6"),
  caption: [
    mobile-mockups-6
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-7.png", width: 45.0%, alt: "mobile-mockups-7"),
  caption: [
    mobile-mockups-7
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-8.png", width: 45.0%, alt: "mobile-mockups-8"),
  caption: [
    mobile-mockups-8
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-9.png", width: 45.0%, alt: "mobile-mockups-9"),
  caption: [
    mobile-mockups-9
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-10.png", width: 45.0%, alt: "mobile-mockups-10"),
  caption: [
    mobile-mockups-10
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-11.png", width: 45.0%, alt: "mobile-mockups-11"),
  caption: [
    mobile-mockups-11
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-12.png", width: 45.0%, alt: "mobile-mockups-12"),
  caption: [
    mobile-mockups-12
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-13.png", width: 45.0%, alt: "mobile-mockups-13"),
  caption: [
    mobile-mockups-13
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-14.png", width: 45.0%, alt: "mobile-mockups-14"),
  caption: [
    mobile-mockups-14
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-15.png", width: 45.0%, alt: "mobile-mockups-15"),
  caption: [
    mobile-mockups-15
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-16.png", width: 45.0%, alt: "mobile-mockups-16"),
  caption: [
    mobile-mockups-16
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-17.png", width: 45.0%, alt: "mobile-mockups-17"),
  caption: [
    mobile-mockups-17
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-18.png", width: 45.0%, alt: "mobile-mockups-18"),
  caption: [
    mobile-mockups-18
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-19.png", width: 45.0%, alt: "mobile-mockups-19"),
  caption: [
    mobile-mockups-19
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-20.png", width: 45.0%, alt: "mobile-mockups-20"),
  caption: [
    mobile-mockups-20
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-21.png", width: 45.0%, alt: "mobile-mockups-21"),
  caption: [
    mobile-mockups-21
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-22.png", width: 45.0%, alt: "mobile-mockups-22"),
  caption: [
    mobile-mockups-22
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-23.png", width: 45.0%, alt: "mobile-mockups-23"),
  caption: [
    mobile-mockups-23
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-24.png", width: 45.0%, alt: "mobile-mockups-24"),
  caption: [
    mobile-mockups-24
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-25.png", width: 45.0%, alt: "mobile-mockups-25"),
  caption: [
    mobile-mockups-25
  ]
)

#figure(image("../../assets/images/Chapter-4/mobile-mockups-26.png", width: 45.0%, alt: "mobile-mockups-26"),
  caption: [
    mobile-mockups-26
  ]
)

- #strong[Enlace interactivo de Mockups Móviles en Figma:] #link("https://www.figma.com/design/IsJBORA34fGF5Yn55ItYDy/SmartFinance-Drive?node-id=43-2&p=f&t=1a39oiBBrjhbTbCe-0")

=== 4.4.4. Mobile Applications User Flow Diagrams
<mobile-applications-user-flow-diagrams>
Esta sección detalla los flujos de usuario (User Flows) adaptados a la interfaz de la aplicación móvil, garantizando coherencia lógica con la versión web pero optimizados para interacciones táctiles y pantallas reducidas.

#strong[Mobile User Flow 1: Pre-evaluación Crediticia Móvil]

#figure(image("../../assets/images/Chapter-4/mobile-userflow-1.png", alt: "mobile-userflow-1"),
  caption: [
    mobile-userflow-1
  ]
)

- #strong[User Persona:] Carlos Mendoza (Comprador Interesado)

- #strong[User Goal:] Completar la solicitud de pre-evaluación financiera desde la aplicación móvil.

- #strong[Explicación del Flujo, Decisiones y Errores:] El flujo comienza en la vista "Detalle del Vehículo", donde el usuario presiona "Solicitar Pre-evaluación". El sistema despliega un modal inferior donde se ingresan los datos de DNI, ingresos mensuales y situación laboral. A continuación, un nodo de decisión bifurca el flujo según la validación del Buró Crediticio:

  - #strong[Happy Path:] Si el historial es positivo, el sistema aprueba la viabilidad del crédito y navega automáticamente a la pantalla "Resultado Aprobado", permitiendo descargar la constancia y conectarse con la concesionaria.
  - #strong[Unhappy Path:] Si el historial crediticio presenta observaciones o no califica, la app despliega el estado alternativo "Evaluación No Favorable", sugiriendo al usuario ajustar su cuota inicial o explorar vehículos de menor valor.

#strong[Mobile User Flow 2: Gestión Móvil de Bonos y Campañas]

#figure(image("../../assets/images/Chapter-4/mobile-userflow-2.png", alt: "mobile-userflow-2"),
  caption: [
    mobile-userflow-2
  ]
)

- #strong[User Persona:] Valeria Rojas (Concesionaria de Autos Nuevos)

- #strong[User Goal:] Crear un bono de descuento para un lote de vehículos específicos.

- #strong[Explicación del Flujo, Decisiones y Errores:] Desde el menú lateral de la app administrativa, el usuario accede a "Campañas y Bonos" y selecciona "Crear Nuevo Bono". Ingresa el porcentaje y fecha de vigencia. El sistema evalúa:

  - #strong[Happy Path:] Si los campos son válidos y el descuento no supera el margen permitido, el bono se aplica exitosamente, retornando a la lista con la confirmación "Bono Activo".
  - #strong[Unhappy Path:] Si el usuario ingresa un descuento superior al límite configurado por la gerencia, el sistema bloquea el botón y resalta el campo en rojo con el mensaje de error "Descuento excede el límite permitido".

#strong[Mobile User Flow 3: Atención de Prospectos Móvil]

#figure(image("../../assets/images/Chapter-4/mobile-userflow-3.png", alt: "mobile-userflow-3"),
  caption: [
    mobile-userflow-3
  ]
)

- #strong[User Persona:] Roberto García (Concesionaria de Autos Usados)

- #strong[User Goal:] Revisar notificaciones de prospectos y coordinar el seguimiento comercial de solicitudes.

- #strong[Descripción del Happy Path:] El representante comercial inicia el flujo en la tarjeta móvil del prospecto "Carlos Mendoza". El primer rombo de decisión representa la evaluación de viabilidad del prospecto. Al considerarlo apto, transita a la interfaz de detalle de solicitud en la app para consultar los datos de contacto y la simulación asociada. El segundo rombo de decisión representa la confirmación del contacto telefónico o por correo para coordinar la cita de prueba de manejo (#emph[test drive]). Con la cita acordada, el flujo llega al nodo de éxito final.

- #strong[Descripción del Unhappy Path 1 (Rechazo de Lead):] Si el representante comercial determina en el primer rombo que el prospecto no es apto o los datos son inválidos, finaliza el flujo anticipadamente, archivando el registro.

- #strong[Descripción del Unhappy Path 2 (Sin respuesta de contacto):] Si en el segundo rombo el cliente no responde a la llamada o correo de contacto, el flujo termina en un nodo pendiente inferior, a la espera de un nuevo intento de seguimiento.

- #strong[Enlace interactivo de User Flows Móviles en Overflow:] #link("https://overflow.io/s/JPKMSWFD")

== 4.5. Mobile Applications Prototyping
<mobile-applications-prototyping>
=== 4.5.1. Android Mobile Applications Prototyping
<android-mobile-applications-prototyping>
#link("https://upcedupe-my.sharepoint.com/personal/u20231b120_upc_edu_pe/_layouts/15/stream.aspx?id=%2Fpersonal%2Fu20231b120%5Fupc%5Fedu%5Fpe%2FDocuments%2FVideos%5FDise%C3%B1odeExperimentos%2FPrototipo%20Android%2Emp4&nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJTdHJlYW1XZWJBcHAiLCJyZWZlcnJhbFZpZXciOiJTaGFyZURpYWxvZy1MaW5rIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXcifX0&ga=1&referrer=StreamWebApp%2EWeb&referrerScenario=AddressBarCopied%2Eview%2Ea167f36b%2D6ab9%2D4b43%2Dac6d%2D5be3407131c0")

=== 4.5.2. iOS Mobile Applications Prototyping
<ios-mobile-applications-prototyping>
#link("https://upcedupe-my.sharepoint.com/personal/u20231b120_upc_edu_pe/_layouts/15/stream.aspx?id=%2Fpersonal%2Fu20231b120%5Fupc%5Fedu%5Fpe%2FDocuments%2FVideos%5FDise%C3%B1odeExperimentos%2FPrototipo%20Iphone%2Emp4&nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJTdHJlYW1XZWJBcHAiLCJyZWZlcnJhbFZpZXciOiJTaGFyZURpYWxvZy1MaW5rIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXcifX0&ga=1&referrer=StreamWebApp%2EWeb&referrerScenario=AddressBarCopied%2Eview%2Ee04382ee%2D4fe6%2D4860%2Daf80%2Dda7f7f9cfd64")

== 4.6. Web Applications UX/UI Design
<web-applications-uxui-design>
=== 4.6.1. Web Applications Wireframes
<web-applications-wireframes>
#figure(image("../../assets/images/Chapter-4/webapp-wireframe-1.png", alt: "webapp-wireframe-1"),
  caption: [
    webapp-wireframe-1
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-2.png", alt: "webapp-wireframe-2"),
  caption: [
    webapp-wireframe-2
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-3.png", alt: "webapp-wireframe-3"),
  caption: [
    webapp-wireframe-3
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-4.png", alt: "webapp-wireframe-4"),
  caption: [
    webapp-wireframe-4
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-5.png", alt: "webapp-wireframe-5"),
  caption: [
    webapp-wireframe-5
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-6.png", alt: "webapp-wireframe-6"),
  caption: [
    webapp-wireframe-6
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-7.png", alt: "webapp-wireframe-7"),
  caption: [
    webapp-wireframe-7
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-8.png", alt: "webapp-wireframe-8"),
  caption: [
    webapp-wireframe-8
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-9.png", alt: "webapp-wireframe-9"),
  caption: [
    webapp-wireframe-9
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-10.png", alt: "webapp-wireframe-10"),
  caption: [
    webapp-wireframe-10
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-11.png", alt: "webapp-wireframe-11"),
  caption: [
    webapp-wireframe-11
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-12.png", alt: "webapp-wireframe-12"),
  caption: [
    webapp-wireframe-12
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-13.png", alt: "webapp-wireframe-13"),
  caption: [
    webapp-wireframe-13
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-14.png", alt: "webapp-wireframe-14"),
  caption: [
    webapp-wireframe-14
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-15.png", alt: "webapp-wireframe-15"),
  caption: [
    webapp-wireframe-15
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-16.png", alt: "webapp-wireframe-16"),
  caption: [
    webapp-wireframe-16
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-17.png", alt: "webapp-wireframe-17"),
  caption: [
    webapp-wireframe-17
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-18.png", alt: "webapp-wireframe-18"),
  caption: [
    webapp-wireframe-18
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-19.png", alt: "webapp-wireframe-19"),
  caption: [
    webapp-wireframe-19
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-20.png", alt: "webapp-wireframe-20"),
  caption: [
    webapp-wireframe-20
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-21.png", alt: "webapp-wireframe-21"),
  caption: [
    webapp-wireframe-21
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-22.png", alt: "webapp-wireframe-22"),
  caption: [
    webapp-wireframe-22
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-23.png", alt: "webapp-wireframe-23"),
  caption: [
    webapp-wireframe-23
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-24.png", alt: "webapp-wireframe-24"),
  caption: [
    webapp-wireframe-24
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-25.png", alt: "webapp-wireframe-25"),
  caption: [
    webapp-wireframe-25
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-wireframe-26.png", alt: "webapp-wireframe-26"),
  caption: [
    webapp-wireframe-26
  ]
)

- #strong[Enlace interactivo de Wireframes Web en Figma:] #link("https://www.figma.com/design/IsJBORA34fGF5Yn55ItYDy/SmartFinance-Drive?node-id=43-2&p=f&t=1a39oiBBrjhbTbCe-0")

=== 4.6.2. Web Applications Wireflow Diagrams
<web-applications-wireflow-diagrams>
Esta sección presenta los Wireflows propuestos para la aplicación web. Los flujos ilustran cómo la interacción del usuario genera cambios de estado en la interfaz para cumplir sus objetivos principales.

#strong[Wireflow 1: Búsqueda Multicanal y Solicitud de Pre-evaluación]

#figure(image("../../assets/images/Chapter-4/webapp-wireflow-1.png", alt: "webapp-wireflow-1"),
  caption: [
    webapp-wireflow-1
  ]
)

- #strong[User Persona:] Carlos Mendoza (Comprador Interesado)

- #strong[User Goal:] Explorar el catálogo unificado mediante filtros avanzados en pantalla grande y completar la solicitud de pre-evaluación crediticia.

- #strong[Explicación del Flujo y Estados UI:] El flujo comienza en la "Página de Inicio Web", donde el usuario interactúa con la barra de búsqueda principal. Al aplicar filtros por rango de precio y tipo de vehículo, la plataforma transita al "Catálogo de Resultados", actualizando dinámicamente la grilla de vehículos disponibles. El usuario hace clic en una tarjeta para abrir la "Ficha Técnica Completa", visualizando especificaciones detalladas, galería y simulador de cuotas. Al presionar "Pre-evaluar Crédito", el sistema activa un modal en primer plano con el formulario financiero. Al enviarlo con éxito, se despliega el estado de "Confirmación de Envío", mostrando el resumen de la solicitud y las entidades bancarias asociadas.

#strong[Wireflow 2: Panel de Rendimiento y Gestión de Bonos B2B]

#figure(image("../../assets/images/Chapter-4/webapp-wireflow-2.png", alt: "webapp-wireflow-2"),
  caption: [
    webapp-wireflow-2
  ]
)

- #strong[User Persona:] Valeria Rojas (Concesionaria de Autos Nuevos)

- #strong[User Goal:] Monitorear el embudo de ventas en el dashboard de escritorio y configurar bonos promocionales para acelerar la rotación de stock.

- #strong[Explicación del Flujo y Estados UI:] El usuario inicia sesión en el portal "Drive Admin B2B" accediendo al "Dashboard Principal", el cual consolida gráficos de conversión y prospectos recientes. Desde la barra lateral, navega a la sección "Campañas y Bonos", pasando al estado de listado de promociones activas. Al accionar el botón "Nuevo Bono", el sistema abre una vista dividida con el formulario de configuración a la izquierda y la vista previa del catálogo a la derecha. Tras ingresar los parámetros y guardar, el sistema recarga la tabla de "Inventario", reflejando los nuevos precios promocionales con etiquetas destacadas.

#strong[Wireflow 3: Administración de Equipo de Ventas y Asignaciones]

#figure(image("../../assets/images/Chapter-4/webapp-wireflow-3.png", alt: "webapp-wireflow-3"),
  caption: [
    webapp-wireflow-3
  ]
)

- #strong[User Persona:] Administrador de Concesionaria / Gerente Comercial

- #strong[User Goal:] Monitorear el desempeño del equipo de ventas, registrar nuevos ejecutivos comerciales y reasignar prospectos para optimizar la tasa de cierre.

- #strong[Explicación del Flujo y Estados UI:] El flujo inicia en el panel general, desde donde el administrador accede a la sección "Control de Asesores" o "Equipo de Ventas". La interfaz presenta una lista de los ejecutivos registrados junto con sus métricas operativas. Al seleccionar la acción de editar sobre un perfil, la vista cambia a un formulario de "Edición de Ejecutivo" donde se pueden modificar roles o reasignar carteras de prospectos. Al guardar, el flujo finaliza confirmando la acción y reflejando el nuevo estado organizativo de la agencia en el sistema.

- #strong[Enlace interactivo de Wireflows Web en Overflow:] #link("https://overflow.io/s/JPKMSWFD")

=== 4.6.3. Web Applications Mock-ups
<web-applications-mock-ups>
#figure(image("../../assets/images/Chapter-4/webapp-mockups-1.png", alt: "webapp-mockups-1"),
  caption: [
    webapp-mockups-1
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-2.png", alt: "webapp-mockups-2"),
  caption: [
    webapp-mockups-2
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-3.png", alt: "webapp-mockups-3"),
  caption: [
    webapp-mockups-3
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-4.png", alt: "webapp-mockups-4"),
  caption: [
    webapp-mockups-4
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-5.png", alt: "webapp-mockups-5"),
  caption: [
    webapp-mockups-5
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-6.png", alt: "webapp-mockups-6"),
  caption: [
    webapp-mockups-6
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-7.png", alt: "webapp-mockups-7"),
  caption: [
    webapp-mockups-7
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-8.png", alt: "webapp-mockups-8"),
  caption: [
    webapp-mockups-8
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-9.png", alt: "webapp-mockups-9"),
  caption: [
    webapp-mockups-9
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-10.png", alt: "webapp-mockups-10"),
  caption: [
    webapp-mockups-10
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-11.png", alt: "webapp-mockups-11"),
  caption: [
    webapp-mockups-11
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-12.png", alt: "webapp-mockups-12"),
  caption: [
    webapp-mockups-12
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-13.png", alt: "webapp-mockups-13"),
  caption: [
    webapp-mockups-13
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-14.png", alt: "webapp-mockups-14"),
  caption: [
    webapp-mockups-14
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-15.png", alt: "webapp-mockups-15"),
  caption: [
    webapp-mockups-15
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-16.png", alt: "webapp-mockups-16"),
  caption: [
    webapp-mockups-16
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-17.png", alt: "webapp-mockups-17"),
  caption: [
    webapp-mockups-17
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-18.png", alt: "webapp-mockups-18"),
  caption: [
    webapp-mockups-18
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-19.png", alt: "webapp-mockups-19"),
  caption: [
    webapp-mockups-19
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-20.png", alt: "webapp-mockups-20"),
  caption: [
    webapp-mockups-20
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-21.png", alt: "webapp-mockups-21"),
  caption: [
    webapp-mockups-21
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-22.png", alt: "webapp-mockups-22"),
  caption: [
    webapp-mockups-22
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-23.png", alt: "webapp-mockups-23"),
  caption: [
    webapp-mockups-23
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-24.png", alt: "webapp-mockups-24"),
  caption: [
    webapp-mockups-24
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-25.png", alt: "webapp-mockups-25"),
  caption: [
    webapp-mockups-25
  ]
)

#figure(image("../../assets/images/Chapter-4/webapp-mockups-26.png", alt: "webapp-mockups-26"),
  caption: [
    webapp-mockups-26
  ]
)

- #strong[Enlace interactivo de Mockups Web en Figma:] #link("https://www.figma.com/design/IsJBORA34fGF5Yn55ItYDy/SmartFinance-Drive?node-id=43-2&p=f&t=1a39oiBBrjhbTbCe-0")

=== 4.6.4. Web Applications User Flow Diagrams
<web-applications-user-flow-diagrams>
Esta sección presenta la propuesta de User Flows para la aplicación web. Se ha considerado un User Flow para cada objetivo principal, incluyendo los mock-ups de las pantallas, la ruta esperada (Happy Path) y las rutas alternativas de error (Unhappy Paths) dictadas por los nodos de decisión del sistema.

#strong[Web User Flow 1: Solicitud de Pre-evaluación Crediticia]

#figure(image("../../assets/images/Chapter-4/webapp-userflow-1.png", alt: "webapp-userflow-1"),
  caption: [
    webapp-userflow-1
  ]
)

- #strong[User Persona:] Carlos Mendoza (Comprador Interesado)

- #strong[User Goal:] Solicitar la evaluación de crédito vehicular para una unidad específica desde la plataforma web.

- #strong[Explicación del Flujo, Decisiones y Errores:] Desde la ficha del vehículo, el usuario hace clic en "Solicitar Financiamiento". El sistema valida si el usuario ha iniciado sesión; de lo contrario, abre el modal de autenticación. Una vez autenticado, se completa el formulario de ingresos y datos bancarios:

  - #strong[Happy Path:] Si el sistema bancario responde con aprobación, se genera la ficha de pre-aprobación en PDF y se envía una notificación a la concesionaria.
  - #strong[Unhappy Path:] Si la entidad financiera rechaza la solicitud por capacidad de endeudamiento insuficiente, el sistema muestra la pantalla de "Propuestas Alternativas", sugiriendo modelos con cuotas menores acordes al perfil evaluado.

#strong[Web User Flow 2: Aplicación de Campañas y Bonos]

#figure(image("../../assets/images/Chapter-4/webapp-userflow-2.png", alt: "webapp-userflow-2"),
  caption: [
    webapp-userflow-2
  ]
)

- #strong[User Persona:] Valeria Rojas (Concesionaria de Autos Nuevos)

- #strong[User Goal:] Crear y publicar una campaña de descuento masivo para vehículos en stock prolongado.

- #strong[Explicación del Flujo, Decisiones y Errores:] Desde el panel B2B, la concesionaria selecciona múltiples unidades y hace clic en "Aplicar Descuento Masivo". Ingresa el monto o porcentaje:

  - #strong[Happy Path:] Si las unidades seleccionadas son elegibles, el sistema calcula los nuevos precios y actualiza el catálogo público instantáneamente.
  - #strong[Unhappy Path:] Si alguna unidad seleccionada ya cuenta con una promoción activa incompatible, el sistema señala el conflicto y solicita confirmación para sobreescribir la oferta anterior.

#strong[Web User Flow 3: Gestión y Atención de Prospectos]

#figure(image("../../assets/images/Chapter-4/webapp-userflow-3.png", alt: "webapp-userflow-3"),
  caption: [
    webapp-userflow-3
  ]
)

- #strong[User Persona:] Roberto García (Concesionaria de Autos Usados)

- #strong[User Goal:] Evaluar la viabilidad de un prospecto y contactarlo para agendar una cita.

- #strong[Descripción del Happy Path:] El gerente comercial inicia en el detalle del prospecto "Carlos Mendoza". En el primer rombo de decisión, el gerente evalúa si el perfil del comprador es viable. Al determinar que sí, transita a la "Bandeja de Entrada" (Mensajes) para contactar al cliente. Durante la conversación, un segundo rombo de decisión evalúa si el cliente confirma la disponibilidad para la cita. Al recibir respuesta afirmativa, el flujo termina exitosamente en la confirmación.

- #strong[Descripción del Unhappy Path 1 (Lead descartado):] Si en el primer rombo el perfil financiero del prospecto no es apto, el flujo se desvía hacia el final, descartando el contacto.

- #strong[Descripción del Unhappy Path 2 (Sin respuesta):] Si el cliente no confirma la cita en el segundo rombo, el flujo se pausa derivando a un estado alternativo pendiente.

- #strong[Enlace interactivo de User Flows Web en Overflow:] #link("https://overflow.io/s/JPKMSWFD")

== 4.7. Web Applications Prototyping
<web-applications-prototyping>
#link("https://upcedupe-my.sharepoint.com/personal/u20231b120_upc_edu_pe/_layouts/15/stream.aspx?id=%2Fpersonal%2Fu20231b120%5Fupc%5Fedu%5Fpe%2FDocuments%2FVideos%5FDise%C3%B1odeExperimentos%2FPrototipo%20WebApp%2Emp4&nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJTdHJlYW1XZWJBcHAiLCJyZWZlcnJhbFZpZXciOiJTaGFyZURpYWxvZy1MaW5rIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXcifX0&ga=1&referrer=StreamWebApp%2EWeb&referrerScenario=AddressBarCopied%2Eview%2Ede73efa3%2Deae7%2D4cf7%2D8c90%2Dc09d17c6b910")

== 4.8. Domain-Driven Software Architecture
<domain-driven-software-architecture>
A continuación se presenta la documentación detallada de la arquitectura de software basada en el modelo C4 y en los principios de Domain-Driven Design (DDD).

- #strong[Código DSL de la Arquitectura C4 en el repositorio:] #link("https://github.com/tux-squad/smartfinance-drive-project-report/blob/main/assets/software_architecture_diagrams.dls")

=== 4.8.1. Software Architecture Context Diagram
<software-architecture-context-diagram>
El diagrama de contexto (Nivel 1) ilustra la plataforma SmartFinance Drive como el sistema central que conecta la oferta y la demanda del sector automotriz. En este nivel se identifican las interacciones principales con los actores y sistemas externos:

#figure(image("../../assets/images/Chapter-4/ContextDiagram.png", alt: "Context Diagram"),
  caption: [
    Context Diagram
  ]
)

- #strong[Comprador Interesado]: Usuario final que busca vehículos en el catálogo, realiza simulaciones de crédito y solicita pre-evaluaciones crediticias.

- #strong[Concesionaria]: Cliente corporativo que publica su inventario de vehículos nuevos o usados, atiende a los prospectos (leads) y gestiona el pago de sus membresías B2B.

- #strong[Super Administrador]: Actor encargado de gestionar la configuración global de la plataforma, administrar usuarios, entidades financieras y definir los planes de negocio.

- #strong[Servicios SUNAT (Externo)]: Sistema gubernamental utilizado para la validación de números de RUC, estado y condición de las empresas.

- #strong[Entidades Financieras (Externo)]: Bancos aliados que proveen las tasas de referencia (TEA/TCEA) y ejecutan la validación externa de las pre-aprobaciones crediticias.

- #strong[Stripe (Externo)]: Pasarela de pagos encargada de procesar los cobros de las suscripciones B2B y la facturación de las concesionarias.

#divider()

=== 4.8.2. Software Architecture Container Diagrams
<software-architecture-container-diagrams>
El diagrama de contenedores (Nivel 2) desglosa el sistema SmartFinance Drive en sus aplicaciones principales y componentes de almacenamiento de datos. El sistema se estructura de la siguiente manera:

#figure(image("../../assets/images/Chapter-4/ContainerDiagram.png", alt: "Container Diagram"),
  caption: [
    Container Diagram
  ]
)

- #strong[Landing Page]: Aplicación web estática (HTML/CSS/JS) orientada a la presentación del producto y conversión de visitantes.

- #strong[Web Application]: Frontend tipo SPA desarrollado en Vue.js, que proporciona las interfaces para el catálogo de compradores, el panel B2B de concesionarias y el backoffice administrativo.

- #strong[Mobile App]: Aplicación móvil nativa para iOS y Android, enfocada exclusivamente en el consumidor interesado en adquirir un vehículo (búsqueda ágil de autos, consulta de detalle, simulación crediticia y perfil del comprador); la gestión comercial de concesionarias y la evaluación de entidades financieras se realizan únicamente en la aplicación web.

- #strong[Backend API]: Implementado como una arquitectura monolítica modular basada en Java con Spring Boot. Este contenedor centraliza toda la lógica de negocio estructurada en 8 Bounded Contexts independientes.

- #strong[Base de Datos]: Sistema de gestión de bases de datos relacional PostgreSQL, encargado de almacenar de forma persistente la información de usuarios, simulaciones, inventario y facturación de todos los contextos.

#divider()

=== 4.8.3. Software Architecture Components Diagrams
<software-architecture-components-diagrams>
En el Nivel 3, se realiza un acercamiento a la estructura interna del Backend API. Al seguir los principios de Clean Architecture, cada Bounded Context se desglosa en cuatro capas principales: Interfaces (Controladores REST), Application (Casos de Uso), Domain (Reglas de negocio y Agregados) e Infrastructure (Adaptadores de persistencia y clientes externos).

#strong[Component Diagram: IAM Context]

El contexto IAM encapsula la lógica de autenticación, autorización y control de acceso del sistema.

#figure(image("../../assets/images/Chapter-4/ComponentDiagram_IAM.png", alt: "Component Diagram IAM"),
  caption: [
    Component Diagram IAM
  ]
)

- #strong[Responsabilidad]: Gestión del ciclo de vida de identidades, tokens JWT, revocaciones y roles (Comprador, Concesionaria, Administrador).

- #strong[Componentes clave]: El servicio de dominio `AuthenticationService` coordina la emisión y validación de credenciales a través del adaptador de persistencia en PostgreSQL.

#strong[Component Diagram: Profiles Context]

El contexto Profiles gestiona la información demográfica, de contacto y el historial operativo de los usuarios.

#figure(image("../../assets/images/Chapter-4/ComponentDiagram_Profiles.png", alt: "Component Diagram Profiles"),
  caption: [
    Component Diagram Profiles
  ]
)

- #strong[Responsabilidad]: Administración de perfiles individuales de compradores y perfiles corporativos de concesionarias.

- #strong[Componentes clave]: Implementa validaciones de completitud de perfil necesarias para desbloquear la funcionalidad de pre-evaluación crediticia.

#strong[Component Diagram: Catalog Context]

El contexto Catalog gestiona el inventario completo de vehículos nuevos y usados.

#figure(image("../../assets/images/Chapter-4/ComponentDiagram_Catalog.png", alt: "Component Diagram Catalog"),
  caption: [
    Component Diagram Catalog
  ]
)

- #strong[Responsabilidad]: Mantenimiento de especificaciones técnicas, precios, imágenes, kilometraje y estado de disponibilidad de cada vehículo publicado.

- #strong[Componentes clave]: Expone adaptadores de búsqueda optimizados para consultas de alta velocidad y filtrado por múltiples atributos.

#strong[Component Diagram: Partners Context]

El contexto Partners centraliza las integraciones con concesionarias y entidades financieras externas.

#figure(image("../../assets/images/Chapter-4/ComponentDiagram_Partners.png", alt: "Component Diagram Partners"),
  caption: [
    Component Diagram Partners
  ]
)

- #strong[Responsabilidad]: Administración de entidades bancarias asociadas, sus rangos de tasas (TEA/TCEA), comisiones de seguros y la integración con servicios gubernamentales.

- #strong[Componentes clave]: Administra los agregados `FinancialEntity` y `RateBenchmark`, y utiliza la capa de infraestructura para realizar llamadas HTTP externas a la API de SUNAT.

#strong[Component Diagram: Financing Context]

El contexto Financing representa el Core Domain de la plataforma.

#figure(image("../../assets/images/Chapter-4/ComponentDiagram_Financing.png", alt: "Component Diagram Financing"),
  caption: [
    Component Diagram Financing
  ]
)

- #strong[Responsabilidad]: Orquesta la creación de planes de financiamiento, genera cronogramas de cuotas aplicando el método francés y calcula indicadores como VAN, TIR y TCEA.

- #strong[Componentes clave]: El servicio de dominio `FinancingPlanBuilder` ejecuta los algoritmos matemáticos, y el agregado `Simulation` encapsula los periodos de pago generados para su persistencia en la base de datos.

#strong[Component Diagram: Scoring Context]

El contexto Scoring se encarga del análisis de viabilidad crediticia.

#figure(image("../../assets/images/Chapter-4/ComponentDiagram_Scoring.png", alt: "Component Diagram Scoring"),
  caption: [
    Component Diagram Scoring
  ]
)

- #strong[Responsabilidad]: Evalúa la capacidad de endeudamiento cruzando la cuota proyectada con los ingresos del usuario para calcular el Ratio de Cobertura de Deuda (DTI).

- #strong[Componentes clave]: Asigna un nivel de riesgo crediticio (Risk Tier) que se comunica directamente con el contexto de financiamiento para ajustar automáticamente la tasa de interés ofrecida.

#strong[Component Diagram: Projections Context]

El contexto Projections añade la capa de innovación para las decisiones inteligentes.

#figure(image("../../assets/images/Chapter-4/ComponentDiagram_Projections.png", alt: "Component Diagram Projections"),
  caption: [
    Component Diagram Projections
  ]
)

- #strong[Responsabilidad]: Estima la depreciación técnica y comercial del vehículo a lo largo del tiempo (2, 3 o 5 años).

- #strong[Componentes clave]: A través del agregado `DepreciationProjection`, contrasta la curva de valor del vehículo contra la cuota balón del crédito para aconsejar al usuario sobre la rentabilidad de su compra.

#strong[Component Diagram: Billing Context]

El contexto Billing gestiona la monetización y modelo de negocio de SmartFinance Drive.

#figure(image("../../assets/images/Chapter-4/ComponentDiagram_Billing.png", alt: "Component Diagram Billing"),
  caption: [
    Component Diagram Billing
  ]
)

- #strong[Responsabilidad]: Control de los planes de suscripción B2B (SaaS), facturación, y cobro de membresías a las concesionarias.

- #strong[Componentes clave]: Maneja los agregados `Subscription`, `Plan` e `Invoice`. Su capa de infraestructura integra el SDK de Stripe para la generación de checkouts de pago y la escucha asíncrona de webhooks.

== 4.9. Software Object-Oriented Design
<software-object-oriented-design>
=== 4.9.1. Class Diagrams
<class-diagrams>
El siguiente diagrama de clases general representa la estructura orientada a objetos de toda la plataforma SmartFinance. Se modelan las entidades principales del dominio y sus interacciones, promoviendo una separación clara de responsabilidades bajo el enfoque de Domain-Driven Design (DDD).

#figure(image("../../assets/images/Chapter-4/oopgeneral.png", alt: "General Class Diagram"),
  caption: [
    General Class Diagram
  ]
)

#strong[Bounded Context: Identity & Security]

Este diagrama representa el contexto de Identity & Security, el cual centraliza la autenticación, autorización y administración de usuarios del sistema. En este contexto, el Aggregate Root es `User`, el cual contiene la información de acceso y sus vínculos directos con los roles del sistema (`Role`). Además, se gestionan los tokens revocados (`RevokedToken`) para garantizar la integridad y seguridad de las sesiones activas. El diseño separa claramente las responsabilidades de identidad de la información personal del usuario.

#figure(image("../../assets/images/Chapter-4/oop1.png", alt: "Class diagram identity"),
  caption: [
    Class diagram identity
  ]
)

#strong[Bounded Context: Profile]

El contexto Profile encapsula todo lo relacionado con la representación y datos demográficos de los usuarios en el sistema. El Aggregate Root es `Profile`, que contiene la información no sensible y de contacto (nombres, teléfono, país), así como datos críticos para el negocio como ingresos mensuales y estado laboral. Este diseño permite a los usuarios gestionar su identidad financiera y es el punto de integración principal con los módulos de evaluación crediticia.

#figure(image("../../assets/images/Chapter-4/oop2.png", alt: "Class diagram profile"),
  caption: [
    Class diagram profile
  ]
)

#strong[Bounded Context: Subscriptions & Billing]

El diagrama de clases presentado pertenece al contexto de Subscriptions & Billing, el cual representa el núcleo de las funcionalidades relacionadas con la gestión de planes SaaS y facturación. El Aggregate Root principal es `Subscription`, que vincula a un usuario con un `Plan` específico. La entidad `Invoice` encapsula los datos relacionados con el cobro, montos y fechas de pago. Este diseño refleja un enfoque modular preparado para integraciones con gateways de pago externos (como Stripe) mediante capas de infraestructura.

#figure(image("../../assets/images/Chapter-4/oop3.png", alt: "Class diagram subscriptions"),
  caption: [
    Class diagram subscriptions
  ]
)

#strong[Bounded Context: Vehicle Catalog]

Este esquema representa la lógica del contexto de Vehicle Catalog. La clase principal es `Vehicle`, que almacena los detalles técnicos, de marca, modelo, año de fabricación y precio de los automóviles disponibles para financiamiento. Su diseño flexible permite gestionar de manera eficiente el catálogo que los usuarios explorarán antes de realizar una cotización.

#figure(image("../../assets/images/Chapter-4/oop4.png", alt: "Class diagram vehicle catalog"),
  caption: [
    Class diagram vehicle catalog
  ]
)

#strong[Bounded Context: Financial Configuration]

Este diagrama enfoca su diseño en la parametrización del mercado a través del contexto Financial Configuration. El Aggregate Root es `FinancialEntity`, representando a los bancos, cajas o instituciones de crédito. Se relaciona con `RateBenchmark`, que modela las tasas de referencia (TEA, TCEA), tipos de interés y reglas de negocio vigentes que dictan las condiciones de financiamiento en la plataforma.

#figure(image("../../assets/images/Chapter-4/oop5.png", alt: "Class diagram financial config"),
  caption: [
    Class diagram financial config
  ]
)

#strong[Bounded Context: Simulation]

Este esquema representa el contexto Simulation, el motor matemático y central del sistema. El Aggregate Root es `Simulation`, que encapsula todas las variables ingresadas por el usuario (cuota inicial, plazo, tasa seleccionada, monto financiado). Se compone de múltiples instancias de `SimulationPaymentPeriod`, las cuales modelan el detalle individual de cada cuota del cronograma de pagos (amortización, interés, seguros y saldos).

#figure(image("../../assets/images/Chapter-4/oop6.png", alt: "Class diagram simulation"),
  caption: [
    Class diagram simulation
  ]
)

#strong[Bounded Context: Planning]

El contexto de Planning aborda la proyección y viabilidad de las decisiones del usuario. Modela clases analíticas como `CreditScore`, que evalúa la capacidad de endeudamiento, ratio DTI (Debt-to-Income) y el nivel de riesgo del perfil frente a una simulación; y `DepreciationProjection`, que encapsula el comportamiento del valor del vehículo a lo largo del tiempo, permitiendo generar recomendaciones estratégicas al usuario.

#figure(image("../../assets/images/Chapter-4/oop7.png", alt: "Class diagram planning"),
  caption: [
    Class diagram planning
  ]
)

=== 4.9.2. Class Dictionary
<class-dictionary>
#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (left,left,),
    table.header([Entidad], [Descripción],),
    table.hline(),
    [#strong[User]], [Entidad raíz de seguridad que representa a cualquier persona que interactúa con la plataforma, almacenando sus credenciales de acceso y estado de cuenta.],
    [#strong[Role]], [Define los permisos y el nivel de acceso asignado a un usuario dentro del sistema (ej. Cliente, Administrador).],
    [#strong[RevokedToken]], [Entidad de seguridad utilizada para llevar el registro de tokens de sesión que han sido invalidados o han expirado.],
    [#strong[Profile]], [Contiene la información personal, laboral y financiera detallada del usuario, fundamental para la evaluación de perfiles crediticios.],
    [#strong[SunatRuc]], [Entidad de apoyo (o Value Object) utilizada para consultar y verificar información tributaria y empresarial conectada al usuario.],
    [#strong[Plan]], [Define los paquetes de suscripción disponibles en la plataforma, estableciendo límites operativos (ej. simulaciones máximas) y precios.],
    [#strong[Subscription]], [Representa el contrato activo o inactivo de un usuario con un plan específico, gestionando su ciclo de facturación.],
    [#strong[Invoice]], [Documento que registra los detalles de facturación, montos y el estado de los pagos recurrentes generados por una suscripción.],
    [#strong[Vehicle]], [Representa un automóvil disponible en el catálogo, detallando sus características físicas, estado, año de fabricación y precio de mercado.],
    [#strong[VehiclePage]], [Objeto que agrupa una lista paginada de vehículos para optimizar las consultas y búsquedas del catálogo en el frontend.],
    [#strong[FinancialEntity]], [Representa a un banco, caja o institución financiera aliada que provee las tasas y condiciones para los créditos vehiculares.],
    [#strong[RateBenchmark]], [Encapsula las tasas referenciales (TEA, TCEA) y condiciones macroeconómicas dictadas por una entidad financiera en un periodo de tiempo.],
    [#strong[Simulation]], [Representa un escenario de crédito vehicular generado por el usuario, consolidando el vehículo, la entidad financiera elegida, plazos y montos totales.],
    [#strong[SimulationPaymentPeriod]], [Modela el detalle individual de cada cuota dentro del cronograma de pagos de una simulación (desglose de interés, amortización de capital, seguros y saldos).],
    [#strong[CreditScore]], [Evaluación de riesgo financiero calculada para un perfil específico, indicando métricas clave como el ratio deuda-ingreso (DTI) para determinar viabilidad.],
    [#strong[DepreciationProjection]], [Análisis predictivo de la pérdida de valor de un vehículo en el tiempo, utilizado para aconsejar al usuario sobre la rentabilidad de su inversión a mediano y largo plazo.],
  )]
  , kind: table
  )

== 4.10. Database Design
<database-design>
=== 4.10.1. Relational/Non-Relational Database Diagram
<relationalnon-relational-database-diagram>
#figure(image("../../assets/images/Chapter-4/dbgeneral.png", alt: "Database diagram general"),
  caption: [
    Database diagram general
  ]
)

#strong[Bounded Context: Identity & Security]

Este esquema representa la lógica del contexto de identidad y seguridad de SmartFinance. La tabla `users` almacena las credenciales de acceso y controles de bloqueo de los usuarios. Se apoya en las tablas `roles` y `user_roles` para la gestión de permisos, mientras que `revoked_tokens` maneja la invalidación de sesiones por seguridad.

#figure(image("../../assets/images/Chapter-4/db1.png", alt: "Database diagram identity"),
  caption: [
    Database diagram identity
  ]
)

#strong[Bounded Context: Profile]

Este esquema representa el contexto de gestión de clientes. La tabla `profiles` concentra toda la información personal, financiera (ingresos mensuales) y laboral del usuario, la cual es indispensable para perfilar al cliente antes de una evaluación crediticia.

#figure(image("../../assets/images/Chapter-4/db2.png", alt: "Database diagram profile"),
  caption: [
    Database diagram profile
  ]
)

#strong[Bounded Context: Subscriptions & Billing]

Este esquema controla el modelo de negocio SaaS de la plataforma. La tabla `plans` define los límites de simulaciones y vehículos por paquete. La tabla `subscriptions` vincula al usuario con un plan activo usando los identificadores de Stripe, y la tabla `invoices` registra el historial de facturación y cobros.

#figure(image("../../assets/images/Chapter-4/db3.png", alt: "Database diagram subscriptions"),
  caption: [
    Database diagram subscriptions
  ]
)

#strong[Bounded Context: Vehicle Catalog]

Este esquema aísla la gestión del inventario automotriz. La tabla `vehicles` centraliza los datos técnicos, año de fabricación, marca, condición y precio del vehículo a financiar, estableciendo además su vínculo con una entidad financiera.

#figure(image("../../assets/images/Chapter-4/db4.png", alt: "Database diagram vehicle catalog"),
  caption: [
    Database diagram vehicle catalog
  ]
)

#strong[Bounded Context: Financial Configuration]

Este esquema administra los parámetros macroeconómicos del sistema. La tabla `financial_entities` registra los bancos o financieras disponibles, mientras que `financial_entity_rate_benchmarks` almacena el historial de tasas referenciales aplicables a los créditos.

#figure(image("../../assets/images/Chapter-4/db5.png", alt: "Database diagram financial config"),
  caption: [
    Database diagram financial config
  ]
)

#strong[Bounded Context: Simulation]

Este esquema define el núcleo de cálculo del sistema. La tabla `simulations` concentra todas las variables del crédito (TEA, TCEA, cuota inicial, seguros y montos a financiar). La tabla `simulation_payment_periods` desglosa el cronograma mes a mes, separando el capital, interés y los seguros aplicados en cada cuota.

#figure(image("../../assets/images/Chapter-4/db6.png", alt: "Database diagram simulation"),
  caption: [
    Database diagram simulation
  ]
)

#strong[Bounded Context: Planning]

Este esquema se enfoca en el análisis predictivo y la viabilidad del crédito. La tabla `credit_scores` evalúa el riesgo financiero del perfil asociado a una simulación particular, determinando ratios de deuda e ingresos. La tabla `depreciation_projections` planifica el valor futuro del vehículo, calculando la depreciación anual para ofrecer acciones recomendadas al cliente.

#figure(image("../../assets/images/Chapter-4/db7.png", alt: "Database diagram planning"),
  caption: [
    Database diagram planning
  ]
)
