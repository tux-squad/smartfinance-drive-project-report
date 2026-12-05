# Capítulo III: Requirements Specification

## 3.1. To-Be Scenario Mapping

**Segmento 1: Compradores interesados**

![to-be-scenario-mapping-segmento-1](assets/Chapter-3/to-be-scenario-mapping-segmento-1.png)

**Segmento 2: Concesionarias de vehículos nuevos**

![to-be-scenario-mapping-segmento-2](assets/Chapter-3/to-be-scenario-mapping-segmento-2.png)

**Segmento 3: Concesionarias de vehículos usados**

![to-be-scenario-mapping-segmento-3](assets/Chapter-3/to-be-scenario-mapping-segmento-3.png)

* **Enlace interactivo del tablero en Miro:** [https://miro.com/app/board/uXjVHpkhWe4=/?share_link_id=221895309503](https://miro.com/app/board/uXjVHpkhWe4=/?share_link_id=221895309503)

## 3.2. User Stories

En esta sección se definen los requisitos funcionales, no funcionales y técnicos de SmartFinance Drive mediante un conjunto estructurado de Epics y User Stories. La redacción contempla los tres segmentos objetivo (Compradores, Concesionarias de nuevos y Concesionarias de usados), así como las historias técnicas necesarias para la viabilidad de la plataforma. **Cabe precisar y enfatizar que la totalidad de las 22 User Stories (US-01 a US-22) están dirigidas y desarrolladas para la versión Web de la solución (Landing Page promocional y Aplicación Web responsiva desarrollada en Vue.js, soportadas por la API RESTful de backend en Spring Boot)**, centralizando en este entorno todas las operaciones de los diferentes roles. Asimismo, las historias orientadas al usuario Comprador (US-16 a US-21) **también pueden ser utilizadas en entorno móvil** (mediante vista web móvil responsiva o cliente móvil), precisando que el alcance de la aplicación móvil se restringe exclusivamente al consumidor interesado en adquirir un vehículo, mientras que las operaciones de concesionarias (US-11 a US-15) y de entidades financieras (US-22) se atienden únicamente en la aplicación web.

**US-01 — Visualizar información de la plataforma**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Visitante                                                                            |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Alta                                                                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Landing Page y captación                                                             |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Visitante, quiero visualizar información general de la plataforma en la Landing |
|                           | Page web, para conocer su propósito, funcionamiento y propuesta de valor antes de    |
|                           | registrarme.                                                                         |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Visualización de información**\                                      |
|                           | **Dado** que el visitante accede a la Landing Page web,\                             |
|                           | **Cuando** consulta la información general del servicio,\                            |
|                           | **Entonces** puede visualizar información general sobre la plataforma y sus          |
|                           | principales funcionalidades.\                                                        |
|                           | \                                                                                    |
|                           | **Escenario 2 — Navegación de información**\                                         |
|                           | **Dado** que el visitante consulta la información de la plataforma en la Landing     |
|                           | Page web,\                                                                           |
|                           | **Cuando** explora sus diferentes contenidos y servicios,\                           |
|                           | **Entonces** puede acceder a la información presentada de manera clara y organizada. |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**US-02 — Conocer beneficios de la plataforma**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Visitante                                                                            |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Alta                                                                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Landing Page y captación                                                             |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Visitante, quiero conocer los beneficios de utilizar la plataforma en la        |
|                           | Landing Page web, para comprender cómo puede facilitar la búsqueda y gestión de      |
|                           | opciones de financiamiento vehicular.                                                |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Visualización de beneficios**\                                       |
|                           | **Dado** que el visitante accede a la Landing Page web,\                             |
|                           | **Cuando** consulta los beneficios de la solución,\                                  |
|                           | **Entonces** puede visualizar los principales beneficios ofrecidos por la            |
|                           | plataforma.\                                                                         |
|                           | \                                                                                    |
|                           | **Escenario 2 — Información comprensible**\                                          |
|                           | **Dado** que el visitante revisa los beneficios en la Landing Page web,\             |
|                           | **Cuando** analiza cada propuesta de valor,\                                         |
|                           | **Entonces** la información se presenta de forma clara y comprensible.               |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**US-03 — Conocer beneficios de los planes para concesionarias**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Visitante                                                                            |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Alta                                                                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Landing Page y captación                                                             |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Visitante, quiero conocer los beneficios de los planes disponibles en la        |
|                           | Landing Page web, para identificar qué opción se adapta a las necesidades de una     |
|                           | concesionaria.                                                                       |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Visualización de planes**\                                           |
|                           | **Dado** que el visitante accede a la Landing Page web para evaluar las opciones de  |
|                           | suscripción,\                                                                        |
|                           | **Cuando** consulta los planes comerciales disponibles,\                             |
|                           | **Entonces** puede visualizar los planes ofrecidos y sus principales                 |
|                           | características.\                                                                    |
|                           | \                                                                                    |
|                           | **Escenario 2 — Comparación de beneficios**\                                         |
|                           | **Dado** que existen diferentes planes de membresía publicados en la Landing Page    |
|                           | web,\                                                                                |
|                           | **Cuando** el visitante compara sus características y coberturas,\                   |
|                           | **Entonces** puede identificar las diferencias entre sus beneficios.                 |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**US-04 — Acceder al registro**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Visitante                                                                            |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Alta                                                                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Landing Page y captación                                                             |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Visitante, quiero acceder al registro de la aplicación web desde la Landing     |
|                           | Page web, para crear una cuenta y utilizar sus funcionalidades.                      |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Acceso al registro**\                                                |
|                           | **Dado** que el visitante no cuenta con una cuenta registrada,\                      |
|                           | **Cuando** solicita registrarse desde la Landing Page web,\                          |
|                           | **Entonces** la aplicación web inicia el proceso de registro de cuenta.\             |
|                           | \                                                                                    |
|                           | **Escenario 2 — Inicio del registro**\                                               |
|                           | **Dado** que el visitante inicia el proceso de registro en la aplicación web,\       |
|                           | **Cuando** proporciona los datos requeridos para la creación de cuenta,\             |
|                           | **Entonces** puede ingresar la información necesaria para registrarse.               |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**US-05 — Registrar cuenta y perfil personal**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Visitante                                                                            |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Alta                                                                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Gestión de acceso y cuenta                                                           |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Visitante, quiero registrar una cuenta y completar mi perfil personal en la     |
|                           | aplicación web, para acceder a las funcionalidades disponibles para usuarios         |
|                           | registrados.                                                                         |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Registro exitoso**\                                                  |
|                           | **Dado** que el visitante inicia su registro en la aplicación web,\                  |
|                           | **Cuando** completa correctamente los campos obligatorios y confirma su solicitud,\  |
|                           | **Entonces** la aplicación web crea su cuenta y solicita la verificación del correo  |
|                           | electrónico.\                                                                        |
|                           | \                                                                                    |
|                           | **Escenario 2 — Datos incompletos**\                                                 |
|                           | **Dado** que el visitante intenta registrarse en la aplicación web,\                 |
|                           | **Cuando** omite información obligatoria o proporciona datos inválidos,\             |
|                           | **Entonces** la aplicación web informa los campos que deben corregirse y no procesa  |
|                           | el registro.                                                                         |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**US-06 — Verificar correo electrónico**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Usuario Registrado                                                                   |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Alta                                                                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Gestión de acceso y cuenta                                                           |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Usuario Registrado, quiero verificar mi correo electrónico en la aplicación     |
|                           | web, para confirmar la propiedad de mi cuenta y habilitar su uso.                    |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Verificación exitosa**\                                              |
|                           | **Dado** que el usuario se registró en la aplicación web y recibió un código o       |
|                           | enlace de verificación,\                                                             |
|                           | **Cuando** utiliza un mecanismo de verificación válido,\                             |
|                           | **Entonces** la aplicación web verifica su correo electrónico y actualiza el estado  |
|                           | de la cuenta a activa.\                                                              |
|                           | \                                                                                    |
|                           | **Escenario 2 — Enlace inválido o vencido**\                                         |
|                           | **Dado** que el usuario intenta verificar su correo en la aplicación web,\           |
|                           | **Cuando** utiliza un código o enlace inválido o vencido,\                           |
|                           | **Entonces** la aplicación web informa que debe solicitar una nueva verificación.    |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**US-07 — Iniciar sesión**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Usuario Registrado                                                                   |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Alta                                                                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Gestión de acceso y cuenta                                                           |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Usuario Registrado, quiero iniciar sesión en la aplicación web, para acceder de |
|                           | forma segura a las funcionalidades correspondientes a mi cuenta.                     |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Inicio de sesión exitoso**\                                          |
|                           | **Dado** que el usuario posee una cuenta activa y verificada,\                       |
|                           | **Cuando** proporciona credenciales válidas para autenticarse en la aplicación web,\ |
|                           | **Entonces** la aplicación web inicia su sesión y habilita los permisos              |
|                           | correspondientes a su rol.\                                                          |
|                           | \                                                                                    |
|                           | **Escenario 2 — Credenciales incorrectas**\                                          |
|                           | **Dado** que el usuario intenta autenticarse en la aplicación web,\                  |
|                           | **Cuando** proporciona credenciales incorrectas,\                                    |
|                           | **Entonces** la aplicación web rechaza el acceso e informa que las credenciales no   |
|                           | son válidas.                                                                         |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**US-08 — Cerrar sesión**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Usuario Autenticado                                                                  |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Alta                                                                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Gestión de acceso y cuenta                                                           |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Usuario Autenticado, quiero cerrar mi sesión en la aplicación web, para         |
|                           | finalizar de forma segura mi acceso a la plataforma.                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Cierre exitoso**\                                                    |
|                           | **Dado** que el usuario tiene una sesión activa en la aplicación web,\               |
|                           | **Cuando** solicita cerrar su sesión activa,\                                        |
|                           | **Entonces** la aplicación web finaliza la sesión activa y revoca el acceso a        |
|                           | recursos protegidos.\                                                                |
|                           | \                                                                                    |
|                           | **Escenario 2 — Acceso posterior**\                                                  |
|                           | **Dado** que el usuario cerró su sesión activa en la aplicación web,\                |
|                           | **Cuando** intenta acceder a una funcionalidad protegida,\                           |
|                           | **Entonces** la aplicación web solicita autenticarse nuevamente.                     |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**US-09 — Visualizar perfil**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Usuario Autenticado                                                                  |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Media                                                                                |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Gestión de perfil y roles                                                            |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Usuario Autenticado, quiero visualizar mi perfil en la aplicación web, para     |
|                           | consultar la información asociada a mi cuenta.                                       |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Visualización del perfil**\                                          |
|                           | **Dado** que el usuario está autenticado en la aplicación web,\                      |
|                           | **Cuando** consulta la información de su perfil,\                                    |
|                           | **Entonces** la aplicación web presenta sus datos registrados y roles asociados.\    |
|                           | \                                                                                    |
|                           | **Escenario 2 — Información actualizada**\                                           |
|                           | **Dado** que el usuario posee información personal registrada en la aplicación web,\ |
|                           | **Cuando** consulta los datos de su perfil,\                                         |
|                           | **Entonces** visualiza la información almacenada actualmente.                        |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**US-10 — Editar perfil**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Usuario Autenticado                                                                  |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Media                                                                                |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Gestión de perfil y roles                                                            |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Usuario Autenticado, quiero editar mis datos personales en la aplicación web,   |
|                           | para mantener mi perfil actualizado.                                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Edición exitosa**\                                                   |
|                           | **Dado** que el usuario tiene una sesión activa en la aplicación web y puede         |
|                           | modificar sus datos personales,\                                                     |
|                           | **Cuando** modifica datos permitidos y confirma los cambios,\                        |
|                           | **Entonces** la aplicación web actualiza la información de su perfil.\               |
|                           | \                                                                                    |
|                           | **Escenario 2 — Información inválida**\                                              |
|                           | **Dado** que el usuario modifica su información personal en la aplicación web,\      |
|                           | **Cuando** proporciona datos que no cumplen las validaciones requeridas,\            |
|                           | **Entonces** la aplicación web informa los errores y no guarda los datos inválidos.  |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**US-11 — Listar inventario de vehículos**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Concesionaria                                                                        |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Alta                                                                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Gestión de inventario de vehículos                                                   |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Concesionaria, quiero visualizar mi inventario de vehículos en la aplicación    |
|                           | web, para administrar las unidades disponibles en la plataforma.                     |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Inventario disponible**\                                             |
|                           | **Dado** que la concesionaria posee vehículos registrados,\                          |
|                           | **Cuando** consulta su inventario de unidades en la aplicación web,\                 |
|                           | **Entonces** la aplicación web presenta la relación de vehículos asociados a su      |
|                           | cuenta.\                                                                             |
|                           | \                                                                                    |
|                           | **Escenario 2 — Inventario vacío**\                                                  |
|                           | **Dado** que la concesionaria no tiene vehículos registrados en su inventario,\      |
|                           | **Cuando** realiza la consulta en la aplicación web,\                                |
|                           | **Entonces** la aplicación web informa que no cuenta con vehículos en inventario.    |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**US-12 — Registrar vehículo**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Concesionaria                                                                        |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Alta                                                                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Gestión de inventario de vehículos                                                   |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Concesionaria, quiero registrar un vehículo en la aplicación web, para          |
|                           | incorporarlo a mi inventario y posteriormente publicarlo en la plataforma.           |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Registro exitoso**\                                                  |
|                           | **Dado** que la concesionaria cuenta con la información técnica y comercial de un    |
|                           | vehículo,\                                                                           |
|                           | **Cuando** ingresa todos los datos obligatorios válidos en la aplicación web y       |
|                           | confirma el registro,\                                                               |
|                           | **Entonces** la aplicación web almacena el vehículo en su inventario.\               |
|                           | \                                                                                    |
|                           | **Escenario 2 — Datos incompletos**\                                                 |
|                           | **Dado** que la concesionaria intenta registrar un vehículo en la aplicación web,\   |
|                           | **Cuando** omite datos obligatorios o proporciona información inválida,\             |
|                           | **Entonces** la aplicación web impide el registro e indica la información faltante.  |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**US-13 — Publicar vehículo**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Concesionaria                                                                        |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Alta                                                                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Gestión de inventario de vehículos                                                   |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Concesionaria, quiero publicar un vehículo registrado en la aplicación web,     |
|                           | para permitir que los compradores puedan visualizarlo y considerarlo para una        |
|                           | compra.                                                                              |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Publicación exitosa**\                                               |
|                           | **Dado** que la concesionaria tiene un vehículo en inventario con información        |
|                           | completa en la aplicación web,\                                                      |
|                           | **Cuando** solicita publicar el vehículo,\                                           |
|                           | **Entonces** el vehículo cambia a estado publicado y queda disponible para los       |
|                           | compradores en el catálogo web.\                                                     |
|                           | \                                                                                    |
|                           | **Escenario 2 — Información incompleta**\                                            |
|                           | **Dado** que un vehículo no cumple con los requisitos mínimos de publicación,\       |
|                           | **Cuando** la concesionaria intenta publicarlo en la aplicación web,\                |
|                           | **Entonces** la aplicación web impide la publicación e indica los requisitos         |
|                           | pendientes.                                                                          |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**US-14 — Editar vehículo publicado**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Concesionaria                                                                        |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Media                                                                                |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Gestión de inventario de vehículos                                                   |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Concesionaria, quiero editar la información de un vehículo publicado en la      |
|                           | aplicación web, para mantener actualizados sus datos.                                |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Edición exitosa**\                                                   |
|                           | **Dado** que existe un vehículo publicado perteneciente a la concesionaria en la     |
|                           | aplicación web,\                                                                     |
|                           | **Cuando** modifica campos permitidos con información válida y guarda los cambios,\  |
|                           | **Entonces** la aplicación web actualiza los datos del vehículo.\                    |
|                           | \                                                                                    |
|                           | **Escenario 2 — Datos inválidos**\                                                   |
|                           | **Dado** que la concesionaria modifica la información de un vehículo en la           |
|                           | aplicación web,\                                                                     |
|                           | **Cuando** ingresa valores fuera de rango o datos no permitidos,\                    |
|                           | **Entonces** la aplicación web rechaza los cambios e informa los errores             |
|                           | correspondientes.                                                                    |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**US-15 — Eliminar vehículo**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Concesionaria                                                                        |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Media                                                                                |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Gestión de inventario de vehículos                                                   |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Concesionaria, quiero eliminar un vehículo de mi inventario en la aplicación    |
|                           | web, para retirar unidades que ya no debo gestionar.                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Eliminación exitosa**\                                               |
|                           | **Dado** que existe un vehículo en el inventario que no tiene procesos activos,\     |
|                           | **Cuando** la concesionaria confirma su eliminación en la aplicación web,\           |
|                           | **Entonces** la aplicación web retira el vehículo del inventario y confirma la       |
|                           | baja.\                                                                               |
|                           | \                                                                                    |
|                           | **Escenario 2 — Eliminación cancelada**\                                             |
|                           | **Dado** que la concesionaria inició la eliminación de un vehículo en la aplicación  |
|                           | web,\                                                                                |
|                           | **Cuando** cancela la operación antes de confirmarla,\                               |
|                           | **Entonces** el vehículo permanece en el inventario sin modificaciones.              |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**US-16 — Buscar y filtrar vehículos por precio máximo, año de fabricación, condición y marca**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Comprador                                                                            |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Alta                                                                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Exploración y búsqueda de vehículos                                                  |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Comprador, quiero buscar vehículos en la aplicación web (también utilizable     |
|                           | desde dispositivo móvil) y filtrarlos por precio máximo, año de fabricación,         |
|                           | condición y marca, para encontrar opciones que se ajusten a mis necesidades y        |
|                           | preferencias.                                                                        |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Búsqueda de vehículos**\                                             |
|                           | **Dado** que existen vehículos publicados en la aplicación web o en el acceso        |
|                           | móvil,\                                                                              |
|                           | **Cuando** el comprador busca utilizando términos o palabras clave válidas,\         |
|                           | **Entonces** la plataforma presenta los vehículos que coinciden con los criterios    |
|                           | de búsqueda.\                                                                        |
|                           | \                                                                                    |
|                           | **Escenario 2 — Aplicación de filtros por precio máximo, año de fabricación,         |
|                           | condición y marca**\                                                                 |
|                           | **Dado** que existen vehículos publicados en la aplicación web o en el acceso        |
|                           | móvil,\                                                                              |
|                           | **Cuando** el comprador aplica uno o más de los filtros disponibles: precio máximo,  |
|                           | año de fabricación, condición del vehículo, ya sea nuevo o usado, y marca,\          |
|                           | **Entonces** la plataforma muestra únicamente los vehículos cuyo precio no supera el |
|                           | máximo indicado y cuyo año de fabricación, condición y marca coinciden con los       |
|                           | valores seleccionados.                                                               |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**US-17 — Ordenar resultados de búsqueda**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Comprador                                                                            |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Baja                                                                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Exploración y búsqueda de vehículos                                                  |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Comprador, quiero ordenar los resultados de búsqueda en la aplicación web       |
|                           | (también utilizable desde dispositivo móvil), para visualizar primero los vehículos  |
|                           | según el criterio que me resulte más conveniente.                                    |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Ordenamiento exitoso**\                                              |
|                           | **Dado** que existen resultados de vehículos para una consulta en la aplicación web  |
|                           | o en el acceso móvil,\                                                               |
|                           | **Cuando** el comprador define un criterio de ordenamiento,\                         |
|                           | **Entonces** la plataforma reorganiza los vehículos según el criterio solicitado.\   |
|                           | \                                                                                    |
|                           | **Escenario 2 — Cambio de orden**\                                                   |
|                           | **Dado** que los resultados se encuentran ordenados por un criterio previo en la     |
|                           | aplicación web o en el acceso móvil,\                                                |
|                           | **Cuando** el comprador indica un criterio diferente,\                               |
|                           | **Entonces** la plataforma actualiza la secuencia de los resultados conforme a la    |
|                           | nueva regla.                                                                         |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**US-18 — Ver detalle de vehículo**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Comprador                                                                            |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Alta                                                                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Exploración y búsqueda de vehículos                                                  |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Comprador, quiero visualizar el detalle de un vehículo en la aplicación web     |
|                           | (también utilizable desde dispositivo móvil), para conocer sus características antes |
|                           | de decidir si deseo solicitar financiamiento o contactar a la concesionaria.         |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Visualización del detalle**\                                         |
|                           | **Dado** que existe un vehículo publicado en la aplicación web o en el acceso        |
|                           | móvil,\                                                                              |
|                           | **Cuando** el comprador consulta la información detallada de la unidad,\             |
|                           | **Entonces** la plataforma presenta sus especificaciones técnicas, precio, imágenes  |
|                           | y condiciones comerciales.\                                                          |
|                           | \                                                                                    |
|                           | **Escenario 2 — Vehículo no disponible**\                                            |
|                           | **Dado** que un vehículo ha dejado de estar publicado o fue dado de baja,\           |
|                           | **Cuando** el comprador intenta consultar su información en la aplicación web o en   |
|                           | el acceso móvil,\                                                                    |
|                           | **Entonces** la plataforma informa que el vehículo ya no se encuentra disponible.    |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**US-19 — Crear simulación de crédito vehicular**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Comprador                                                                            |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Alta                                                                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Simulación y seguimiento crediticio                                                  |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Comprador, quiero crear una simulación de crédito vehicular en la aplicación    |
|                           | web (también utilizable desde dispositivo móvil), para conocer las condiciones       |
|                           | aproximadas de financiamiento de un vehículo.                                        |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Simulación exitosa**\                                                |
|                           | **Dado** que el comprador vincula un vehículo y define monto inicial, plazo y tasa   |
|                           | de interés en la aplicación web o en el acceso móvil,\                               |
|                           | **Cuando** solicita el cálculo de la simulación,\                                    |
|                           | **Entonces** la plataforma calcula y presenta la cuota estimada, intereses           |
|                           | proyectados y costo total del crédito.\                                              |
|                           | \                                                                                    |
|                           | **Escenario 2 — Datos insuficientes**\                                               |
|                           | **Dado** que el comprador intenta realizar una simulación en la aplicación web o en  |
|                           | el acceso móvil,\                                                                    |
|                           | **Cuando** omite parámetros financieros obligatorios o introduce valores             |
|                           | inconsistentes,\                                                                     |
|                           | **Entonces** la plataforma solicita completar y corregir la información antes de     |
|                           | procesar el cálculo.                                                                 |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**US-20 — Consultar simulaciones guardadas**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Comprador                                                                            |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Media                                                                                |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Simulación y seguimiento crediticio                                                  |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Comprador, quiero consultar mis simulaciones guardadas en la aplicación web     |
|                           | (también utilizable desde dispositivo móvil), para revisar nuevamente las opciones   |
|                           | de financiamiento que evalué anteriormente.                                          |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Simulaciones disponibles**\                                          |
|                           | **Dado** que el comprador posee simulaciones previamente almacenadas en su cuenta,\  |
|                           | **Cuando** consulta su registro de simulaciones en la aplicación web o en el acceso  |
|                           | móvil,\                                                                              |
|                           | **Entonces** la plataforma presenta el listado de simulaciones guardadas con sus     |
|                           | condiciones estimadas.\                                                              |
|                           | \                                                                                    |
|                           | **Escenario 2 — Sin simulaciones**\                                                  |
|                           | **Dado** que el comprador no cuenta con simulaciones guardadas,\                     |
|                           | **Cuando** solicita la consulta de su historial en la aplicación web o en el acceso  |
|                           | móvil,\                                                                              |
|                           | **Entonces** la plataforma informa que no existen simulaciones registradas.          |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**US-21 — Eliminar simulación guardada**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Comprador                                                                            |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Baja                                                                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Simulación y seguimiento crediticio                                                  |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Comprador, quiero eliminar una simulación guardada en la aplicación web         |
|                           | (también utilizable desde dispositivo móvil), para mantener organizada mi lista y    |
|                           | retirar simulaciones que ya no necesito consultar.                                   |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Eliminación exitosa**\                                               |
|                           | **Dado** que el comprador tiene una simulación almacenada en su cuenta,\             |
|                           | **Cuando** confirma la eliminación de dicha simulación en la aplicación web o en el  |
|                           | acceso móvil,\                                                                       |
|                           | **Entonces** la plataforma retira el registro de su cuenta y confirma la operación.\ |
|                           | \                                                                                    |
|                           | **Escenario 2 — Eliminación cancelada**\                                             |
|                           | **Dado** que el comprador inició la eliminación de una simulación guardada en la     |
|                           | aplicación web o en el acceso móvil,\                                                |
|                           | **Cuando** cancela la operación antes de confirmarla,\                               |
|                           | **Entonces** la simulación permanece almacenada sin alteraciones.                    |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**US-22 — Evaluar solicitud de crédito**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Entidad Financiera                                                                   |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Alta                                                                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Evaluación y gestión de solicitudes de crédito                                       |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Entidad Financiera, quiero evaluar una solicitud de crédito en la aplicación    |
|                           | web, para determinar su resultado de acuerdo con las condiciones y criterios         |
|                           | definidos.                                                                           |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Evaluación aprobada**\                                               |
|                           | **Dado** que la entidad financiera cuenta con un expediente asignado y la            |
|                           | documentación conforme en la aplicación web,\                                        |
|                           | **Cuando** registra el dictamen favorable de la solicitud,\                          |
|                           | **Entonces** la aplicación web actualiza el estado del crédito a aprobado y asocia   |
|                           | las condiciones acordadas.\                                                          |
|                           | \                                                                                    |
|                           | **Escenario 2 — Evaluación rechazada**\                                              |
|                           | **Dado** que un expediente no cumple con los requisitos crediticios de la entidad,\  |
|                           | **Cuando** se registra el dictamen desfavorable en la aplicación web justificando    |
|                           | el motivo,\                                                                          |
|                           | **Entonces** la aplicación web actualiza el estado a rechazado y registra las        |
|                           | causales correspondientes.                                                           |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**SP-01 — Investigar el cálculo de simulaciones de crédito vehicular**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Developer                                                                            |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Alta                                                                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Simulación y seguimiento crediticio                                                  |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Developer, quiero investigar las variables y fórmulas financieras para el       |
|                           | cálculo de cuotas de crédito vehicular en la aplicación web, con el objetivo de      |
|                           | determinar la viabilidad técnica y definir el algoritmo que produzca resultados      |
|                           | exactos según las tasas del mercado.                                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Análisis y documentación de reglas de cálculo**\                     |
|                           | **Dado** que se requiere exactitud financiera en la simulación de créditos           |
|                           | vehiculares,\                                                                        |
|                           | **Cuando** se investigan y validan las variables, fórmulas y tasas de interés        |
|                           | aplicables,\                                                                         |
|                           | **Entonces** se presenta un documento técnico que detalla el algoritmo de cálculo,   |
|                           | los datos de entrada requeridos y los casos de uso esperados.\                       |
|                           | \                                                                                    |
|                           | **Escenario 2 — Prototipo funcional de prueba**\                                     |
|                           | **Dado** que se cuenta con el algoritmo de cálculo documentado,\                     |
|                           | **Cuando** se ejecuta una prueba de concepto aislada con datos reales de             |
|                           | simulación,\                                                                         |
|                           | **Entonces** se entrega un prototipo funcional mínimo que valide los resultados      |
|                           | obtenidos frente a los valores esperados, adjuntando las conclusiones técnicas.      |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**SP-02 — Investigar servicios de notificaciones por correo y notificaciones web**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Developer                                                                            |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Media                                                                                |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Simulación y seguimiento crediticio                                                  |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Developer, quiero investigar pasarelas y servicios de notificaciones web y      |
|                           | correo electrónico para la aplicación web, con el objetivo de seleccionar la         |
|                           | herramienta más eficiente y compatible con nuestro backend para automatizar las      |
|                           | notificaciones de cambio de estado en los créditos.                                  |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Matriz comparativa de servicios de notificación**\                   |
|                           | **Dado** que la aplicación web necesita comunicar eventos en tiempo real a los       |
|                           | compradores,\                                                                        |
|                           | **Cuando** se investigan proveedores de notificaciones,\                             |
|                           | **Entonces** se documenta una matriz de evaluación que incluya compatibilidad,       |
|                           | cuotas gratuitas, latencia y facilidad de integración con Spring Boot.\              |
|                           | \                                                                                    |
|                           | **Escenario 2 — Prueba funcional de envío**\                                         |
|                           | **Dado** que se ha elegido un proveedor de notificaciones,\                          |
|                           | **Cuando** se configura la credencial de prueba y se simula un evento de solicitud   |
|                           | aprobada,\                                                                           |
|                           | **Entonces** se entrega un prototipo funcional mínimo que envía exitosamente un      |
|                           | correo o notificación web de prueba, registrando las conclusiones técnicas.          |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**TS-01 — Integrar API de Factiliza para verificar DNI**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Developer                                                                            |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Alta                                                                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Gestión de acceso y cuenta                                                           |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Developer, quiero integrar la API de Factiliza en el backend de la aplicación   |
|                           | web para verificar números de DNI peruanos, para que el sistema pueda obtener        |
|                           | información de identidad y validar los datos proporcionados por el usuario.          |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Verificación de DNI exitosa**\                                       |
|                           | **Dado** que se cuenta con un número de DNI válido y con la clave de API de          |
|                           | Factiliza configurada,\                                                              |
|                           | **Cuando** el backend envía la solicitud de verificación a la API de Factiliza,\     |
|                           | **Entonces** el sistema recibe una respuesta exitosa y procesa la información de     |
|                           | identidad devuelta.\                                                                 |
|                           | \                                                                                    |
|                           | **Escenario 2 — Fallo en la verificación**\                                          |
|                           | **Dado** que el DNI es inválido o inexistente, las credenciales de Factiliza faltan  |
|                           | o son incorrectas, o la API externa no está disponible o excede el tiempo de         |
|                           | espera,\                                                                             |
|                           | **Cuando** el backend intenta verificar el DNI,\                                     |
|                           | **Entonces** el sistema maneja el error de forma controlada, no expone las           |
|                           | credenciales, no registra información de identidad sin verificar y devuelve una      |
|                           | respuesta de error apropiada.                                                        |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**TS-02 — Integrar API de Chequea.pe para verificar RUC**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Developer                                                                            |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Alta                                                                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Gestión de perfil y roles                                                            |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Developer, quiero integrar la API de Chequea.pe en el backend de la aplicación  |
|                           | web para verificar números de RUC peruanos, para que el sistema pueda obtener y      |
|                           | validar la información tributaria de las empresas.                                   |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Verificación de RUC exitosa**\                                       |
|                           | **Dado** que se cuenta con un número de RUC válido y con la clave de API de          |
|                           | Chequea.pe configurada,\                                                             |
|                           | **Cuando** el backend envía la solicitud de verificación a la API de Chequea.pe,\    |
|                           | **Entonces** el sistema recibe una respuesta exitosa y procesa la información        |
|                           | empresarial devuelta.\                                                               |
|                           | \                                                                                    |
|                           | **Escenario 2 — Fallo en la verificación**\                                          |
|                           | **Dado** que el RUC es inválido o inexistente, las credenciales de Chequea.pe        |
|                           | faltan o son incorrectas, o la API externa no está disponible o excede el tiempo de  |
|                           | espera,\                                                                             |
|                           | **Cuando** el backend intenta verificar el RUC,\                                     |
|                           | **Entonces** el sistema maneja el error de forma controlada, no expone las           |
|                           | credenciales, no registra información empresarial sin verificar y devuelve una       |
|                           | respuesta de error apropiada.                                                        |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

**TS-03 — Integrar API de Brevo para correos transaccionales y verificación de correo**

+---------------------------+--------------------------------------------------------------------------------------+
| Campo                     | Detalle                                                                              |
+===========================+======================================================================================+
| **User**                  | Developer                                                                            |
+---------------------------+--------------------------------------------------------------------------------------+
| **Priority**              | Alta                                                                                 |
+---------------------------+--------------------------------------------------------------------------------------+
| **Epic**                  | Gestión de acceso y cuenta                                                           |
+---------------------------+--------------------------------------------------------------------------------------+
| **Description**           | Como Developer, quiero integrar la API de Brevo en el backend de la aplicación web   |
|                           | para enviar correos transaccionales y comunicar los resultados del envío, para que   |
|                           | el sistema pueda entregar notificaciones y mensajes de verificación a los usuarios.  |
+---------------------------+--------------------------------------------------------------------------------------+
| **Acceptance Criteria**   | **Escenario 1 — Envío de correo exitoso**\                                           |
|                           | **Dado** que se cuenta con un correo de destinatario con formato válido y con las    |
|                           | credenciales de Brevo configuradas, y un usuario solicita su mensaje de              |
|                           | verificación de correo,\                                                             |
|                           | **Cuando** el backend envía la solicitud de correo transaccional a Brevo,\           |
|                           | **Entonces** el sistema recibe la respuesta exitosa del proveedor, procesa el        |
|                           | identificador o estado del mensaje y envía el mensaje de verificación al usuario.\   |
|                           | \                                                                                    |
|                           | **Escenario 2 — Fallo en el envío**\                                                 |
|                           | **Dado** que el correo del destinatario tiene un formato inválido, las credenciales  |
|                           | de Brevo faltan o son incorrectas, o la API de Brevo no está disponible o excede el  |
|                           | tiempo de espera,\                                                                   |
|                           | **Cuando** el backend intenta enviar el correo,\                                     |
|                           | **Entonces** el sistema rechaza las direcciones inválidas sin enviar la solicitud,   |
|                           | maneja los demás errores de forma controlada sin exponer las credenciales y devuelve |
|                           | una respuesta de error apropiada.                                                    |
+---------------------------+--------------------------------------------------------------------------------------+

<br>

## 3.3. Product Backlog

En esta sección se presenta el Product Backlog priorizado del proyecto. Siguiendo las directrices del curso, el orden de los elementos se ha determinado por el valor que aportan al negocio, colocando en las primeras posiciones las historias relacionadas con el sitio web estático (Landing Page) para asegurar su inclusión desde el primer sprint. Asimismo, se prioriza la visualización del catálogo y la propuesta de valor antes de las historias de autenticación. **Se recalca que la totalidad de las historias de usuario de este backlog van dirigidas y corresponden a la versión Web de la plataforma, pudiendo las historias orientadas al Comprador (US-16 a US-21) utilizarse también desde dispositivo móvil.**

La estimación utiliza la escala de Story Points (1, 2, 3, 5, 8).

+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| \#      | User Story Id   | Título                              | Descripción                                                                      | Story Points   |
| Orden   |                 |                                     |                                                                                  |                |
+=========+=================+=====================================+==================================================================================+================+
| 1       | US-01           | Visualizar información de la        | Como Visitante, quiero visualizar información general de la plataforma en la     | 2              |
|         |                 | plataforma                          | Landing Page web, para conocer su propósito, funcionamiento y propuesta de valor |                |
|         |                 |                                     | antes de registrarme.                                                            |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 2       | US-02           | Conocer beneficios de la plataforma | Como Visitante, quiero conocer los beneficios de utilizar la plataforma en la    | 2              |
|         |                 |                                     | Landing Page web, para comprender cómo puede facilitar la búsqueda y gestión de  |                |
|         |                 |                                     | opciones de financiamiento vehicular.                                            |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 3       | US-03           | Conocer beneficios de los planes    | Como Visitante, quiero conocer los beneficios de los planes disponibles en la    | 2              |
|         |                 | para concesionarias                 | Landing Page web, para identificar qué opción se adapta a las necesidades de una |                |
|         |                 |                                     | concesionaria.                                                                   |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 4       | US-04           | Acceder al registro                 | Como Visitante, quiero acceder al registro de la aplicación web desde la Landing | 1              |
|         |                 |                                     | Page web, para crear una cuenta y utilizar sus funcionalidades.                  |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 5       | US-16           | Buscar y filtrar vehículos por      | Como Comprador, quiero buscar vehículos en la aplicación web (también utilizable | 5              |
|         |                 | precio máximo, año de fabricación,  | desde dispositivo móvil) y filtrarlos por precio máximo, año de fabricación,     |                |
|         |                 | condición y marca                   | condición y marca, para encontrar opciones que se ajusten a mis necesidades y    |                |
|         |                 |                                     | preferencias.                                                                    |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 6       | US-18           | Ver detalle de vehículo             | Como Comprador, quiero visualizar el detalle de un vehículo en la aplicación web | 3              |
|         |                 |                                     | (también utilizable desde dispositivo móvil), para conocer sus características   |                |
|         |                 |                                     | antes de decidir si deseo solicitar financiamiento o contactar a la              |                |
|         |                 |                                     | concesionaria.                                                                   |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 7       | SP-01           | Investigar el cálculo de            | Como Developer, quiero investigar las variables y fórmulas financieras para el   | 3              |
|         |                 | simulaciones de crédito vehicular   | cálculo de cuotas de crédito vehicular en la aplicación web, con el objetivo de  |                |
|         |                 |                                     | determinar la viabilidad técnica y definir el algoritmo que produzca resultados  |                |
|         |                 |                                     | exactos según las tasas del mercado.                                             |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 8       | US-19           | Crear simulación de crédito         | Como Comprador, quiero crear una simulación de crédito vehicular en la           | 5              |
|         |                 | vehicular                           | aplicación web (también utilizable desde dispositivo móvil), para conocer las    |                |
|         |                 |                                     | condiciones aproximadas de financiamiento de un vehículo.                        |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 9       | TS-01           | Integrar API de Factiliza para      | Como Developer, quiero integrar la API de Factiliza en el backend de la          | 3              |
|         |                 | verificar DNI                       | aplicación web para verificar números de DNI peruanos, para que el sistema pueda |                |
|         |                 |                                     | obtener información de identidad y validar los datos proporcionados por el       |                |
|         |                 |                                     | usuario.                                                                         |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 10      | TS-03           | Integrar API de Brevo para correos  | Como Developer, quiero integrar la API de Brevo en el backend de la aplicación   | 5              |
|         |                 | transaccionales y verificación de   | web para enviar correos transaccionales y comunicar los resultados del envío,    |                |
|         |                 | correo                              | para que el sistema pueda entregar notificaciones y mensajes de verificación a   |                |
|         |                 |                                     | los usuarios.                                                                    |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 11      | US-05           | Registrar cuenta y perfil personal  | Como Visitante, quiero registrar una cuenta y completar mi perfil personal en la | 3              |
|         |                 |                                     | aplicación web, para acceder a las funcionalidades disponibles para usuarios     |                |
|         |                 |                                     | registrados.                                                                     |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 12      | US-06           | Verificar correo electrónico        | Como Usuario Registrado, quiero verificar mi correo electrónico en la aplicación | 2              |
|         |                 |                                     | web, para confirmar la propiedad de mi cuenta y habilitar su uso.                |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 13      | US-07           | Iniciar sesión                      | Como Usuario Registrado, quiero iniciar sesión en la aplicación web, para        | 2              |
|         |                 |                                     | acceder de forma segura a las funcionalidades correspondientes a mi cuenta.      |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 14      | US-12           | Registrar vehículo                  | Como Concesionaria, quiero registrar un vehículo en la aplicación web, para      | 5              |
|         |                 |                                     | incorporarlo a mi inventario y posteriormente publicarlo en la plataforma.       |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 15      | US-13           | Publicar vehículo                   | Como Concesionaria, quiero publicar un vehículo registrado en la aplicación web, | 3              |
|         |                 |                                     | para permitir que los compradores puedan visualizarlo y considerarlo para una    |                |
|         |                 |                                     | compra.                                                                          |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 16      | US-11           | Listar inventario de vehículos      | Como Concesionaria, quiero visualizar mi inventario de vehículos en la           | 3              |
|         |                 |                                     | aplicación web, para administrar las unidades disponibles en la plataforma.      |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 17      | US-22           | Evaluar solicitud de crédito        | Como Entidad Financiera, quiero evaluar una solicitud de crédito en la           | 5              |
|         |                 |                                     | aplicación web, para determinar su resultado de acuerdo con las condiciones y    |                |
|         |                 |                                     | criterios definidos.                                                             |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 18      | US-08           | Cerrar sesión                       | Como Usuario Autenticado, quiero cerrar mi sesión en la aplicación web, para     | 1              |
|         |                 |                                     | finalizar de forma segura mi acceso a la plataforma.                             |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 19      | US-14           | Editar vehículo publicado           | Como Concesionaria, quiero editar la información de un vehículo publicado en la  | 2              |
|         |                 |                                     | aplicación web, para mantener actualizados sus datos.                            |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 20      | US-20           | Consultar simulaciones guardadas    | Como Comprador, quiero consultar mis simulaciones guardadas en la aplicación web | 2              |
|         |                 |                                     | (también utilizable desde dispositivo móvil), para revisar nuevamente las        |                |
|         |                 |                                     | opciones de financiamiento que evalué anteriormente.                             |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 21      | US-09           | Visualizar perfil                   | Como Usuario Autenticado, quiero visualizar mi perfil en la aplicación web, para | 2              |
|         |                 |                                     | consultar la información asociada a mi cuenta.                                   |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 22      | US-10           | Editar perfil                       | Como Usuario Autenticado, quiero editar mis datos personales en la aplicación    | 2              |
|         |                 |                                     | web, para mantener mi perfil actualizado.                                        |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 23      | US-15           | Eliminar vehículo                   | Como Concesionaria, quiero eliminar un vehículo de mi inventario en la           | 2              |
|         |                 |                                     | aplicación web, para retirar unidades que ya no debo gestionar.                  |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 24      | US-17           | Ordenar resultados de búsqueda      | Como Comprador, quiero ordenar los resultados de búsqueda en la aplicación web   | 1              |
|         |                 |                                     | (también utilizable desde dispositivo móvil), para visualizar primero los        |                |
|         |                 |                                     | vehículos según el criterio que me resulte más conveniente.                      |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 25      | US-21           | Eliminar simulación guardada        | Como Comprador, quiero eliminar una simulación guardada en la aplicación web     | 1              |
|         |                 |                                     | (también utilizable desde dispositivo móvil), para mantener organizada mi lista  |                |
|         |                 |                                     | y retirar simulaciones que ya no necesito consultar.                             |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 26      | TS-02           | Integrar API de Chequea.pe para     | Como Developer, quiero integrar la API de Chequea.pe en el backend de la         | 3              |
|         |                 | verificar RUC                       | aplicación web para verificar números de RUC peruanos, para que el sistema pueda |                |
|         |                 |                                     | obtener y validar la información tributaria de las empresas.                     |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
| 27      | SP-02           | Investigar servicios de             | Como Developer, quiero investigar pasarelas y servicios de notificaciones web y  | 2              |
|         |                 | notificaciones por correo y         | correo electrónico para la aplicación web, con el objetivo de seleccionar la     |                |
|         |                 | notificaciones web                  | herramienta más eficiente y compatible con nuestro backend para automatizar las  |                |
|         |                 |                                     | notificaciones de cambio de estado en los créditos.                              |                |
+---------+-----------------+-------------------------------------+----------------------------------------------------------------------------------+----------------+
**Gestión del Product Backlog en Jira**

El Product Backlog del proyecto se gestiona en Jira:

- **Enlace del tablero en Jira:** [https://smartdrive-finance.atlassian.net/jira/software/projects/PB/boards/2/backlog](https://smartdrive-finance.atlassian.net/jira/software/projects/PB/boards/2/backlog)

**Evidencia del Product Backlog en Jira:**

![ProductBacklog-01](assets/Chapter-3/ProductBacklog-01.png)

![ProductBacklog-02](assets/Chapter-3/ProductBacklog-02.png)

## 3.4. Impact Mapping

En esta sección el equipo explica y presenta el Impact Mapping para el modelo de negocio digital de SmartFinance Drive, elaborado en la herramienta UXPressia. Para su desarrollo, tomamos como base las fichas de los User Personas elaboradas previamente.

El proceso inició con la definición de un objetivo de negocio principal (Business Goal) estructurado bajo criterios SMART para asegurar su medición. A partir de esta meta general, el mapa se ramifica respondiendo a las siguientes interrogantes estratégicas:

* **Actors/Personas:** ¿Quiénes nos ayudarán a lograr la meta? (Alineados directamente con nuestros tres segmentos objetivo).

* **Impacts:** ¿Qué tendrían que hacer o cómo esperamos que cambien su comportamiento para ayudar a lograr la meta?

* **Deliverables:** ¿Qué podemos hacer o construir como negocio digital para provocar esos impactos?

* **User Stories:** ¿Cuáles son las historias de usuario específicas ("Como... deseo... para...") que permitirán al equipo técnico construir los entregables identificados?

A continuación, se presenta la captura del mapa estructurado con todos sus componentes consolidados.

![Impact-Mapping](assets/Chapter-3/impact-map.png)
