#import "../templates/style.typ": part-header

#part-header("Part I: As-Is Software Project")
= Capítulo I: Introducción
<capítulo-i-introducción>
== 1.1. Startup Profile
<startup-profile>
=== 1.1.1. Descripción de la Startup
<descripción-de-la-startup>
#strong[Nombre de la Startup:] tux-squad

#strong[Descripción]

tux-squad es una startup enfocada en el desarrollo de soluciones digitales avanzadas e innovadoras para la gestión financiera, comercial y análisis de datos en el sector automotriz y de movilidad urbana. Nuestra propuesta busca aprovechar la tecnología para transformar procesos relacionados con la adquisición y comercialización de vehículos, conectando las necesidades de los compradores con la oferta disponible de las concesionarias.

Como parte de esta propuesta, desarrollamos SmartFinance Drive, una plataforma digital que funciona como un marketplace de vehículos nuevos y usados. La solución permite a los compradores encontrar alternativas de acuerdo con sus necesidades, estilo de vida y presupuesto, mientras que las concesionarias cuentan con un canal digital para promocionar y gestionar su inventario.

#strong[Visión]

Ser la empresa de software referente en el desarrollo de soluciones tecnológicas para el sector automotriz y de movilidad urbana, impulsando la transformación digital mediante herramientas innovadoras que faciliten la toma de decisiones financieras y comerciales y mejoren la conexión entre empresas y consumidores.

#strong[Misión]

Desarrollar soluciones digitales inteligentes que simplifiquen la gestión financiera y comercial del sector automotriz, utilizando tecnología y análisis de datos para facilitar la toma de decisiones, mejorar la experiencia de los compradores y generar nuevas oportunidades para las concesionarias.

#strong[Propuesta de valor]

Ofrecemos soluciones digitales orientadas a reducir la complejidad del proceso de adquisición y comercialización de vehículos. A través de SmartFinance Drive, conectamos compradores y concesionarias mediante un marketplace que incorpora recomendaciones personalizadas, búsqueda de vehículos y alternativas de financiamiento mediante entidades financieras externas.

La plataforma adapta la experiencia de acuerdo con el nivel de decisión del comprador: ofrece orientación a quienes aún no han definido qué vehículo necesitan y un canal virtual directo para quienes ya tienen definido el vehículo que desean adquirir.

#strong[Características principales]

- #strong[Marketplace automotriz:] Conecta compradores con vehículos nuevos y usados disponibles en diferentes concesionarias.
- #strong[Recomendaciones guiadas por presupuesto:] Analiza las necesidades, estilo de vida y presupuesto del usuario para sugerir alternativas vehiculares relevantes.
- #strong[Experiencia personalizada:] Diferencia el proceso de compra entre usuarios que necesitan orientación y aquellos que ya tienen definida su decisión.
- #strong[Canal retail guiado:] Acompaña a los compradores que necesitan ayuda para identificar qué vehículo se adapta mejor a sus necesidades.
- #strong[Canal virtual directo:] Permite a compradores con una decisión definida encontrar rápidamente vehículos disponibles y avanzar hacia el proceso de adquisición.
- #strong[Acceso a financiamiento:] Facilita el acceso a procesos de evaluación crediticia mediante entidades financieras externas, sin que SmartFinance Drive realice directamente la aprobación de créditos.
- #strong[Gestión de inventario:] Proporciona a las concesionarias un canal digital para publicar y promocionar sus vehículos disponibles.
- #strong[Modelo de negocio escalable:] Genera ingresos mediante membresías dirigidas a las concesionarias que desean formar parte del marketplace.
- #strong[Análisis de información:] Utiliza los datos proporcionados por los usuarios y la información de los vehículos para facilitar la búsqueda y apoyar la toma de decisiones.

=== 1.1.2. Perfiles de integrantes del equipo
<perfiles-de-integrantes-del-equipo>
#v(0.5em)
#grid(
  columns: (1fr),
  gutter: 1.2em,

  rect(
    width: 100%,
    fill: rgb("#f8fafc"),
    stroke: 0.6pt + rgb("#cbd5e1"),
    radius: 6pt,
    inset: 12pt,
    [
      #text(size: 12pt, weight: "bold", fill: rgb("#1e3a8a"))[Acosta Elera, Abraam Bernabe]
      #h(1fr)
      #text(size: 9.5pt, fill: rgb("#b91c1c"), weight: "bold")[U202219199 (\@AbraamAcostae)] \
      #text(size: 9pt, style: "italic", fill: rgb("#64748b"))[Full Stack Developer / Solutions Architect] \
      #v(4pt)
      #text(size: 9pt)[Estudiante de Ingeniería de Software con experiencia en desarrollo Full Stack, integración de servicios REST y soporte en la arquitectura modular de la plataforma.]
    ]
  ),

  rect(
    width: 100%,
    fill: rgb("#f8fafc"),
    stroke: 0.6pt + rgb("#cbd5e1"),
    radius: 6pt,
    inset: 12pt,
    [
      #text(size: 12pt, weight: "bold", fill: rgb("#1e3a8a"))[Castillo Yataco, Mauricio Sebastian]
      #h(1fr)
      #text(size: 9.5pt, fill: rgb("#b91c1c"), weight: "bold")[U202113229 (\@M4uricioCastillo)] \
      #text(size: 9pt, style: "italic", fill: rgb("#64748b"))[Software Engineer / Backend Developer] \
      #v(4pt)
      #text(size: 9pt)[Estudiante de Ingeniería de Software enfocado en desarrollo Backend y lógica de negocios. Responsable del diseño de servicios RESTful y arquitectura de la plataforma.]
    ]
  ),

  rect(
    width: 100%,
    fill: rgb("#f8fafc"),
    stroke: 0.6pt + rgb("#cbd5e1"),
    radius: 6pt,
    inset: 12pt,
    [
      #text(size: 12pt, weight: "bold", fill: rgb("#1e3a8a"))[Cotrina Siclla, Sofia Alessandra]
      #h(1fr)
      #text(size: 9.5pt, fill: rgb("#b91c1c"), weight: "bold")[U20231B120 (\@IamAndreek)] \
      #text(size: 9pt, style: "italic", fill: rgb("#64748b"))[UX/UI Designer / Frontend Specialist] \
      #v(4pt)
      #text(size: 9pt)[Estudiante de Ingeniería de Software con conocimientos en C++, C\#, Python y Java, con un enfoque principal orientado al desarrollo Frontend y diseño en Figma. Me considero una persona creativa, colaborativa y comprometida con el trabajo en equipo, dispuesta a aportar soluciones visuales e interfaces atractivas para los proyectos.]
    ]
  ),

  rect(
    width: 100%,
    fill: rgb("#f8fafc"),
    stroke: 0.6pt + rgb("#cbd5e1"),
    radius: 6pt,
    inset: 12pt,
    [
      #text(size: 12pt, weight: "bold", fill: rgb("#1e3a8a"))[Jonseck Choque, Oliver]
      #h(1fr)
      #text(size: 9.5pt, fill: rgb("#b91c1c"), weight: "bold")[U202312912 (\@Olizzy-upc)] \
      #text(size: 9pt, style: "italic", fill: rgb("#64748b"))[DevOps Engineer / QA Analyst] \
      #v(4pt)
      #text(size: 9pt)[Estudiante de Ingeniería de Software con interés en DevOps y Aseguramiento de Calidad (QA). Encargado de la automatización de pipelines y pruebas de software.]
    ]
  ),

  rect(
    width: 100%,
    fill: rgb("#f8fafc"),
    stroke: 0.6pt + rgb("#cbd5e1"),
    radius: 6pt,
    inset: 12pt,
    [
      #text(size: 12pt, weight: "bold", fill: rgb("#1e3a8a"))[Machacca Soto, Aldo Jeanfranco]
      #h(1fr)
      #text(size: 9.5pt, fill: rgb("#b91c1c"), weight: "bold")[U202419485 (\@MarkOne-dev)] \
      #text(size: 9pt, style: "italic", fill: rgb("#64748b"))[Full Stack Developer / Software Architect] \
      #v(4pt)
      #text(size: 9pt)[Estudiante de Ingeniería de Software enfocado en desarrollo Full Stack y arquitectura de software. Responsable de la integración entre componentes web y móviles.]
    ]
  )
)

#pagebreak()
