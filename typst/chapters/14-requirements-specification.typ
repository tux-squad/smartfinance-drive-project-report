= Capítulo III: Requirements Specification
<capítulo-iii-requirements-specification>
== 3.1. To-Be Scenario Mapping
<to-be-scenario-mapping>
#strong[Segmento 1: Compradores interesados]

#figure(image("../../assets/images/Chapter-3/to-be-scenario-mapping-segmento-1.png", alt: "to-be-scenario-mapping-segmento-1"),
  caption: [
    to-be-scenario-mapping-segmento-1
  ]
)

#strong[Segmento 2: Concesionarias de vehículos nuevos]

#figure(image("../../assets/images/Chapter-3/to-be-scenario-mapping-segmento-2.png", alt: "to-be-scenario-mapping-segmento-2"),
  caption: [
    to-be-scenario-mapping-segmento-2
  ]
)

#strong[Segmento 3: Concesionarias de vehículos usados]

#figure(image("../../assets/images/Chapter-3/to-be-scenario-mapping-segmento-3.png", alt: "to-be-scenario-mapping-segmento-3"),
  caption: [
    to-be-scenario-mapping-segmento-3
  ]
)

- #strong[Enlace interactivo del tablero en Miro:] #link("https://miro.com/app/board/uXjVHpkhWe4=/?share_link_id=221895309503")

== 3.2. User Stories
<user-stories>
En esta sección se definen los requisitos funcionales, no funcionales y técnicos de SmartFinance Drive mediante un conjunto estructurado de Epics y User Stories. La redacción contempla los tres segmentos objetivo (Compradores, Concesionarias de nuevos y Concesionarias de usados), así como las historias técnicas necesarias para la viabilidad de la plataforma. #strong[Cabe precisar y enfatizar que la totalidad de las 22 User Stories (US-01 a US-22) están dirigidas y desarrolladas para la versión Web de la solución (Landing Page promocional y Aplicación Web responsiva desarrollada en Vue.js, soportadas por la API RESTful de backend en Spring Boot)], centralizando en este entorno todas las operaciones de los diferentes roles. Asimismo, las historias orientadas al usuario Comprador (US-16 a US-21) #strong[también pueden ser utilizadas en entorno móvil] (mediante vista web móvil responsiva o cliente móvil), precisando que el alcance de la aplicación móvil se restringe exclusivamente al consumidor interesado en adquirir un vehículo, mientras que las operaciones de concesionarias (US-11 a US-15) y de entidades financieras (US-22) se atienden únicamente en la aplicación web.

#strong[US-01 --- Visualizar información de la plataforma]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Visitante],
    [#strong[Priority]], [Alta],
    [#strong[Epic]], [Landing Page y captación],
    [#strong[Description]], [Como Visitante, quiero visualizar información general de la plataforma en la Landing Page web, para conocer su propósito, funcionamiento y propuesta de valor antes de registrarme.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Visualización de información] \ #strong[Dado] que el visitante accede a la Landing Page web, \ #strong[Cuando] consulta la información general del servicio, \ #strong[Entonces] puede visualizar información general sobre la plataforma y sus principales funcionalidades. \ \ #strong[Escenario 2 --- Navegación de información] \ #strong[Dado] que el visitante consulta la información de la plataforma en la Landing Page web, \ #strong[Cuando] explora sus diferentes contenidos y servicios, \ #strong[Entonces] puede acceder a la información presentada de manera clara y organizada.],
  )]
  , kind: table
  )

#strong[US-02 --- Conocer beneficios de la plataforma]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Visitante],
    [#strong[Priority]], [Alta],
    [#strong[Epic]], [Landing Page y captación],
    [#strong[Description]], [Como Visitante, quiero conocer los beneficios de utilizar la plataforma en la Landing Page web, para comprender cómo puede facilitar la búsqueda y gestión de opciones de financiamiento vehicular.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Visualización de beneficios] \ #strong[Dado] que el visitante accede a la Landing Page web, \ #strong[Cuando] consulta los beneficios de la solución, \ #strong[Entonces] puede visualizar los principales beneficios ofrecidos por la plataforma. \ \ #strong[Escenario 2 --- Información comprensible] \ #strong[Dado] que el visitante revisa los beneficios en la Landing Page web, \ #strong[Cuando] analiza cada propuesta de valor, \ #strong[Entonces] la información se presenta de forma clara y comprensible.],
  )]
  , kind: table
  )

#strong[US-03 --- Conocer beneficios de los planes para concesionarias]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Visitante],
    [#strong[Priority]], [Alta],
    [#strong[Epic]], [Landing Page y captación],
    [#strong[Description]], [Como Visitante, quiero conocer los beneficios de los planes disponibles en la Landing Page web, para identificar qué opción se adapta a las necesidades de una concesionaria.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Visualización de planes] \ #strong[Dado] que el visitante accede a la Landing Page web para evaluar las opciones de suscripción, \ #strong[Cuando] consulta los planes comerciales disponibles, \ #strong[Entonces] puede visualizar los planes ofrecidos y sus principales características. \ \ #strong[Escenario 2 --- Comparación de beneficios] \ #strong[Dado] que existen diferentes planes de membresía publicados en la Landing Page web, \ #strong[Cuando] el visitante compara sus características y coberturas, \ #strong[Entonces] puede identificar las diferencias entre sus beneficios.],
  )]
  , kind: table
  )

#strong[US-04 --- Acceder al registro]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Visitante],
    [#strong[Priority]], [Alta],
    [#strong[Epic]], [Landing Page y captación],
    [#strong[Description]], [Como Visitante, quiero acceder al registro de la aplicación web desde la Landing Page web, para crear una cuenta y utilizar sus funcionalidades.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Acceso al registro] \ #strong[Dado] que el visitante no cuenta con una cuenta registrada, \ #strong[Cuando] solicita registrarse desde la Landing Page web, \ #strong[Entonces] la aplicación web inicia el proceso de registro de cuenta. \ \ #strong[Escenario 2 --- Inicio del registro] \ #strong[Dado] que el visitante inicia el proceso de registro en la aplicación web, \ #strong[Cuando] proporciona los datos requeridos para la creación de cuenta, \ #strong[Entonces] puede ingresar la información necesaria para registrarse.],
  )]
  , kind: table
  )

#strong[US-05 --- Registrar cuenta y perfil personal]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Visitante],
    [#strong[Priority]], [Alta],
    [#strong[Epic]], [Gestión de acceso y cuenta],
    [#strong[Description]], [Como Visitante, quiero registrar una cuenta y completar mi perfil personal en la aplicación web, para acceder a las funcionalidades disponibles para usuarios registrados.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Registro exitoso] \ #strong[Dado] que el visitante inicia su registro en la aplicación web, \ #strong[Cuando] completa correctamente los campos obligatorios y confirma su solicitud, \ #strong[Entonces] la aplicación web crea su cuenta y solicita la verificación del correo electrónico. \ \ #strong[Escenario 2 --- Datos incompletos] \ #strong[Dado] que el visitante intenta registrarse en la aplicación web, \ #strong[Cuando] omite información obligatoria o proporciona datos inválidos, \ #strong[Entonces] la aplicación web informa los campos que deben corregirse y no procesa el registro.],
  )]
  , kind: table
  )

#strong[US-06 --- Verificar correo electrónico]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Usuario Registrado],
    [#strong[Priority]], [Alta],
    [#strong[Epic]], [Gestión de acceso y cuenta],
    [#strong[Description]], [Como Usuario Registrado, quiero verificar mi correo electrónico en la aplicación web, para confirmar la propiedad de mi cuenta y habilitar su uso.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Verificación exitosa] \ #strong[Dado] que el usuario se registró en la aplicación web y recibió un código o enlace de verificación, \ #strong[Cuando] utiliza un mecanismo de verificación válido, \ #strong[Entonces] la aplicación web verifica su correo electrónico y actualiza el estado de la cuenta a activa. \ \ #strong[Escenario 2 --- Enlace inválido o vencido] \ #strong[Dado] que el usuario intenta verificar su correo en la aplicación web, \ #strong[Cuando] utiliza un código o enlace inválido o vencido, \ #strong[Entonces] la aplicación web informa que debe solicitar una nueva verificación.],
  )]
  , kind: table
  )

#strong[US-07 --- Iniciar sesión]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Usuario Registrado],
    [#strong[Priority]], [Alta],
    [#strong[Epic]], [Gestión de acceso y cuenta],
    [#strong[Description]], [Como Usuario Registrado, quiero iniciar sesión en la aplicación web, para acceder de forma segura a las funcionalidades correspondientes a mi cuenta.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Inicio de sesión exitoso] \ #strong[Dado] que el usuario posee una cuenta activa y verificada, \ #strong[Cuando] proporciona credenciales válidas para autenticarse en la aplicación web, \ #strong[Entonces] la aplicación web inicia su sesión y habilita los permisos correspondientes a su rol. \ \ #strong[Escenario 2 --- Credenciales incorrectas] \ #strong[Dado] que el usuario intenta autenticarse en la aplicación web, \ #strong[Cuando] proporciona credenciales incorrectas, \ #strong[Entonces] la aplicación web rechaza el acceso e informa que las credenciales no son válidas.],
  )]
  , kind: table
  )

#strong[US-08 --- Cerrar sesión]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Usuario Autenticado],
    [#strong[Priority]], [Alta],
    [#strong[Epic]], [Gestión de acceso y cuenta],
    [#strong[Description]], [Como Usuario Autenticado, quiero cerrar mi sesión en la aplicación web, para finalizar de forma segura mi acceso a la plataforma.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Cierre exitoso] \ #strong[Dado] que el usuario tiene una sesión activa en la aplicación web, \ #strong[Cuando] solicita cerrar su sesión activa, \ #strong[Entonces] la aplicación web finaliza la sesión activa y revoca el acceso a recursos protegidos. \ \ #strong[Escenario 2 --- Acceso posterior] \ #strong[Dado] que el usuario cerró su sesión activa en la aplicación web, \ #strong[Cuando] intenta acceder a una funcionalidad protegida, \ #strong[Entonces] la aplicación web solicita autenticarse nuevamente.],
  )]
  , kind: table
  )

#strong[US-09 --- Visualizar perfil]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Usuario Autenticado],
    [#strong[Priority]], [Media],
    [#strong[Epic]], [Gestión de perfil y roles],
    [#strong[Description]], [Como Usuario Autenticado, quiero visualizar mi perfil en la aplicación web, para consultar la información asociada a mi cuenta.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Visualización del perfil] \ #strong[Dado] que el usuario está autenticado en la aplicación web, \ #strong[Cuando] consulta la información de su perfil, \ #strong[Entonces] la aplicación web presenta sus datos registrados y roles asociados. \ \ #strong[Escenario 2 --- Información actualizada] \ #strong[Dado] que el usuario posee información personal registrada en la aplicación web, \ #strong[Cuando] consulta los datos de su perfil, \ #strong[Entonces] visualiza la información almacenada actualmente.],
  )]
  , kind: table
  )

#strong[US-10 --- Editar perfil]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Usuario Autenticado],
    [#strong[Priority]], [Media],
    [#strong[Epic]], [Gestión de perfil y roles],
    [#strong[Description]], [Como Usuario Autenticado, quiero editar mis datos personales en la aplicación web, para mantener mi perfil actualizado.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Edición exitosa] \ #strong[Dado] que el usuario tiene una sesión activa en la aplicación web y puede modificar sus datos personales, \ #strong[Cuando] modifica datos permitidos y confirma los cambios, \ #strong[Entonces] la aplicación web actualiza la información de su perfil. \ \ #strong[Escenario 2 --- Información inválida] \ #strong[Dado] que el usuario modifica su información personal en la aplicación web, \ #strong[Cuando] proporciona datos que no cumplen las validaciones requeridas, \ #strong[Entonces] la aplicación web informa los errores y no guarda los datos inválidos.],
  )]
  , kind: table
  )

#strong[US-11 --- Listar inventario de vehículos]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Concesionaria],
    [#strong[Priority]], [Alta],
    [#strong[Epic]], [Gestión de inventario de vehículos],
    [#strong[Description]], [Como Concesionaria, quiero visualizar mi inventario de vehículos en la aplicación web, para administrar las unidades disponibles en la plataforma.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Inventario disponible] \ #strong[Dado] que la concesionaria posee vehículos registrados, \ #strong[Cuando] consulta su inventario de unidades en la aplicación web, \ #strong[Entonces] la aplicación web presenta la relación de vehículos asociados a su cuenta. \ \ #strong[Escenario 2 --- Inventario vacío] \ #strong[Dado] que la concesionaria no tiene vehículos registrados en su inventario, \ #strong[Cuando] realiza la consulta en la aplicación web, \ #strong[Entonces] la aplicación web informa que no cuenta con vehículos en inventario.],
  )]
  , kind: table
  )

#strong[US-12 --- Registrar vehículo]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Concesionaria],
    [#strong[Priority]], [Alta],
    [#strong[Epic]], [Gestión de inventario de vehículos],
    [#strong[Description]], [Como Concesionaria, quiero registrar un vehículo en la aplicación web, para incorporarlo a mi inventario y posteriormente publicarlo en la plataforma.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Registro exitoso] \ #strong[Dado] que la concesionaria cuenta con la información técnica y comercial de un vehículo, \ #strong[Cuando] ingresa todos los datos obligatorios válidos en la aplicación web y confirma el registro, \ #strong[Entonces] la aplicación web almacena el vehículo en su inventario. \ \ #strong[Escenario 2 --- Datos incompletos] \ #strong[Dado] que la concesionaria intenta registrar un vehículo en la aplicación web, \ #strong[Cuando] omite datos obligatorios o proporciona información inválida, \ #strong[Entonces] la aplicación web impide el registro e indica la información faltante.],
  )]
  , kind: table
  )

#strong[US-13 --- Publicar vehículo]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Concesionaria],
    [#strong[Priority]], [Alta],
    [#strong[Epic]], [Gestión de inventario de vehículos],
    [#strong[Description]], [Como Concesionaria, quiero publicar un vehículo registrado en la aplicación web, para permitir que los compradores puedan visualizarlo y considerarlo para una compra.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Publicación exitosa] \ #strong[Dado] que la concesionaria tiene un vehículo en inventario con información completa en la aplicación web, \ #strong[Cuando] solicita publicar el vehículo, \ #strong[Entonces] el vehículo cambia a estado publicado y queda disponible para los compradores en el catálogo web. \ \ #strong[Escenario 2 --- Información incompleta] \ #strong[Dado] que un vehículo no cumple con los requisitos mínimos de publicación, \ #strong[Cuando] la concesionaria intenta publicarlo en la aplicación web, \ #strong[Entonces] la aplicación web impide la publicación e indica los requisitos pendientes.],
  )]
  , kind: table
  )

#strong[US-14 --- Editar vehículo publicado]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Concesionaria],
    [#strong[Priority]], [Media],
    [#strong[Epic]], [Gestión de inventario de vehículos],
    [#strong[Description]], [Como Concesionaria, quiero editar la información de un vehículo publicado en la aplicación web, para mantener actualizados sus datos.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Edición exitosa] \ #strong[Dado] que existe un vehículo publicado perteneciente a la concesionaria en la aplicación web, \ #strong[Cuando] modifica campos permitidos con información válida y guarda los cambios, \ #strong[Entonces] la aplicación web actualiza los datos del vehículo. \ \ #strong[Escenario 2 --- Datos inválidos] \ #strong[Dado] que la concesionaria modifica la información de un vehículo en la aplicación web, \ #strong[Cuando] ingresa valores fuera de rango o datos no permitidos, \ #strong[Entonces] la aplicación web rechaza los cambios e informa los errores correspondientes.],
  )]
  , kind: table
  )

#strong[US-15 --- Eliminar vehículo]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Concesionaria],
    [#strong[Priority]], [Media],
    [#strong[Epic]], [Gestión de inventario de vehículos],
    [#strong[Description]], [Como Concesionaria, quiero eliminar un vehículo de mi inventario en la aplicación web, para retirar unidades que ya no debo gestionar.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Eliminación exitosa] \ #strong[Dado] que existe un vehículo en el inventario que no tiene procesos activos, \ #strong[Cuando] la concesionaria confirma su eliminación en la aplicación web, \ #strong[Entonces] la aplicación web retira el vehículo del inventario y confirma la baja. \ \ #strong[Escenario 2 --- Eliminación cancelada] \ #strong[Dado] que la concesionaria inició la eliminación de un vehículo en la aplicación web, \ #strong[Cuando] cancela la operación antes de confirmarla, \ #strong[Entonces] el vehículo permanece en el inventario sin modificaciones.],
  )]
  , kind: table
  )

#strong[US-16 --- Buscar y filtrar vehículos por precio máximo, año de fabricación, condición y marca]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Comprador],
    [#strong[Priority]], [Alta],
    [#strong[Epic]], [Exploración y búsqueda de vehículos],
    [#strong[Description]], [Como Comprador, quiero buscar vehículos en la aplicación web (también utilizable desde dispositivo móvil) y filtrarlos por precio máximo, año de fabricación, condición y marca, para encontrar opciones que se ajusten a mis necesidades y preferencias.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Búsqueda de vehículos] \ #strong[Dado] que existen vehículos publicados en la aplicación web o en el acceso móvil, \ #strong[Cuando] el comprador busca utilizando términos o palabras clave válidas, \ #strong[Entonces] la plataforma presenta los vehículos que coinciden con los criterios de búsqueda. \ \ #strong[Escenario 2 --- Aplicación de filtros por precio máximo, año de fabricación, condición y marca] \ #strong[Dado] que existen vehículos publicados en la aplicación web o en el acceso móvil, \ #strong[Cuando] el comprador aplica uno o más de los filtros disponibles: precio máximo, año de fabricación, condición del vehículo, ya sea nuevo o usado, y marca, \ #strong[Entonces] la plataforma muestra únicamente los vehículos cuyo precio no supera el máximo indicado y cuyo año de fabricación, condición y marca coinciden con los valores seleccionados.],
  )]
  , kind: table
  )

#strong[US-17 --- Ordenar resultados de búsqueda]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Comprador],
    [#strong[Priority]], [Baja],
    [#strong[Epic]], [Exploración y búsqueda de vehículos],
    [#strong[Description]], [Como Comprador, quiero ordenar los resultados de búsqueda en la aplicación web (también utilizable desde dispositivo móvil), para visualizar primero los vehículos según el criterio que me resulte más conveniente.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Ordenamiento exitoso] \ #strong[Dado] que existen resultados de vehículos para una consulta en la aplicación web o en el acceso móvil, \ #strong[Cuando] el comprador define un criterio de ordenamiento, \ #strong[Entonces] la plataforma reorganiza los vehículos según el criterio solicitado. \ \ #strong[Escenario 2 --- Cambio de orden] \ #strong[Dado] que los resultados se encuentran ordenados por un criterio previo en la aplicación web o en el acceso móvil, \ #strong[Cuando] el comprador indica un criterio diferente, \ #strong[Entonces] la plataforma actualiza la secuencia de los resultados conforme a la nueva regla.],
  )]
  , kind: table
  )

#strong[US-18 --- Ver detalle de vehículo]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Comprador],
    [#strong[Priority]], [Alta],
    [#strong[Epic]], [Exploración y búsqueda de vehículos],
    [#strong[Description]], [Como Comprador, quiero visualizar el detalle de un vehículo en la aplicación web (también utilizable desde dispositivo móvil), para conocer sus características antes de decidir si deseo solicitar financiamiento o contactar a la concesionaria.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Visualización del detalle] \ #strong[Dado] que existe un vehículo publicado en la aplicación web o en el acceso móvil, \ #strong[Cuando] el comprador consulta la información detallada de la unidad, \ #strong[Entonces] la plataforma presenta sus especificaciones técnicas, precio, imágenes y condiciones comerciales. \ \ #strong[Escenario 2 --- Vehículo no disponible] \ #strong[Dado] que un vehículo ha dejado de estar publicado o fue dado de baja, \ #strong[Cuando] el comprador intenta consultar su información en la aplicación web o en el acceso móvil, \ #strong[Entonces] la plataforma informa que el vehículo ya no se encuentra disponible.],
  )]
  , kind: table
  )

#strong[US-19 --- Crear simulación de crédito vehicular]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Comprador],
    [#strong[Priority]], [Alta],
    [#strong[Epic]], [Simulación y seguimiento crediticio],
    [#strong[Description]], [Como Comprador, quiero crear una simulación de crédito vehicular en la aplicación web (también utilizable desde dispositivo móvil), para conocer las condiciones aproximadas de financiamiento de un vehículo.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Simulación exitosa] \ #strong[Dado] que el comprador vincula un vehículo y define monto inicial, plazo y tasa de interés en la aplicación web o en el acceso móvil, \ #strong[Cuando] solicita el cálculo de la simulación, \ #strong[Entonces] la plataforma calcula y presenta la cuota estimada, intereses proyectados y costo total del crédito. \ \ #strong[Escenario 2 --- Datos insuficientes] \ #strong[Dado] que el comprador intenta realizar una simulación en la aplicación web o en el acceso móvil, \ #strong[Cuando] omite parámetros financieros obligatorios o introduce valores inconsistentes, \ #strong[Entonces] la plataforma solicita completar y corregir la información antes de procesar el cálculo.],
  )]
  , kind: table
  )

#strong[US-20 --- Consultar simulaciones guardadas]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Comprador],
    [#strong[Priority]], [Media],
    [#strong[Epic]], [Simulación y seguimiento crediticio],
    [#strong[Description]], [Como Comprador, quiero consultar mis simulaciones guardadas en la aplicación web (también utilizable desde dispositivo móvil), para revisar nuevamente las opciones de financiamiento que evalué anteriormente.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Simulaciones disponibles] \ #strong[Dado] que el comprador posee simulaciones previamente almacenadas en su cuenta, \ #strong[Cuando] consulta su registro de simulaciones en la aplicación web o en el acceso móvil, \ #strong[Entonces] la plataforma presenta el listado de simulaciones guardadas con sus condiciones estimadas. \ \ #strong[Escenario 2 --- Sin simulaciones] \ #strong[Dado] que el comprador no cuenta con simulaciones guardadas, \ #strong[Cuando] solicita la consulta de su historial en la aplicación web o en el acceso móvil, \ #strong[Entonces] la plataforma informa que no existen simulaciones registradas.],
  )]
  , kind: table
  )

#strong[US-21 --- Eliminar simulación guardada]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Comprador],
    [#strong[Priority]], [Baja],
    [#strong[Epic]], [Simulación y seguimiento crediticio],
    [#strong[Description]], [Como Comprador, quiero eliminar una simulación guardada en la aplicación web (también utilizable desde dispositivo móvil), para mantener organizada mi lista y retirar simulaciones que ya no necesito consultar.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Eliminación exitosa] \ #strong[Dado] que el comprador tiene una simulación almacenada en su cuenta, \ #strong[Cuando] confirma la eliminación de dicha simulación en la aplicación web o en el acceso móvil, \ #strong[Entonces] la plataforma retira el registro de su cuenta y confirma la operación. \ \ #strong[Escenario 2 --- Eliminación cancelada] \ #strong[Dado] que el comprador inició la eliminación de una simulación guardada en la aplicación web o en el acceso móvil, \ #strong[Cuando] cancela la operación antes de confirmarla, \ #strong[Entonces] la simulación permanece almacenada sin alteraciones.],
  )]
  , kind: table
  )

#strong[US-22 --- Evaluar solicitud de crédito]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Entidad Financiera],
    [#strong[Priority]], [Alta],
    [#strong[Epic]], [Evaluación y gestión de solicitudes de crédito],
    [#strong[Description]], [Como Entidad Financiera, quiero evaluar una solicitud de crédito en la aplicación web, para determinar su resultado de acuerdo con las condiciones y criterios definidos.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Evaluación aprobada] \ #strong[Dado] que la entidad financiera cuenta con un expediente asignado y la documentación conforme en la aplicación web, \ #strong[Cuando] registra el dictamen favorable de la solicitud, \ #strong[Entonces] la aplicación web actualiza el estado del crédito a aprobado y asocia las condiciones acordadas. \ \ #strong[Escenario 2 --- Evaluación rechazada] \ #strong[Dado] que un expediente no cumple con los requisitos crediticios de la entidad, \ #strong[Cuando] se registra el dictamen desfavorable en la aplicación web justificando el motivo, \ #strong[Entonces] la aplicación web actualiza el estado a rechazado y registra las causales correspondientes.],
  )]
  , kind: table
  )

#strong[SP-01 --- Investigar el cálculo de simulaciones de crédito vehicular]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Developer],
    [#strong[Priority]], [Alta],
    [#strong[Epic]], [Simulación y seguimiento crediticio],
    [#strong[Description]], [Como Developer, quiero investigar las variables y fórmulas financieras para el cálculo de cuotas de crédito vehicular en la aplicación web, con el objetivo de determinar la viabilidad técnica y definir el algoritmo que produzca resultados exactos según las tasas del mercado.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Análisis y documentación de reglas de cálculo] \ #strong[Dado] que se requiere exactitud financiera en la simulación de créditos vehiculares, \ #strong[Cuando] se investigan y validan las variables, fórmulas y tasas de interés aplicables, \ #strong[Entonces] se presenta un documento técnico que detalla el algoritmo de cálculo, los datos de entrada requeridos y los casos de uso esperados. \ \ #strong[Escenario 2 --- Prototipo funcional de prueba] \ #strong[Dado] que se cuenta con el algoritmo de cálculo documentado, \ #strong[Cuando] se ejecuta una prueba de concepto aislada con datos reales de simulación, \ #strong[Entonces] se entrega un prototipo funcional mínimo que valide los resultados obtenidos frente a los valores esperados, adjuntando las conclusiones técnicas.],
  )]
  , kind: table
  )

#strong[SP-02 --- Investigar servicios de notificaciones por correo y notificaciones web]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Developer],
    [#strong[Priority]], [Media],
    [#strong[Epic]], [Simulación y seguimiento crediticio],
    [#strong[Description]], [Como Developer, quiero investigar pasarelas y servicios de notificaciones web y correo electrónico para la aplicación web, con el objetivo de seleccionar la herramienta más eficiente y compatible con nuestro backend para automatizar las notificaciones de cambio de estado en los créditos.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Matriz comparativa de servicios de notificación] \ #strong[Dado] que la aplicación web necesita comunicar eventos en tiempo real a los compradores, \ #strong[Cuando] se investigan proveedores de notificaciones, \ #strong[Entonces] se documenta una matriz de evaluación que incluya compatibilidad, cuotas gratuitas, latencia y facilidad de integración con Spring Boot. \ \ #strong[Escenario 2 --- Prueba funcional de envío] \ #strong[Dado] que se ha elegido un proveedor de notificaciones, \ #strong[Cuando] se configura la credencial de prueba y se simula un evento de solicitud aprobada, \ #strong[Entonces] se entrega un prototipo funcional mínimo que envía exitosamente un correo o notificación web de prueba, registrando las conclusiones técnicas.],
  )]
  , kind: table
  )

#strong[TS-01 --- Integrar API de Factiliza para verificar DNI]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Developer],
    [#strong[Priority]], [Alta],
    [#strong[Epic]], [Gestión de acceso y cuenta],
    [#strong[Description]], [Como Developer, quiero integrar la API de Factiliza en el backend de la aplicación web para verificar números de DNI peruanos, para que el sistema pueda obtener información de identidad y validar los datos proporcionados por el usuario.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Verificación de DNI exitosa] \ #strong[Dado] que se cuenta con un número de DNI válido y con la clave de API de Factiliza configurada, \ #strong[Cuando] el backend envía la solicitud de verificación a la API de Factiliza, \ #strong[Entonces] el sistema recibe una respuesta exitosa y procesa la información de identidad devuelta. \ \ #strong[Escenario 2 --- Fallo en la verificación] \ #strong[Dado] que el DNI es inválido o inexistente, las credenciales de Factiliza faltan o son incorrectas, o la API externa no está disponible o excede el tiempo de espera, \ #strong[Cuando] el backend intenta verificar el DNI, \ #strong[Entonces] el sistema maneja el error de forma controlada, no expone las credenciales, no registra información de identidad sin verificar y devuelve una respuesta de error apropiada.],
  )]
  , kind: table
  )

#strong[TS-02 --- Integrar API de Chequea.pe para verificar RUC]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Developer],
    [#strong[Priority]], [Alta],
    [#strong[Epic]], [Gestión de perfil y roles],
    [#strong[Description]], [Como Developer, quiero integrar la API de Chequea.pe en el backend de la aplicación web para verificar números de RUC peruanos, para que el sistema pueda obtener y validar la información tributaria de las empresas.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Verificación de RUC exitosa] \ #strong[Dado] que se cuenta con un número de RUC válido y con la clave de API de Chequea.pe configurada, \ #strong[Cuando] el backend envía la solicitud de verificación a la API de Chequea.pe, \ #strong[Entonces] el sistema recibe una respuesta exitosa y procesa la información empresarial devuelta. \ \ #strong[Escenario 2 --- Fallo en la verificación] \ #strong[Dado] que el RUC es inválido o inexistente, las credenciales de Chequea.pe faltan o son incorrectas, o la API externa no está disponible o excede el tiempo de espera, \ #strong[Cuando] el backend intenta verificar el RUC, \ #strong[Entonces] el sistema maneja el error de forma controlada, no expone las credenciales, no registra información empresarial sin verificar y devuelve una respuesta de error apropiada.],
  )]
  , kind: table
  )

#strong[TS-03 --- Integrar API de Brevo para correos transaccionales y verificación de correo]

#figure(
  align(center)[#table(
    columns: (24.35%, 75.65%),
    align: (auto,auto,),
    table.header([Campo], [Detalle],),
    table.hline(),
    [#strong[User]], [Developer],
    [#strong[Priority]], [Alta],
    [#strong[Epic]], [Gestión de acceso y cuenta],
    [#strong[Description]], [Como Developer, quiero integrar la API de Brevo en el backend de la aplicación web para enviar correos transaccionales y comunicar los resultados del envío, para que el sistema pueda entregar notificaciones y mensajes de verificación a los usuarios.],
    [#strong[Acceptance Criteria]], [#strong[Escenario 1 --- Envío de correo exitoso] \ #strong[Dado] que se cuenta con un correo de destinatario con formato válido y con las credenciales de Brevo configuradas, y un usuario solicita su mensaje de verificación de correo, \ #strong[Cuando] el backend envía la solicitud de correo transaccional a Brevo, \ #strong[Entonces] el sistema recibe la respuesta exitosa del proveedor, procesa el identificador o estado del mensaje y envía el mensaje de verificación al usuario. \ \ #strong[Escenario 2 --- Fallo en el envío] \ #strong[Dado] que el correo del destinatario tiene un formato inválido, las credenciales de Brevo faltan o son incorrectas, o la API de Brevo no está disponible o excede el tiempo de espera, \ #strong[Cuando] el backend intenta enviar el correo, \ #strong[Entonces] el sistema rechaza las direcciones inválidas sin enviar la solicitud, maneja los demás errores de forma controlada sin exponer las credenciales y devuelve una respuesta de error apropiada.],
  )]
  , kind: table
  )

== 3.3. Product Backlog
<product-backlog>
En esta sección se presenta el Product Backlog priorizado del proyecto. Siguiendo las directrices del curso, el orden de los elementos se ha determinado por el valor que aportan al negocio, colocando en las primeras posiciones las historias relacionadas con el sitio web estático (Landing Page) para asegurar su inclusión desde el primer sprint. Asimismo, se prioriza la visualización del catálogo y la propuesta de valor antes de las historias de autenticación. #strong[Se recalca que la totalidad de las historias de usuario de este backlog van dirigidas y corresponden a la versión Web de la plataforma, pudiendo las historias orientadas al Comprador (US-16 a US-21) utilizarse también desde dispositivo móvil.]

La estimación utiliza la escala de Story Points (1, 2, 3, 5, 8).

#figure(
  align(center)[#table(
    columns: (5.92%, 10.65%, 22.49%, 49.11%, 10.06%),
    align: (auto,auto,auto,auto,auto,),
    table.header([\# Orden], [User Story Id], [Título], [Descripción], [Story Points],),
    table.hline(),
    [1], [US-01], [Visualizar información de la plataforma], [Como Visitante, quiero visualizar información general de la plataforma en la Landing Page web, para conocer su propósito, funcionamiento y propuesta de valor antes de registrarme.], [2],
    [2], [US-02], [Conocer beneficios de la plataforma], [Como Visitante, quiero conocer los beneficios de utilizar la plataforma en la Landing Page web, para comprender cómo puede facilitar la búsqueda y gestión de opciones de financiamiento vehicular.], [2],
    [3], [US-03], [Conocer beneficios de los planes para concesionarias], [Como Visitante, quiero conocer los beneficios de los planes disponibles en la Landing Page web, para identificar qué opción se adapta a las necesidades de una concesionaria.], [2],
    [4], [US-04], [Acceder al registro], [Como Visitante, quiero acceder al registro de la aplicación web desde la Landing Page web, para crear una cuenta y utilizar sus funcionalidades.], [1],
    [5], [US-16], [Buscar y filtrar vehículos por precio máximo, año de fabricación, condición y marca], [Como Comprador, quiero buscar vehículos en la aplicación web (también utilizable desde dispositivo móvil) y filtrarlos por precio máximo, año de fabricación, condición y marca, para encontrar opciones que se ajusten a mis necesidades y preferencias.], [5],
    [6], [US-18], [Ver detalle de vehículo], [Como Comprador, quiero visualizar el detalle de un vehículo en la aplicación web (también utilizable desde dispositivo móvil), para conocer sus características antes de decidir si deseo solicitar financiamiento o contactar a la concesionaria.], [3],
    [7], [SP-01], [Investigar el cálculo de simulaciones de crédito vehicular], [Como Developer, quiero investigar las variables y fórmulas financieras para el cálculo de cuotas de crédito vehicular en la aplicación web, con el objetivo de determinar la viabilidad técnica y definir el algoritmo que produzca resultados exactos según las tasas del mercado.], [3],
    [8], [US-19], [Crear simulación de crédito vehicular], [Como Comprador, quiero crear una simulación de crédito vehicular en la aplicación web (también utilizable desde dispositivo móvil), para conocer las condiciones aproximadas de financiamiento de un vehículo.], [5],
    [9], [TS-01], [Integrar API de Factiliza para verificar DNI], [Como Developer, quiero integrar la API de Factiliza en el backend de la aplicación web para verificar números de DNI peruanos, para que el sistema pueda obtener información de identidad y validar los datos proporcionados por el usuario.], [3],
    [10], [TS-03], [Integrar API de Brevo para correos transaccionales y verificación de correo], [Como Developer, quiero integrar la API de Brevo en el backend de la aplicación web para enviar correos transaccionales y comunicar los resultados del envío, para que el sistema pueda entregar notificaciones y mensajes de verificación a los usuarios.], [5],
    [11], [US-05], [Registrar cuenta y perfil personal], [Como Visitante, quiero registrar una cuenta y completar mi perfil personal en la aplicación web, para acceder a las funcionalidades disponibles para usuarios registrados.], [3],
    [12], [US-06], [Verificar correo electrónico], [Como Usuario Registrado, quiero verificar mi correo electrónico en la aplicación web, para confirmar la propiedad de mi cuenta y habilitar su uso.], [2],
    [13], [US-07], [Iniciar sesión], [Como Usuario Registrado, quiero iniciar sesión en la aplicación web, para acceder de forma segura a las funcionalidades correspondientes a mi cuenta.], [2],
    [14], [US-12], [Registrar vehículo], [Como Concesionaria, quiero registrar un vehículo en la aplicación web, para incorporarlo a mi inventario y posteriormente publicarlo en la plataforma.], [5],
    [15], [US-13], [Publicar vehículo], [Como Concesionaria, quiero publicar un vehículo registrado en la aplicación web, para permitir que los compradores puedan visualizarlo y considerarlo para una compra.], [3],
    [16], [US-11], [Listar inventario de vehículos], [Como Concesionaria, quiero visualizar mi inventario de vehículos en la aplicación web, para administrar las unidades disponibles en la plataforma.], [3],
    [17], [US-22], [Evaluar solicitud de crédito], [Como Entidad Financiera, quiero evaluar una solicitud de crédito en la aplicación web, para determinar su resultado de acuerdo con las condiciones y criterios definidos.], [5],
    [18], [US-08], [Cerrar sesión], [Como Usuario Autenticado, quiero cerrar mi sesión en la aplicación web, para finalizar de forma segura mi acceso a la plataforma.], [1],
    [19], [US-14], [Editar vehículo publicado], [Como Concesionaria, quiero editar la información de un vehículo publicado en la aplicación web, para mantener actualizados sus datos.], [2],
    [20], [US-20], [Consultar simulaciones guardadas], [Como Comprador, quiero consultar mis simulaciones guardadas en la aplicación web (también utilizable desde dispositivo móvil), para revisar nuevamente las opciones de financiamiento que evalué anteriormente.], [2],
    [21], [US-09], [Visualizar perfil], [Como Usuario Autenticado, quiero visualizar mi perfil en la aplicación web, para consultar la información asociada a mi cuenta.], [2],
    [22], [US-10], [Editar perfil], [Como Usuario Autenticado, quiero editar mis datos personales en la aplicación web, para mantener mi perfil actualizado.], [2],
    [23], [US-15], [Eliminar vehículo], [Como Concesionaria, quiero eliminar un vehículo de mi inventario en la aplicación web, para retirar unidades que ya no debo gestionar.], [2],
    [24], [US-17], [Ordenar resultados de búsqueda], [Como Comprador, quiero ordenar los resultados de búsqueda en la aplicación web (también utilizable desde dispositivo móvil), para visualizar primero los vehículos según el criterio que me resulte más conveniente.], [1],
    [25], [US-21], [Eliminar simulación guardada], [Como Comprador, quiero eliminar una simulación guardada en la aplicación web (también utilizable desde dispositivo móvil), para mantener organizada mi lista y retirar simulaciones que ya no necesito consultar.], [1],
    [26], [TS-02], [Integrar API de Chequea.pe para verificar RUC], [Como Developer, quiero integrar la API de Chequea.pe en el backend de la aplicación web para verificar números de RUC peruanos, para que el sistema pueda obtener y validar la información tributaria de las empresas.], [3],
    [27], [SP-02], [Investigar servicios de notificaciones por correo y notificaciones web], [Como Developer, quiero investigar pasarelas y servicios de notificaciones web y correo electrónico para la aplicación web, con el objetivo de seleccionar la herramienta más eficiente y compatible con nuestro backend para automatizar las notificaciones de cambio de estado en los créditos.], [2],
  )]
  , kind: table
  )

#strong[Gestión del Product Backlog en Jira]

El Product Backlog del proyecto se gestiona en Jira:

- #strong[Enlace del tablero en Jira:] #link("https://smartdrive-finance.atlassian.net/jira/software/projects/PB/boards/2/backlog")

#strong[Evidencia del Product Backlog en Jira:]

#figure(image("../../assets/images/Chapter-3/ProductBacklog-01.png", alt: "ProductBacklog-01"),
  caption: [
    ProductBacklog-01
  ]
)

#figure(image("../../assets/images/Chapter-3/ProductBacklog-02.png", alt: "ProductBacklog-02"),
  caption: [
    ProductBacklog-02
  ]
)

== 3.4. Impact Mapping
<impact-mapping>
En esta sección el equipo explica y presenta el Impact Mapping para el modelo de negocio digital de SmartFinance Drive, elaborado en la herramienta UXPressia. Para su desarrollo, tomamos como base las fichas de los User Personas elaboradas previamente.

El proceso inició con la definición de un objetivo de negocio principal (Business Goal) estructurado bajo criterios SMART para asegurar su medición. A partir de esta meta general, el mapa se ramifica respondiendo a las siguientes interrogantes estratégicas:

- #strong[Actors/Personas:] ¿Quiénes nos ayudarán a lograr la meta? (Alineados directamente con nuestros tres segmentos objetivo).

- #strong[Impacts:] ¿Qué tendrían que hacer o cómo esperamos que cambien su comportamiento para ayudar a lograr la meta?

- #strong[Deliverables:] ¿Qué podemos hacer o construir como negocio digital para provocar esos impactos?

- #strong[User Stories:] ¿Cuáles son las historias de usuario específicas ("Como… deseo… para…") que permitirán al equipo técnico construir los entregables identificados?

A continuación, se presenta la captura del mapa estructurado con todos sus componentes consolidados.

#figure(image("../../assets/images/Chapter-3/impact-map.png", alt: "Impact-Mapping"),
  caption: [
    Impact-Mapping
  ]
)
