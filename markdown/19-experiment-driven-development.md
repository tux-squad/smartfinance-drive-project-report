# Part III: Experiment-Driven Lifecycle

# Capítulo VIII: Experiment-Driven Development

## 8.1. Experiment Planning

En esta sección se define **qué se investigará, por qué importa y qué experimentos se ejecutarán** sobre SmartFinance Drive. El punto de partida es el estado actual del producto (web y móvil) y el conocimiento acumulado en los capítulos I a VII: las 9 entrevistas (2.2), los User Personas (2.3), las hipótesis de Lean UX (1.2.2) y las User Stories vigentes (3.2).

### 8.1.1. As-Is Summary

SmartFinance Drive es un marketplace B2B2C de vehículos nuevos y usados con financiamiento, que conecta a clientes, concesionarias y entidades financieras. La aplicación web ya cubre el flujo principal para los cuatro roles de la plataforma: registro y solicitud de rol validando el RUC, catálogo con búsqueda, filtros y comparador de vehículos, comparador de entidades financieras, pre-evaluación de riesgo crediticio (score, DTI y Risk Tier), simulación de crédito con método francés (cuota, TCEA, TIR y VAN), comparación de cotizaciones multi-banco, proyección de depreciación, evaluación oficial de las simulaciones por la entidad financiera, gestión de prospectos de la concesionaria (CRM con estados, notas y línea de tiempo), asistente de consulta con IA sobre crédito vehicular, membresías B2B y panel de estadísticas para la concesionaria. La aplicación móvil cubre el inicio y cierre de sesión, la exploración del catálogo vehicular con fichas técnicas, la simulación de créditos y el perfil del comprador.

No obstante, la plataforma aún no ha medido el comportamiento real de sus usuarios ni ha validado con ellos las funciones que la diferencian de NeoAuto y Autocosmos, por lo que la decisión de qué mejorar o ampliar descansa en suposiciones.

**Problemas identificados:**

* **Sin línea base de uso del cliente (Web):** Solo existen estadísticas para la concesionaria (vistas y simulaciones por vehículo); no se mide el recorrido del cliente entre búsqueda, detalle, pre-evaluación, simulación y envío a evaluación, ni dónde abandona.
* **Pre-evaluación que exige datos sensibles (Web):** El cliente debe ingresar ingresos y deudas antes de simular su crédito, y se desconoce cuántos clientes lo completan o abandonan por desconfianza.
* **Comparación de entidades sin validar (Web):** El cuadro comparativo multi-banco existe, pero no se sabe si cambia la decisión del cliente ni si aumenta los envíos a evaluación.
* **Valor de la membresía sin validar (Web):** Las concesionarias deben seleccionar un plan antes de operar, pero no existe evidencia de que estén dispuestas a pagar ni de que usen las estadísticas y los datos de contacto de los clientes que simularon.
* **Gestión del inventario sin validar (Web):** Las concesionarias cuentan con funcionalidades para publicar, consultar, editar y eliminar vehículos, pero no se ha evaluado si pueden completar estas operaciones de forma autónoma, sencilla y sin errores.
* **Adopción móvil sin medir (Mobile):** La app móvil cubre catálogo y simulación para compradores, pero aún no se mide la retención ni la tasa de conversión desde la búsqueda móvil hacia el guardado de simulaciones; las cuentas de concesionaria y entidad financiera se gestionan desde la web.
* **Ficha del vehículo con cuota fija y sin acceso al simulador (Web y Mobile):** La ficha muestra una cuota estimada calculada con valores fijos (48 meses, 10% de enganche y 8.9% anual) y solo ofrece contactar al asesor, agendar una prueba de manejo, solicitar la pre-evaluación o ver la depreciación; para simular, el comprador debe salir de la ficha y volver a elegir el vehículo, el plazo y la cuota inicial. Se desconoce cuántas fichas vistas terminan en una simulación y si esta fricción pesa más en el smartphone.
* **Proyección de depreciación poco visible (Web):** La proyección de depreciación (gráfico, tabla e historial) es un diferenciador frente a NeoAuto y Autocosmos, pero solo se llega a ella con un botón al final de las acciones de la ficha o desde el menú lateral, y exige completar un formulario propio; no se sabe cuántos compradores la abren.
*
* **Asistente IA sin siguiente paso (Web):** El asistente responde dudas sobre cuota inicial, seguros y requisitos y devuelve una cuota máxima estimada, pero la respuesta termina ahí: no ofrece un paso siguiente, y se desconoce si conduce al comprador a la pre-evaluación o a la simulación.
* **Perfil del comprador subutilizado (Web y Mobile):** El perfil guarda DNI e ingresos y la pre-evaluación puede precargarlos, pero se desconoce cuántos compradores completan su perfil antes de pre-evaluarse y si esa precarga reduce el abandono.

**Objetivos de mejora:**

* **Reducir la fricción de la evaluación crediticia:** Lograr que al menos 50% de los clientes que inician la pre-evaluación completen y guarden una simulación.
* **Aumentar los envíos a evaluación:** Alcanzar que 30% de las simulaciones guardadas se envíen a la entidad financiera y reciban una evaluación oficial.
* **Validar la monetización B2B:** Confirmar que las concesionarias pagan y renuevan la membresía (retención ≥ 80% y churn mensual < 5%).
* **Demostrar valor a la concesionaria:** Medir si las estadísticas por vehículo y los datos de contacto de los clientes se traducen en acciones (ajuste de precio y contacto).
* **Facilitar la gestión del inventario:** Lograr que al menos el 80% de las tareas de publicación, consulta, edición y eliminación de vehículos se completen correctamente y sin asistencia.
* **Convertir la exploración en simulación:** Lograr que al menos 40% de las sesiones que ven la ficha de un vehículo inicien una simulación y que esa tasa aumente 20% frente a la ficha actual, en web y móvil.
* **Activar la proyección de depreciación:** Alcanzar que al menos 30% de los compradores que ven una ficha abran la proyección de depreciación y que la apertura aumente 25% frente al acceso actual.
*
* **Convertir las dudas en avance:** Conseguir que al menos 50% de las sesiones con consulta al asistente IA continúen hacia la pre-evaluación o la simulación y que esa proporción aumente 25% frente al asistente actual.
* **Aprovechar el perfil del comprador:** Lograr que al menos 70% de los compradores con perfil completo terminen la pre-evaluación y que su tiempo se reduzca 30%.

### 8.1.2. Raw Material: Assumptions, Knowledge Gaps, Ideas, Claims

**Assumptions (Suposiciones):**

* **Disposición a compartir datos financieros:** Se asume que los clientes ingresarán sus ingresos y deudas en la plataforma para conocer su capacidad de endeudamiento antes de simular.
* **Valor de la comparación multi-banco:** Se asume que ver la cuota, la TCEA y el VAN de varias entidades en un solo cuadro ayuda al cliente a decidir y a enviar su simulación.
* **Pago de la membresía:** Se asume que las concesionarias de vehículos nuevos y usados pagarán una membresía mensual si la plataforma les genera visibilidad y clientes interesados.
* **Uso de las estadísticas:** Se asume que las concesionarias ajustarán precios y contactarán a los clientes a partir de las vistas y simulaciones por vehículo.
* **Autonomía en la gestión del inventario:** Se asume que las concesionarias podrán administrar sus publicaciones desde el panel web sin depender del soporte del equipo de SmartFinance Drive.
* **Uso móvil para simulación:** Se asume que los compradores valoran explorar el catálogo y calcular cuotas desde el smartphone antes de visitar la concesionaria.
* **Cuota ajustable como gatillo:** Se asume que poder ajustar el plazo y la cuota inicial en la ficha y ver al instante la cuota resultante motiva al comprador a simular, tanto en web como en móvil.
* **Resumen de depreciación como gancho:** Se asume que un resumen visible en la ficha de cuánto valor pierde el vehículo hará que más compradores abran la proyección completa.
*
* **Siguiente paso desde el asistente:** Se asume que un botón de siguiente paso bajo la respuesta convertirá las dudas resueltas en avance hacia la pre-evaluación o la simulación.
* **Perfil completo como atajo:** Se asume que los compradores dejarán su DNI e ingresos en el perfil si luego se les precargan en la pre-evaluación.

**Knowledge Gaps (Brechas de conocimiento):**

* Se desconoce cuánto tiempo tarda hoy un cliente en encontrar una alternativa viable y cuántos abandonan antes de simular, por lo que no existe línea base para demostrar la reducción de 35%.
* Carecemos de evidencia sobre la disposición de pago y el precio aceptable de la membresía, ya que las entrevistas no exploraron este punto.
* No sabemos si el Risk Tier calculado por la plataforma anticipa la evaluación oficial de la entidad financiera.
* Se desconoce si las concesionarias pueden publicar, consultar, editar y eliminar vehículos de manera autónoma, cuánto tiempo les toma cada operación y qué errores encuentran durante el proceso.
* No existe una línea base de cuántas fichas vistas terminan en simulación con la ficha actual ni de la diferencia de conversión entre web y móvil.
* Se desconoce qué proporción de compradores abre la proyección de depreciación con el acceso actual y si la comprende.
*
* Se ignora si las respuestas del asistente IA conducen a una acción concreta o solo se leen y se abandonan.
* Se desconoce cuántos compradores completan su perfil y si la precarga acelera la pre-evaluación.

**Ideas:**

* **Pre-evaluación previa a la simulación:** Mostrar la capacidad máxima de endeudamiento antes de simular y precargar la cuota máxima en el simulador.
* **Envío desde el comparador multi-banco:** Permitir guardar y enviar a evaluación la oferta elegida directamente desde el cuadro comparativo.
* **Piloto de membresía:** Ofrecer un periodo de prueba de 30 días y un botón "Solicitar demo" en la sección de planes de la Landing Page.
* **Resumen de estadísticas:** Enviar a la concesionaria un resumen semanal de vistas, simulaciones y clientes interesados por vehículo.
* **Prueba de gestión del inventario:** Evaluar con concesionarias las tareas de publicación, consulta, edición y eliminación de vehículos desde el panel web.
* **Ficha con cuota ajustable:** Permitir ajustar plazo y cuota inicial en la ficha, mostrar la cuota al instante y abrir el simulador con esos valores ya cargados, en web y móvil.
* **Resumen de depreciación en la ficha:** Mostrar en la ficha cuánto valor pierde el vehículo en 3 años y enlazar a la proyección completa.
*
* **Siguiente paso desde el asistente:** Añadir un botón "Hacer mi pre-evaluación" y una valoración de utilidad al final de cada respuesta del asistente.
* **Perfil que precarga:** Invitar al comprador a completar su perfil (DNI e ingresos) para que la pre-evaluación se precargue.

### 8.1.3. Experiment-Ready Questions

| Question | Confidence | Risk | Impact | Interest | Total Score |
| --- | --- | --- | --- | --- | --- |
| ¿Aumentará la cantidad de clientes que guardan una simulación si ven su **capacidad máxima de endeudamiento (pre-evaluación)** antes de simular? | 7 | 8 | 9 | 8 | **32** |
| ¿Aumentarán los envíos a evaluación de la entidad financiera si el cliente puede **comparar cotizaciones multi-banco** y enviar la oferta elegida desde el mismo cuadro? | 7 | 7 | 9 | 8 | **31** |
| ¿Iniciarán más compradores una **simulación desde la ficha** si pueden ajustar el plazo y la cuota inicial y el simulador se abre con esos valores, en web y móvil? | 7 | 7 | 9 | 8 | **31** |
| ¿Están las concesionarias dispuestas a **pagar una membresía mensual** y a iniciar un piloto con la propuesta actual? | 5 | 9 | 9 | 7 | **30** |
| ¿Podrán las concesionarias **gestionar autónomamente sus vehículos publicados** (publicar, consultar, editar y eliminar) desde el panel web? | 7 | 6 | 8 | 8 | **29** |
|  |  |  |  |  |  |
| ¿Actuarán las concesionarias sobre las **estadísticas por vehículo y los datos de contacto** de los clientes que simularon, ajustando precios y contactándolos? | 6 | 7 | 8 | 7 | **28** |
| ¿Terminarán más compradores la pre-evaluación, y más rápido, si ya tienen su **perfil completo (DNI e ingresos)** que se precarga en web y móvil? | 7 | 6 | 8 | 7 | **28** |
| ¿Avanzarán más compradores a la pre-evaluación o a la simulación si el **asistente IA** ofrece un botón de siguiente paso bajo su respuesta? | 6 | 6 | 7 | 8 | **27** |
| ¿Abrirán más compradores la **proyección de depreciación** si la ficha muestra un resumen de cuánto valor pierde el vehículo? | 5 | 5 | 7 | 6 | **23** |

### 8.1.4. Question Backlog

| Prioridad (1,2,3,5,8) | Pregunta |
| --- | --- |
| 8 | ¿Aumentará la cantidad de clientes que guardan una simulación si ven su capacidad máxima de endeudamiento (pre-evaluación) antes de simular? |
| 5 | ¿Aumentarán los envíos a evaluación de la entidad financiera si el cliente puede comparar cotizaciones multi-banco y enviar la oferta elegida desde el mismo cuadro? |
| 5 | ¿Iniciarán más compradores una simulación desde la ficha si pueden ajustar el plazo y la cuota inicial y el simulador se abre con esos valores, en web y móvil? |
| 5 | ¿Están las concesionarias dispuestas a pagar una membresía mensual y a iniciar un piloto con la propuesta actual? |
| 3 | ¿Actuarán las concesionarias sobre las estadísticas por vehículo y los datos de contacto de los clientes que simularon, ajustando precios y contactándolos? |
| 3 | ¿Podrán las concesionarias gestionar autónomamente sus vehículos publicados (publicar, consultar, editar y eliminar) desde el panel web? |
| 3 |  |
| 3 | ¿Terminarán más compradores la pre-evaluación, y más rápido, si ya tienen su perfil completo (DNI e ingresos) que se precarga en web y móvil? |
| 2 | ¿Avanzarán más compradores a la pre-evaluación o a la simulación si el asistente IA ofrece un botón de siguiente paso bajo su respuesta? |
| 1 | ¿Abrirán más compradores la proyección de depreciación si la ficha muestra un resumen de cuánto valor pierde el vehículo? |

**Claims (Afirmaciones):**

* Una pre-evaluación previa reducirá el abandono y permitirá que al menos 50% de los clientes que la inician guarden una simulación.
* Las concesionarias pagarán la membresía solo si las estadísticas y los contactos les permiten reducir el tiempo de rotación de su inventario.
* Un panel web claro y consistente permitirá que las concesionarias administren sus publicaciones de vehículos sin asistencia y mantengan actualizado el catálogo.
* Una ficha con cuota ajustable y simulador precargado convertirá más exploraciones en simulaciones, tanto en web como en móvil.
* Un resumen de depreciación en la ficha hará que más compradores descubran y abran la proyección completa.
*
* Un botón de siguiente paso bajo la respuesta del asistente convertirá las dudas resueltas en avance del recorrido de financiamiento.
* Un perfil completo reduce el esfuerzo de la pre-evaluación y, por tanto, su abandono.

### 8.1.5. Experiment Cards

| Question | ¿Aumentará la cantidad de clientes que guardan una simulación si ven su capacidad máxima de endeudamiento (pre-evaluación) antes de simular? (Web) |
| --- | --- |
| **Why** | Los 3 compradores entrevistados valoran conocer sus opciones de crédito antes de decidir, pero la pre-evaluación exige ingresar ingresos y deudas. Si el cliente no completa ese paso, no llega a simular ni a enviar su solicitud, y la plataforma pierde el recorrido que justifica su propuesta de valor. |
| **What** | Comparar con 10 a 15 clientes, en sesión moderada y con orden alternado, dos recorridos en la web: simular directamente un crédito y generar primero la pre-evaluación (US15), que muestra el score, el Risk Tier y la capacidad máxima de endeudamiento y precarga la cuota máxima en el simulador (US17). Se registra quién completa cada paso, cuánto tarda y qué datos se resisten a ingresar. |
| **Hypothesis** | Se espera que al menos el 50% de los clientes que inician la pre-evaluación completen y guarden una simulación y que el tiempo para llegar a una simulación viable se reduzca en 35% frente al recorrido sin pre-evaluación. |

| Question | ¿Aumentarán los envíos a evaluación de la entidad financiera si el cliente puede comparar cotizaciones multi-banco y enviar la oferta elegida desde el mismo cuadro? (Web) |
| --- | --- |
| **Why** | Los compradores entrevistados dedican tiempo a comparar opciones de financiamiento y piden información crediticia. El comparador y simulador multi-banco (US-19) existe, pero el cliente debe volver a simular para enviar la oferta, lo que puede cortar el recorrido antes de la evaluación oficial. |
| **What** | Comparar con 15 a 20 clientes, en sesión moderada, la versión actual del cuadro multi-banco con una versión que permite guardar y enviar a evaluación la oferta elegida desde el mismo cuadro, y medir la proporción de participantes que envía su simulación y el tiempo hasta hacerlo. |
| **Hypothesis** | Se espera que al menos el 30% de las simulaciones guardadas se envíen a evaluación de una entidad financiera con la versión nueva y que la proporción de clientes que envían su simulación aumente en 25% frente a la versión actual. |

| Question | ¿Están las concesionarias dispuestas a pagar una membresía mensual y a iniciar un piloto con la propuesta actual? (Web) |
| --- | --- |
| **Why** | La sostenibilidad del negocio (retención ≥ 80% y churn < 5%) depende de que las concesionarias paguen. Las entrevistas validaron el problema de rotación y exposición del inventario, pero no la disposición de pago, y Stripe, los planes y la selección de membresía (US-03) ya existen en el producto. |
| **What** | Agregar un botón "Solicitar demo" con formulario breve en la sección de planes de la Landing Page (*fake door*) con dos o tres niveles de precio, y realizar entrevistas de 20 minutos con 6 concesionarias (3 de nuevos y 3 de usados) para probar los precios y ofrecer un piloto de 30 días. |
| **Hypothesis** | Se espera que al menos el 50% de las concesionarias entrevistadas acepten un piloto de 30 días y que una de cada tres deje una solicitud de demo o contratación tras ver el precio. |

| Question | ¿Actuarán las concesionarias sobre las estadísticas por vehículo y los datos de contacto de los clientes que simularon, ajustando precios y contactándolos? (Web) |
| --- | --- |
| **Why** | Las concesionarias de usados buscan rotar su inventario y las de nuevos reducir su costo de prospección. El panel de métricas de la concesionaria (US-11) y los datos de contacto de prospectos son el principal beneficio de la membresía, pero no sabemos si generan acciones. |
| **What** | Entregar durante 3 semanas a 4 a 6 concesionarias, con un resumen semanal por correo armado por el equipo, las vistas y simulaciones por vehículo y los clientes que simularon sobre sus unidades. Al final se registra cuántas ajustaron un precio, contactaron a un cliente o marcaron un vehículo como vendido. |
| **Hypothesis** | Se espera que al menos el 70% de las concesionarias participantes actúen sobre al menos un vehiculo cada semana y que el número de simulaciones por vehículo publicado aumente en 20% frente a la semana previa al piloto. |

| Question | ¿Podrán las concesionarias gestionar autónomamente sus vehículos publicados (publicar, consultar, editar y eliminar) desde el panel web? (Web) |
| --- | --- |
| **Why** | Las concesionarias necesitan mantener actualizado su inventario para ofrecer vehículos disponibles a los clientes. SmartFinance Drive contempla las operaciones de publicación (US-13), consulta del inventario (US-11), edición (US-14) y eliminación (US-15), pero aún no se ha validado si los concesionarios pueden completar estas tareas de forma autónoma, sencilla y sin errores. Una experiencia poco intuitiva podría dificultar la actualización del catálogo y provocar que los clientes encuentren información desactualizada. |
| **What** | Realizar una prueba de usabilidad moderada con entre 6 y 8 concesionarias. Cada participante deberá publicar un vehículo, consultar sus vehículos publicados, modificar el precio de uno de ellos y eliminar un vehículo propio. Se registrará si cada tarea se completa correctamente y sin asistencia, el tiempo empleado y los errores cometidos durante cada operación. |
| **Hypothesis** | Se espera que al menos el 80% de las tareas asignadas se completen correctamente y sin asistencia del moderador, y que al menos el 70% de las concesionarias participantes complete las cuatro operaciones del flujo de gestión de inventario. |

| Question | ¿Iniciarán más compradores una simulación si la ficha del vehículo les permite ajustar el plazo y la cuota inicial y el simulador se abre con esos valores ya cargados, en web y móvil? (Web y Mobile) |
| --- | --- |
| **Why** | La ficha muestra hoy una cuota estimada con valores fijos (48 meses, 10% de enganche y 8.9% anual) y no tiene un acceso directo al simulador: para simular, el comprador debe salir de la ficha y volver a elegir el vehículo, el plazo y la cuota inicial. En el móvil, donde se asume que el comprador explora antes de visitar la concesionaria, esa repetición puede cortar el recorrido antes de iniciar la simulación. |
| **What** | Comparar con 12 a 16 compradores, en sesión moderada y con orden alternado (la mitad en web y la mitad en móvil), la ficha actual con cuota fija frente a una ficha con selectores de plazo y cuota inicial que recalcula la cuota al instante y un botón "Simular con estos valores" que abre el simulador con el vehículo y esos valores ya cargados. La tarea es encontrar un vehículo dentro de un presupuesto y averiguar cuánto pagaría al mes. Se registran las fichas vistas, los ajustes de plazo y cuota inicial, el clic en "Simular" y el tiempo hasta iniciar la simulación. |
| **Hypothesis** | Se espera que al menos el 40% de las sesiones que ven la ficha inicien una simulación con la versión nueva y que la proporción de sesiones que inician una simulación aumente en 20% frente a la ficha actual. |

| Question | ¿Abrirán más compradores la proyección de depreciación si la ficha muestra un resumen de cuánto valor pierde el vehículo con un enlace a la proyección completa? (Web) |
| --- | --- |
| **Why** | La proyección de depreciación (gráfico por año, tabla e historial de cálculos) es una función que NeoAuto y Autocosmos no ofrecen, pero hoy solo se llega a ella con un botón al final de las acciones de la ficha o desde el menú lateral, y luego hay que completar un formulario. Un comprador que no la busca no se entera de que existe, y se desconoce si le sirve para decidir, en especial a quien evalúa un vehículo usado. |
| **What** | Comparar con 8 a 10 compradores (la mitad interesados en usados), en sesión moderada y con orden alternado, la ficha actual (botón "Ver Proyección de Depreciación") con una ficha que muestra un resumen del tipo "este vehículo pierde X% de su valor en 3 años" y un enlace "Ver proyección completa" que abre la proyección con el vehículo ya cargado. No se les pide abrir la proyección. Se registra quién la abre y si después inicia una simulación. |
| **Hypothesis** | Se espera que al menos el 30% de los compradores que ven la ficha abran la proyección de depreciación con la versión nueva y que la proporción de compradores que la abren aumente en 25% frente al acceso actual. |

| Question |  |
| --- | --- |
| **Why** |  |
| **What** |  |
| **Hypothesis** |  |

| Question | ¿Avanzarán más compradores a la pre-evaluación o a la simulación si el asistente IA ofrece un botón de siguiente paso bajo su respuesta? (Web) |
| --- | --- |
| **Why** | El asistente responde dudas frecuentes sobre cuota inicial, seguro de desgravamen, pagos anticipados y requisitos, y devuelve una recomendación con la cuota máxima estimada y una categoría de vehículo. Sin embargo, la respuesta termina ahí: el comprador debe buscar por su cuenta el siguiente paso, y no se sabe si lo hace o si abandona con la duda resuelta pero sin una acción. |
| **What** | Comparar con 10 a 12 compradores, en sesión moderada y con orden alternado, el asistente actual con una versión que añade bajo cada respuesta un botón "Hacer mi pre-evaluación" o "Simular" y una valoración de utilidad. La tarea es resolver sus dudas sobre el crédito antes de decidir. Se registra si formulan preguntas sugeridas o libres, si después abren la pre-evaluación o el simulador en la misma sesión y qué tan útil les pareció la respuesta (1 a 5). Los textos de las consultas no se almacenan en la analítica. |
| **Hypothesis** | Se espera que al menos el 50% de las sesiones con una consulta al asistente continúen hacia la pre-evaluación o la simulación con la versión nueva y que esa proporción aumente en 25% frente al asistente actual. |

| Question | ¿Terminarán más compradores la pre-evaluación, y más rápido, si ya tienen su perfil completo (DNI e ingresos) que se precarga en web y móvil? (Web y Mobile) |
| --- | --- |
| **Why** | El perfil del comprador existe en web y móvil y guarda DNI e ingreso mensual, y la pre-evaluación precarga esos datos cuando existen. Como el ingreso es el dato que más desconfianza genera (Experimento 1), conviene saber si pedirlo una sola vez en el perfil reduce el esfuerzo y el abandono frente a pedirlo dentro de la pre-evaluación. |
| **What** | Comparar con 12 a 16 compradores, en sesión moderada y con orden alternado, la pre-evaluación con perfil vacío (el comprador escribe DNI e ingresos) frente a la pre-evaluación con el perfil ya completado previamente, la mitad en web y la mitad en móvil. Se registra quién completa la pre-evaluación, cuánto tarda y qué campos corrige. |
| **Hypothesis** | Se espera que al menos el 70% de los compradores con perfil completo terminen la pre-evaluación y que el tiempo para completarla se reduzca en 30% frente al recorrido con perfil vacío. |

## 8.2. Experiment Design

### 8.2.1. Hypotheses

| Atributo | Detalle de la Hipótesis: Experimento 1 (Pre-evaluación previa a la simulación) |
| --- | --- |
| **Question** | ¿Aumentará la cantidad de clientes que guardan una simulación si ven su capacidad máxima de endeudamiento (pre-evaluación) antes de simular? |
| **Belief** | Creemos que mostrar al cliente su score, su Risk Tier y su capacidad máxima de endeudamiento, y precargar la cuota máxima en el simulador, reducirá la incertidumbre sobre qué crédito puede obtener y evitará que abandone antes de completar una simulación viable. |
| **Hypothesis** | Al menos el 50% de los clientes que inician la pre-evaluación completarán y guardarán una simulación. Como métrica secundaria, el tiempo necesario para llegar a una simulación viable se reducirá en 35% frente al recorrido sin pre-evaluación. |
| **Null Hypothesis** | Menos del 50% de los clientes que inician la pre-evaluación completarán y guardarán una simulación, o el tiempo para llegar a una simulación viable no se reducirá frente al recorrido sin pre-evaluación, ya sea porque el cliente abandona al tener que ingresar sus ingresos y deudas o porque el paso adicional no aporta valor. |

| Atributo | Detalle de la Hipótesis: Experimento 2 (Envío desde el comparador multi-banco) |
| --- | --- |
| **Question** | ¿Aumentarán los envíos a evaluación de la entidad financiera si el cliente puede comparar cotizaciones multi-banco y enviar la oferta elegida desde el mismo cuadro? |
| **Belief** | Creemos que permitir guardar y enviar a evaluación la oferta elegida directamente desde el cuadro comparativo eliminará la necesidad de volver a simular, y evitará que el cliente abandone el recorrido justo antes de la evaluación oficial. |
| **Hypothesis** | Al menos el 30% de las simulaciones guardadas se enviarán a evaluación de una entidad financiera con la versión nueva del cuadro, y la proporción de clientes que envían su simulación aumentará en 25% frente a la versión actual. |
| **Null Hypothesis** | Menos del 30% de las simulaciones guardadas se enviarán a evaluación con la versión nueva, y la proporción de clientes que envían su simulación no aumentará en 25% respecto de la versión actual del cuadro multi-banco. |

| Atributo | Detalle de la Hipótesis: Experimento 3 (Disposición de pago de la membresía) |
| --- | --- |
| **Question** | ¿Están las concesionarias dispuestas a pagar una membresía mensual y a iniciar un piloto con la propuesta actual? |
| **Belief** | Creemos que las concesionarias de vehículos nuevos y usados, que mostraron problemas de rotación y exposición de su inventario en las entrevistas, pagarán una membresía mensual si perciben que la plataforma les genera visibilidad y clientes interesados. |
| **Hypothesis** | Al menos el 50% de las concesionarias entrevistadas (3 de 6) aceptarán un piloto de 30 días, y una de cada tres dejará una solicitud de demo o contratación tras ver el precio. |
| **Null Hypothesis** | Menos del 50% de las concesionarias entrevistadas (menos de 3 de 6) aceptarán el piloto de 30 días, o menos de una de cada tres dejará una solicitud de demo o contratación tras ver el precio. |

| Atributo | Detalle de la Hipótesis: Experimento 4 (Uso de estadísticas y datos de contacto) |
| --- | --- |
| **Question** | ¿Actuarán las concesionarias sobre las estadísticas por vehículo y los datos de contacto de los clientes que simularon, ajustando precios y contactándolos? |
| **Belief** | Creemos que recibir cada semana las vistas, las simulaciones y los clientes interesados por vehículo permitirá a las concesionarias tomar decisiones concretas (ajustar un precio, contactar a un cliente o marcar un vehículo como vendido) para rotar su inventario y reducir su costo de prospección. |
| **Hypothesis** | Al menos el 70% de las concesionarias participantes actuarán sobre al menos un vehículo cada semana, y el número de simulaciones por vehículo publicado aumentará en 20% frente a la semana previa al piloto. |
| **Null Hypothesis** | Menos del 70% de las concesionarias participantes actuarán sobre al menos un vehículo cada semana, o el número de simulaciones por vehículo publicado no aumentará en 20% respecto de la semana previa al piloto. |

| Atributo | Detalle de la Hipótesis: Experimento 5 (Gestión autónoma del inventario de vehículos) |
| --- | --- |
| **Question** | ¿Podrán las concesionarias gestionar autónomamente sus vehículos publicados (publicar, consultar, editar y eliminar) desde el panel web? |
| **Belief** | Creemos que un panel web claro y consistente permitirá a las concesionarias administrar sus publicaciones sin depender del soporte del equipo de SmartFinance Drive, manteniendo actualizado el catálogo para los clientes. |
| **Hypothesis** | Al menos el 80% de las tareas asignadas se completarán correctamente y sin asistencia del moderador, y al menos el 70% de las concesionarias participantes completará las cuatro operaciones del flujo de gestión de inventario. |
| **Null Hypothesis** | Menos del 80% de las tareas asignadas se completarán correctamente y sin asistencia, o menos del 70% de las concesionarias participantes completará las cuatro operaciones de gestión de inventario. |

| Atributo | Detalle de la Hipótesis: Experimento 6 (Ficha con cuota ajustable, web y móvil) |
| --- | --- |
| **Question** | ¿Iniciarán más compradores una simulación si la ficha del vehículo les permite ajustar el plazo y la cuota inicial y el simulador se abre con esos valores ya cargados, en web y móvil? |
| **Belief** | Creemos que ver al instante la cuota según el plazo y la cuota inicial elegidos, y pasar al simulador sin volver a cargar el vehículo ni los valores, elimina la repetición que hoy corta el recorrido y convence al comprador de simular, sin importar si explora desde la computadora o desde el smartphone. |
| **Hypothesis** | Al menos el 40% de las sesiones que ven la ficha de un vehículo iniciarán una simulación con la versión nueva, y la proporción de sesiones que inician una simulación aumentará en 20% frente a la ficha actual. |
| **Null Hypothesis** | Menos del 40% de las sesiones que ven la ficha iniciarán una simulación con la versión nueva, o la proporción de sesiones que inician una simulación no aumentará en 20% respecto de la ficha actual, ya sea porque la cuota ajustable no motiva a simular o porque el recorrido móvil tiene más fricción. |

| Atributo | Detalle de la Hipótesis: Experimento 7 (Resumen de depreciación en la ficha) |
| --- | --- |
| **Question** | ¿Abrirán más compradores la proyección de depreciación si la ficha muestra un resumen de cuánto valor pierde el vehículo con un enlace a la proyección completa? |
| **Belief** | Creemos que mostrar en la propia ficha cuánto valor perderá el vehículo hará visible una función que hoy queda al final de las acciones y despertará el interés del comprador por revisar la proyección completa antes de decidir. |
| **Hypothesis** | Al menos el 30% de los compradores que ven la ficha abrirán la proyección de depreciación con la versión nueva, y la proporción de compradores que la abren aumentará en 25% frente al acceso actual. |
| **Null Hypothesis** | Menos del 30% de los compradores que ven la ficha abrirán la proyección con la versión nueva, o la proporción de compradores que la abren no aumentará en 25% respecto del acceso actual, ya sea porque el resumen no despierta interés o porque el comprador no considera la depreciación al decidir. |

| Atributo | Detalle de la Hipótesis: Experimento 8 |
| --- | --- |
| **Question** |  |
| **Belief** |  |
| **Hypothesis** |  |
| **Null Hypothesis** |  |

| Atributo | Detalle de la Hipótesis: Experimento 9 (Siguiente paso desde el asistente IA) |
| --- | --- |
| **Question** | ¿Avanzarán más compradores a la pre-evaluación o a la simulación si el asistente IA ofrece un botón de siguiente paso bajo su respuesta? |
| **Belief** | Creemos que, una vez resuelta la duda, ofrecer un botón que lleve directamente a la pre-evaluación o al simulador evita que el comprador abandone la conversación sin actuar y lo anima a dar el siguiente paso del recorrido de financiamiento. |
| **Hypothesis** | Al menos el 50% de las sesiones con una consulta al asistente continuarán hacia la pre-evaluación o la simulación con la versión nueva, y esa proporción aumentará en 25% frente al asistente actual. |
| **Null Hypothesis** | Menos del 50% de las sesiones con consulta continuarán hacia la pre-evaluación o la simulación con la versión nueva, o esa proporción no aumentará en 25% respecto del asistente actual, ya sea porque las respuestas no resuelven la duda o porque el botón no se percibe como un paso útil. |

| Atributo | Detalle de la Hipótesis: Experimento 10 (Perfil completo y precarga de la pre-evaluación) |
| --- | --- |
| **Question** | ¿Terminarán más compradores la pre-evaluación, y más rápido, si ya tienen su perfil completo (DNI e ingresos) que se precarga en web y móvil? |
| **Belief** | Creemos que pedir el DNI y los ingresos una sola vez en el perfil, y precargarlos después en la pre-evaluación, reduce el esfuerzo y la desconfianza del comprador y evita que abandone el formulario. |
| **Hypothesis** | Al menos el 70% de los compradores con perfil completo terminarán la pre-evaluación, y el tiempo para completarla se reducirá en 30% frente al recorrido con perfil vacío. |
| **Null Hypothesis** | Menos del 70% de los compradores con perfil completo terminarán la pre-evaluación, o el tiempo para completarla no se reducirá en 30% frente al recorrido con perfil vacío, ya sea porque el comprador no completa su perfil o porque la precarga no simplifica el formulario. |

### 8.2.2. Domain Business Metrics

Para evitar que las decisiones sobre SmartFinance Drive se fundamenten en métricas irrelevantes o de vanidad, cada hipótesis de 8.2.1 se vincula con una métrica primaria (P) y, cuando corresponde, una secundaria (S), que miden decisiones concretas del cliente o de la concesionaria (guardar, enviar, aceptar, actuar o responder). Las métricas aquí definidas constituyen los únicos indicadores autorizados para evaluar las condiciones de las *Experiment Cards*.

| Exp. | Nombre de la Métrica | Descripción y Justificación | Fórmula de Cálculo | Técnica de Recolección | Meta Deseada |
| --- | --- | --- | --- | --- | --- |
| **1 (P)** | **Tasa de Guardado de Simulación tras Pre-evaluación** | Mide cuántos clientes que inician la pre-evaluación logran completar el recorrido y guardar una simulación. Refleja si pedir ingresos y deudas genera abandono o confianza. | `(Clientes que guardan una simulación / Clientes que inician la pre-evaluación) * 100` | Eventos de inicio de pre-evaluación y de simulación guardada registrados en la web y consolidados desde la base de datos; observación moderada de las sesiones. | **≥ 50.0%** |
| **1 (S)** | **Tiempo hasta Simulación Viable** | Mide la rapidez con la que el cliente llega a una simulación guardada. Es la línea base que hoy no existe y sustenta la reducción de 35%. | `Promedio de (marca de tiempo de simulación guardada − marca de tiempo de inicio del recorrido)`; reducción = `((T_sin − T_con) / T_sin) * 100` | Marcas de tiempo por sesión moderada, comparando el recorrido directo con el recorrido con pre-evaluación (orden alternado). | **Reducción ≥ 35.0%** |
| **2 (P)** | **Tasa de Envío a Evaluación** | Representa el avance real hacia la evaluación oficial de la entidad financiera. Indica si el cuadro multi-banco convierte la comparación en una acción. | `(Simulaciones enviadas a evaluación / Simulaciones guardadas) * 100` | Registros en la base de datos de simulaciones guardadas y de solicitudes enviadas a la entidad financiera, por versión (actual vs. nueva). | **≥ 30.0%** |
| **2 (S)** | **Variación de Clientes que Envían su Simulación** | Compara la proporción de clientes que envían su simulación con la versión nueva frente a la versión actual del cuadro. | `((P_nueva − P_actual) / P_actual) * 100`, donde P es la proporción de participantes que envían | Observación moderada con 15 a 20 clientes, registrando quién envía y en cuánto tiempo, para cada versión. | **≥ +25.0%** |
| **3 (P)** | **Tasa de Aceptación del Piloto** | Valida la disposición de pago de las concesionarias, principal supuesto de sostenibilidad del negocio B2B. | `(Concesionarias que aceptan el piloto de 30 días / Concesionarias entrevistadas) * 100` | Registro estructurado de las 6 entrevistas de 20 minutos (3 de nuevos y 3 de usados), con el resultado de cada oferta de piloto. | **≥ 50.0% (3 de 6)** |
| **3 (S)** | **Tasa de Solicitud de Demo o Contratación** | Mide la intención de compra tras ver el precio, mediante el *fake door* de la Landing Page y las entrevistas. | `(Solicitudes de demo o contratación / Concesionarias que vieron el precio) * 100` | Envíos del formulario "Solicitar demo" en la sección de planes de la Landing Page y registro de las entrevistas. | **≥ 33.0% (1 de cada 3)** |
| **4 (P)** | **Tasa de Acción Semanal de la Concesionaria** | Mide si las estadísticas y los datos de contacto generan acciones (ajustar precio, contactar cliente o marcar vendido), que es el valor principal de la membresía. | `(Concesionarias con al menos una acción sobre un vehículo en la semana / Concesionarias participantes) * 100` | Registro semanal de acciones en la base de datos (cambio de precio, contacto, marcado como vendido) y verificación en el cierre de la tercera semana. | **≥ 70.0%** |
| **4 (S)** | **Variación de Simulaciones por Vehículo Publicado** | Mide si las acciones de la concesionaria se traducen en mayor interés del cliente en sus unidades. | `((Simulaciones por vehículo en semana de piloto − Simulaciones por vehículo en semana previa) / Simulaciones por vehículo en semana previa) * 100` | Conteo de simulaciones por vehículo desde el panel de métricas de la concesionaria (US-11), comparando la semana previa con cada semana del piloto. | **≥ +20.0%** |
| **5 (P)** | **Tasa de Tareas Completadas sin Asistencia** | Mide la proporción de operaciones de inventario que las concesionarias completan correctamente sin intervención del moderador. | `(Tareas completadas correctamente y sin asistencia / Total de tareas asignadas) * 100` | Lista de verificación completada durante las sesiones moderadas; se registra el resultado de las cuatro tareas de cada participante. | **≥ 80.0%** |
| **5 (S)** | **Tasa de Concesionarias que Completan el Flujo Completo** | Mide qué proporción de participantes logra publicar, consultar, editar y eliminar un vehículo sin asistencia. | `(Concesionarias que completan las cuatro tareas / Total de concesionarias participantes) * 100` | Registro de resultados por participante en las sesiones de usabilidad moderadas. | **≥ 70.0%** |
| **6 (P)** | **Tasa de Ficha a Simulación** | Mide qué proporción de las sesiones que ven la ficha de un vehículo inicia una simulación. Es la conversión central del catálogo y no existe línea base. | `(Sesiones con ficha vista y simulación iniciada / Sesiones con ficha vista) * 100`, calculada por versión (actual vs. nueva) y por plataforma | Eventos `vehicle_detail_viewed` y `simulation_started` registrados en web y móvil y consolidados desde la base de datos; observación moderada. | **≥ 40.0%** |
| **6 (S)** | **Variación de Clientes que Simulan desde la Ficha** | Compara la proporción de sesiones que inician una simulación con la ficha nueva frente a la ficha actual. | `((P_nueva − P_actual) / P_actual) * 100`, donde P es la Tasa de Ficha a Simulación de cada versión | Observación moderada con 12 a 16 compradores (web y móvil), registrando quién simula y en cuánto tiempo, para cada versión. | **≥ +20.0%** |
| **7 (P)** | **Tasa de Apertura de la Proyección de Depreciación** | Mide si el comprador encuentra y abre la proyección desde la ficha, condición previa para que aporte valor. | `(Sesiones con proyección abierta desde la ficha / Sesiones con ficha vista) * 100`, calculada por versión (actual vs. nueva) | Eventos `depreciation_opened` (con `origin` = `detail_summary` o `detail_button`) y `vehicle_detail_viewed` en la web; observación moderada. | **≥ 30.0%** |
| **7 (S)** | **Variación de Compradores que Abren la Proyección** | Compara la proporción de compradores que abren la proyección con la ficha nueva frente al acceso actual. | `((P_nueva − P_actual) / P_actual) * 100`, donde P es la Tasa de Apertura de cada versión | Observación moderada con 8 a 10 compradores, registrando quién abre la proyección, para cada versión. | **≥ +25.0%** |
| **8 (P)** |  |  |  |
| **8 (S)** |  |  |  |
| **9 (P)** | **Tasa de Continuación tras Consulta IA** | Mide si la consulta al asistente conduce a una acción del recorrido de financiamiento. | `(Sesiones con consulta y avance a pre-evaluación o simulación / Sesiones con consulta al asistente) * 100`, por versión (actual vs. nueva) | Eventos `ai_consultation_sent` y `ai_next_step_clicked`, más `preeval_started` o `simulation_started` en la misma sesión; observación moderada. | **≥ 50.0%** |
| **9 (S)** | **Variación de Sesiones que Continúan tras la Consulta** | Compara la proporción de sesiones que continúan con el asistente nuevo frente al asistente actual. | `((P_nueva − P_actual) / P_actual) * 100`, donde P es la Tasa de Continuación de cada versión | Observación moderada con 10 a 12 compradores, registrando quién continúa, para cada versión. | **≥ +25.0%** |
| **10 (P)** | **Tasa de Pre-evaluación Completada con Perfil Completo** | Mide si la precarga desde el perfil evita que el comprador abandone el formulario. | `(Pre-evaluaciones completadas con datos precargados / Pre-evaluaciones iniciadas con datos precargados) * 100` | Eventos `preeval_started` (con `prefilled = true`) y `preeval_completed`, comparados con el grupo de control (perfil vacío). | **≥ 70.0%** |
| **10 (S)** | **Reducción del Tiempo de Pre-evaluación** | Cuantifica el esfuerzo ahorrado gracias a la precarga. | `((T_vacío − T_completo) / T_vacío) * 100`, con T = promedio de `elapsed_seconds` en `preeval_completed` | Marcas de tiempo por sesión moderada, con orden alternado y segmentación por plataforma. | **Reducción ≥ 30.0%** |

### 8.2.3. Measures

Las variables cuantitativas empleadas para contrastar las hipótesis corresponden a los datos crudos recolectados en las sesiones moderadas, los pilotos y las entrevistas:

* **Clientes que inician la pre-evaluación, clientes que guardan una simulación y tiempo hasta la simulación guardada (con y sin pre-evaluación):** Datos base para la Tasa de Guardado de Simulación y la reducción del tiempo hasta una simulación viable.
* **Simulaciones guardadas, simulaciones enviadas a evaluación y participantes que envían, por versión del cuadro multi-banco:** Datos utilizados para calcular la Tasa de Envío a Evaluación y su variación frente a la versión actual.
* **Concesionarias entrevistadas, que aceptan el piloto y que dejan solicitud de demo tras ver el precio:** Datos para la Tasa de Aceptación del Piloto y la Tasa de Solicitud de Demo o Contratación.
* **Acciones semanales por concesionaria (ajuste de precio, contacto, vehículo vendido) y simulaciones por vehículo publicado:** Datos para la Tasa de Acción Semanal y la variación de simulaciones por vehículo.
* **Tareas de publicación, consulta, edición y eliminación completadas, asistencia requerida, errores y tiempos por tarea:** Datos para la Tasa de Tareas Completadas sin Asistencia y la Tasa de Concesionarias que Completan el Flujo Completo.
* **Sesiones con ficha vista, sesiones con simulación iniciada, versión de la ficha (actual o nueva) y plataforma de origen (web o móvil):** Datos para la Tasa de Ficha a Simulación y su variación frente a la ficha actual.
* **Sesiones con ficha vista y sesiones con proyección de depreciación abierta, por versión de la ficha (actual o nueva):** Datos para la Tasa de Apertura de la Proyección y su variación frente al acceso actual.
*
* **Sesiones con consulta al asistente y avances a pre-evaluación o simulación, por versión del asistente (actual o nueva):** Datos para la Tasa de Continuación tras Consulta IA y su variación frente al asistente actual.
* **Pre-evaluaciones iniciadas y completadas con y sin datos precargados, y tiempo de completado por grupo:** Datos para la Tasa de Pre-evaluación Completada con Perfil Completo y la reducción del tiempo.

### 8.2.4. Conditions

* **Condición Experimental (Grupo Expuesto):** Segmento de clientes y concesionarias que usa las funcionalidades nuevas de SmartFinance Drive: la pre-evaluación previa a la simulación con cuota máxima precargada, el envío a evaluación desde el cuadro multi-banco, el piloto de membresía con el botón "Solicitar demo", y el resumen semanal de estadísticas por vehículo. Para el experimento 5, concesionarias que realizan las cuatro tareas de gestión de inventario desde el panel web: publicar un vehículo (US-13), consultar sus vehículos publicados (US-11), editar el precio de un vehículo propio (US-14) y eliminar un vehículo propio (US-15). Para el experimento 6, compradores que usan la ficha con selectores de plazo y cuota inicial y el botón "Simular con estos valores", en web o en móvil. Para el experimento 7, compradores que ven la ficha con el resumen de depreciación y el enlace a la proyección completa. Para el experimento 9, compradores que consultan al asistente IA con el botón de siguiente paso y la valoración de utilidad. Para el experimento 10, compradores cuyo perfil ya tiene DNI e ingresos completos antes de la pre-evaluación. Para los experimentos 1 a 4, se mantienen las condiciones experimentales descritas en sus respectivas hipótesis.
* **Condición de Control (Grupo Base):** Segmento que usa la versión actual de la plataforma, en la que el cliente simula directamente sin pre-evaluación, debe volver a simular para enviar su oferta desde el cuadro multi-banco, la concesionaria opera sin resumen de estadísticas (línea base de la semana previa) y no existe un piloto de membresía. Para el experimento 6, el grupo de control usa la ficha actual con cuota fija y sin acceso directo al simulador; para el experimento 7, la ficha actual con el botón "Ver Proyección de Depreciación"; para el experimento 9, el asistente actual sin botón de siguiente paso; y para el experimento 10, el comprador con perfil vacío que escribe sus datos dentro de la pre-evaluación. En los experimentos 3 y 5, que son pruebas de validación sin control paralelo, el resultado se compara contra el umbral definido en sus respectivas hipótesis.

### 8.2.5. Scale Calculations and Decisions

Para controlar el azar en la evaluación de los experimentos, se establecen los siguientes parámetros:

* **Nivel de Significación (α):** **5%**, para limitar los falsos positivos (error Tipo I).
* **Potencia Estadística (1 − β):** **80%**, para limitar los falsos negativos (error Tipo II).
* **Efecto Mínimo Detectable (MDE):** **10 puntos porcentuales** sobre la línea base. Dado que las muestras son pequeñas (6 a 20 participantes), los experimentos se consideran exploratorios y la decisión de escalar se basa en los umbrales de la matriz, no en pruebas de significancia.

| Factor | Scale Calculation y Decision (Métricas e Hipótesis) | 1. Desfavorable (Sin cambios) | 2. Aceptable (Progreso mínimo) | 3. Ideal (Meta del experimento) | 4. Excelente (Decisión: Escalar) |
| --- | --- | --- | --- | --- | --- |
| **Experimento 1: Pre-evaluación previa a la simulación** | Creemos que mostrar la capacidad máxima de endeudamiento antes de simular reducirá el abandono. Sabremos que esto es cierto cuando el 50% de quienes inician la pre-evaluación guarden una simulación. | Menos del 30%. | Entre 30% y 49%. | **50%.** | Más del 65%. (X) |
| **Experimento 2: Envío desde el comparador multi-banco** | Creemos que enviar la oferta elegida desde el mismo cuadro aumentará los envíos a evaluación. Sabremos que esto es cierto cuando el 30% de las simulaciones guardadas se envíen. | Menos del 15%. | Entre 15% y 29%. | **30%.** | Más del 40%. (X) |
| **Experimento 3: Disposición de pago de la membresía** | Creemos que las concesionarias pagarán por la membresía si perciben visibilidad y clientes interesados. Sabremos que esto es cierto cuando el 50% acepte el piloto de 30 días. | Menos de 2 de 6 (< 33%). | 2 de 6 (33%). | **3 de 6 (50%).** | 4 o más de 6 (≥ 67%). (X) |
| **Experimento 4: Uso de estadísticas y datos de contacto** | Creemos que el resumen semanal llevará a las concesionarias a actuar sobre sus vehículos. Sabremos que esto es cierto cuando el 70% actúe cada semana. | Menos del 40%. | Entre 40% y 69%. | **70%.** | Más del 85%. (X) |
| **Experimento 5: Gestión autónoma del inventario de vehículos** | Creemos que las concesionarias podrán administrar sus publicaciones sin asistencia. Sabremos que esto es cierto cuando al menos el 80% de las tareas se complete correctamente y sin ayuda. | Menos del 60%. | Entre 60% y 79%. | **80%.** | Más del 90%. (X) |
| **Experimento 6: Ficha con cuota ajustable (web y móvil)** | Creemos que la cuota ajustable y el simulador precargado convertirán la exploración en simulaciones. Sabremos que esto es cierto cuando el 40% de las sesiones con ficha vista inicien una simulación con la versión nueva. | Menos del 20%. | Entre 20% y 39%. | **40%.** | Más del 55%. (X) |
| **Experimento 7: Resumen de depreciación en la ficha** | Creemos que el resumen en la ficha hará visible la proyección de depreciación. Sabremos que esto es cierto cuando el 30% de quienes ven la ficha abran la proyección. | Menos del 15%. | Entre 15% y 29%. | **30%.** | Más del 45%. (X) |
| **Experimento 8** |  |  |  |  |  |
| **Experimento 9: Siguiente paso desde el asistente IA** | Creemos que el botón de siguiente paso impulsará el avance del comprador. Sabremos que esto es cierto cuando el 50% de las sesiones con consulta continúen a la pre-evaluación o la simulación. | Menos del 30%. | Entre 30% y 49%. | **50%.** | Más del 65%. (X) |
| **Experimento 10: Perfil completo y precarga** | Creemos que la precarga desde el perfil reduce el abandono de la pre-evaluación. Sabremos que esto es cierto cuando el 70% de quienes tienen perfil completo terminen la pre-evaluación. | Menos del 50%. | Entre 50% y 69%. | **70%.** | Más del 85%. (X) |

### 8.2.6. Methods Selection

| Herramienta | Precio | Capacidad de Análisis | Sencillez | Ventajas para SmartFinance Drive |
| --- | --- | --- | --- | --- |
| **Google Lighthouse** | Acceso gratuito. | Auditorías automatizadas de rendimiento, accesibilidad y buenas prácticas de la versión web. | Ejecución sencilla desde Chrome DevTools. | Verifica que la pre-evaluación, el simulador, el cuadro multi-banco, el catálogo y la ficha carguen con rapidez en el celular, para que la lentitud técnica no se confunda con abandono por desconfianza. |
| **Google Analytics 4** | Acceso gratuito. | Rastreo de eventos personalizados y de embudos de conversión en la web. | Nivel de aprendizaje moderado. | Permite medir el recorrido del cliente (catálogo, ficha, pre-evaluación, simulación guardada y envío a evaluación) y calcular la Tasa de Guardado, la Tasa de Envío a Evaluación y la Tasa de Ficha a Simulación. |
| **Registros del backend (base de datos propia)** | Incluido en la infraestructura existente. | Conteo exacto de simulaciones, envíos a evaluación, acciones de concesionarias y registros de cambios en publicaciones. | Consultas directas sin configuración adicional. | Es la fuente más confiable para las métricas de los experimentos 2, 4 y 5, incluidos los registros de publicación, edición y eliminación de vehículos. |

### 8.2.7. Data Analytics: Goals, KPIs and Metrics Selection

Dado que SmartFinance Drive se usa principalmente desde el celular, la calidad técnica de la web es una condición necesaria para que el abandono medido en los experimentos se deba a la propuesta y no a fallas técnicas. Se ejecutó una auditoría con Google Lighthouse en perfil móvil emulado (4G lento) sobre la pantalla pública de inicio de sesión:

* **Ruta bajo evaluación:** `https://smartfinance-drive-webapp.vercel.app/` (Perfil Móvil)
* **Performance (Rendimiento):** 97/100. FCP y LCP de 1.5 s, TBT de 110 ms y CLS de 0.001, dentro del rango óptimo.
* **Accessibility (Accesibilidad):** 88/100. Se detectaron contraste insuficiente y ausencia de un *main landmark*, puntos que se corregirán.
* **Best Practices (Buenas Prácticas):** 100/100. Cumple las verificaciones de seguridad y compatibilidad evaluadas.
* **SEO:** 91/100. Solo se identificó la falta de meta descripción.

### 8.2.8. Web and Mobile Tracking Plan.

Para SmartFinance Drive, el objetivo del plan de seguimiento es medir el comportamiento real de compradores y concesionarias en la aplicación web (Vue.js), la Landing Page y la aplicación móvil, de modo que las diez hipótesis de 8.2.1 se evalúen con datos y no con suposiciones. Hoy solo existen estadísticas por vehículo para la concesionaria; no se mide el recorrido del cliente entre búsqueda, detalle, pre-evaluación, simulación y envío a evaluación (ver 8.1.1). Este plan cubre ese vacío.

El plan se ejecuta en dos etapas, igual que las condiciones de 8.2.4:

1. **Implementación inicial (línea base):** se instrumenta la plataforma *antes* de activar las funcionalidades nuevas, para obtener la línea base (recorrido directo sin pre-evaluación, cuadro multi-banco actual, semana previa al piloto de concesionarias, conversión actual de ficha a simulación en web y móvil, acceso actual a la proyección de depreciación, agendamiento actual de pruebas de manejo y uso actual del asistente IA).
2. **Seguimiento continuo:** se activan las funcionalidades experimentales y se compara contra la línea base con los mismos eventos, las mismas fórmulas y la misma fuente de datos.

**Principios del plan**

- **Una sola definición por métrica.** Cada evento se vincula con una métrica de 8.2.2 (P = primaria, S = secundaria). Si un evento no alimenta ninguna métrica, no se registra (se evitan métricas de vanidad).
- **Doble fuente.** Los eventos de producto se guardan en la base de datos propia (fuente oficial, tabla `experiment_events`) y los eventos de navegación web se espejan en Google Analytics 4. Si ambas fuentes difieren, prevalece la base de datos.
- **Sin datos sensibles en analítica.** Los ingresos, deudas, DNI, RUC y correos **nunca** se envían como parámetros de eventos ni a GA4. Solo se envían categorías derivadas (por ejemplo, `risk_tier` y rango de DTI). El texto de las consultas al asistente IA tampoco se registra, porque el texto libre puede contener datos personales. Esto respeta la Ley N.° 29733 de Protección de Datos Personales y la responsabilidad ética declarada en el Student Outcome 4.
- **Identificadores seudonimizados.** `user_hash` es un hash con sal del `userId`; los eventos de visitantes anónimos usan `anonymous_id` (cookie de primera parte) y solo se activan tras aceptar el aviso de cookies.
- **Variante explícita.** Cada evento de los experimentos con versión de control (1, 2, 6, 7, 9 y 10) lleva `variant` (`control` o `treatment`), asignada por el moderador o por paridad del código de participante, con orden alternado.

**Herramientas**

| Herramienta | Plataforma | Uso en el plan |
|---|---|---|
| Google Analytics 4 | Web y Landing Page | Embudos de navegación, eventos personalizados, DebugView para validar la instrumentación. |
| Tabla `experiment_events` (PostgreSQL en Aiven) | Backend | Fuente oficial de eventos de producto; se llena desde `POST /api/v1/analytics/events` y desde los servicios del backend. |
| Capa `EventTracker` | App móvil | Envía los eventos móviles al mismo endpoint del backend (sin SDK de terceros, para mantener un solo almacén). |
| Brevo | Backend | Registro de envío del resumen semanal (Experimento 4). |
| Google Lighthouse | Web | Verifica que la lentitud técnica no se confunda con abandono (ver 8.2.7). |
| Hoja de verificación de sesiones moderadas | Manual | Registro de tareas, asistencia y errores del Experimento 5, y marcas de tiempo de los experimentos 1, 6, 7, 9 y 10. |

**Estructura común de todo evento**

| Campo | Descripción |
|---|---|
| `event_name` | Nombre en `snake_case` (catálogo siguiente). |
| `occurred_at` | Marca de tiempo UTC. |
| `platform` | `web`, `landing` o `mobile`. |
| `user_hash` / `anonymous_id` | Identificador seudonimizado. |
| `role` | `buyer`, `dealer`, `financial_entity` o `visitor`. |
| `session_id` | Identificador de sesión o de recorrido. |
| `variant` | `control` o `treatment` (cuando aplica). |
| `properties` | Objeto JSON con los parámetros específicos del evento. |

**Catálogo de eventos**

**Experimento 1: Pre-evaluación previa a la simulación**

| Evento | Plataforma | Se dispara cuando | Parámetros | Métrica |
|---|---|---|---|---|
| `journey_started` | web | El comprador abre el simulador o la pre-evaluación desde una ficha de vehículo. | `vehicle_id`, `entry_point` | 1 (S) línea de inicio |
| `preeval_started` | web | El comprador abre el formulario de pre-evaluación. | `vehicle_id`, `prefilled` (bool) | 1 (P) denominador, 10 (P) |
| `preeval_completed` | web | La pre-evaluación devuelve score y capacidad máxima. | `risk_tier`, `dti_bucket` (≤30 / 30–45 / >45), `elapsed_seconds` | 1 (P), 10 (P), 10 (S) |
| `preeval_abandoned` | web | El comprador sale del formulario sin completarlo. | `last_field_touched` (solo nombre del campo) | 1 (P) diagnóstico |
| `simulation_started` | web, mobile | El comprador inicia una simulación. | `vehicle_id`, `prefilled_max_installment` (bool) | 1 (S), 6 (P), 9 (P) |
| `simulation_saved` | web, mobile | El comprador guarda una simulación. | `simulation_id`, `term_months`, `elapsed_seconds` desde `journey_started` | 1 (P) numerador, 1 (S), 2 (P) denominador |

**Experimento 2: Envío desde el comparador multi-banco**

| Evento | Plataforma | Se dispara cuando | Parámetros | Métrica |
|---|---|---|---|---|
| `comparison_viewed` | web | Se muestra el cuadro de cotizaciones multi-banco. | `bank_count`, `simulation_id` | 2 (S) |
| `simulation_submitted` | web | La simulación se envía a evaluación de una entidad financiera. | `simulation_id`, `financial_entity_id`, `origin` (`comparison_table` o `simulation_detail`), `elapsed_seconds` | 2 (P) numerador, 2 (S) |
| `evaluation_result_viewed` | web, mobile | El comprador ve el resultado oficial. | `status` (`approved` o `rejected`) | Seguimiento |

**Experimento 3: Disposición de pago de la membresía**

| Evento | Plataforma | Se dispara cuando | Parámetros | Métrica |
|---|---|---|---|---|
| `pricing_viewed` | landing | La sección de planes entra en el viewport. | `plan_tier_shown` | 3 (S) denominador |
| `demo_requested` | landing | Se envía el formulario "Solicitar demo". | `dealer_type` (`new` o `used`), `plan_tier` (`basic`, `standard`, `premium`) | 3 (S) numerador |
| `pilot_offer_result` | manual | Resultado de cada entrevista de 20 minutos. | `dealer_type`, `accepted` (bool), `price_tested` | 3 (P) |

**Experimento 4: Uso de estadísticas y datos de contacto**

| Evento | Plataforma | Se dispara cuando | Parámetros | Métrica |
|---|---|---|---|---|
| `weekly_summary_sent` | backend | Se envía el resumen semanal por correo. | `dealer_id_hash`, `week_id`, `vehicle_count` | 4 (P) control de entrega |
| `dealer_price_changed` | web | La concesionaria modifica el precio de un vehículo. | `vehicle_id`, `delta_percent` | 4 (P) |
| `dealer_lead_contacted` | web | La concesionaria contacta a un cliente que simuló. | `vehicle_id`, `channel` (`email`, `phone`, `whatsapp`) | 4 (P) |
| `dealer_vehicle_marked_sold` | web | La concesionaria marca un vehículo como vendido. | `vehicle_id`, `days_on_lot` | 4 (P) |
| `vehicle_simulations_count` | backend | Corte semanal por vehículo (agregado). | `vehicle_id`, `week_id`, `simulations` | 4 (S) |

**Experimento 5: Gestión autónoma del inventario**

| Evento | Plataforma | Se dispara cuando | Parámetros | Métrica |
|---|---|---|---|---|
| `inventory_task_started` | web | Se inicia publicar, consultar, editar o eliminar. | `task` (`publish`, `list`, `edit`, `delete`) | 5 (P) |
| `inventory_task_completed` | web | La operación termina correctamente. | `task`, `duration_seconds`, `error_count` | 5 (P), 5 (S) |
| `inventory_task_error` | web | El backend o la validación rechazan la operación. | `task`, `error_code` | 5 (P) diagnóstico |
| `inventory_task_assisted` | manual | El moderador interviene (registro en la hoja de verificación). | `task`, `reason` | 5 (P), 5 (S) |

**Experimento 6: Ficha con cuota ajustable (web y móvil)**

| Evento | Plataforma | Se dispara cuando | Parámetros | Métrica |
|---|---|---|---|---|
| `catalog_searched` | web, mobile | Se aplica una búsqueda, filtro u orden en el catálogo. | `filters_used` (lista de nombres de filtro), `result_count` | 6 (P) diagnóstico |
| `vehicle_detail_viewed` | web, mobile | Se abre la ficha de un vehículo. | `vehicle_id`, `source` (`catalog`, `compare`, `dealer_page`) | 6 (P) denominador, 7 (P), 8 (P) |
| `fee_estimator_adjusted` | web, mobile | El comprador cambia el plazo o la cuota inicial en la ficha (solo versión nueva). | `vehicle_id`, `term_months`, `down_payment_pct` | 6 (P) diagnóstico |
| `simulate_clicked` | web, mobile | El comprador presiona "Simular con estos valores" en la ficha (versión nueva) o "Simular" en el comparador. | `vehicle_id`, `origin` (`detail` o `compare`) | 6 (P) |

**Experimento 7: Resumen de depreciación en la ficha**

| Evento | Plataforma | Se dispara cuando | Parámetros | Métrica |
|---|---|---|---|---|
| `depreciation_summary_viewed` | web | El resumen de depreciación entra en el viewport de la ficha (solo versión nueva). | `vehicle_id` | 7 (P) diagnóstico |
| `depreciation_opened` | web | El comprador abre la proyección. | `vehicle_id`, `origin` (`detail_summary`, `detail_button` o `sidebar`) | 7 (P), 7 (S) |
| `depreciation_calculated` | web | La plataforma genera la proyección. | `vehicle_condition` (`new` o `used`), `horizon_years` | Seguimiento |

**Experimento 8**

| Evento | Plataforma | Se dispara cuando | Parámetros | Métrica |
|---|---|---|---|---|
|  |  |  |  |  |

**Experimento 9: Siguiente paso desde el asistente IA**

| Evento | Plataforma | Se dispara cuando | Parámetros | Métrica |
|---|---|---|---|---|
| `ai_consultation_sent` | web | El comprador envía una pregunta al asistente. | `input_type` (`suggested` o `free`), `message_index` (sin el texto de la pregunta) | 9 (P) denominador |
| `ai_response_received` | web | El asistente devuelve su respuesta. | `has_fee_estimate` (bool), `latency_ms` | 9 (P) diagnóstico |
| `ai_next_step_clicked` | web | El comprador presiona el botón de siguiente paso bajo la respuesta. | `target` (`preevaluation`, `simulation` o `catalog`) | 9 (P) numerador |
| `ai_usefulness_rated` | web | El comprador valora la respuesta (solo versión nueva). | `rating` (1 a 5) | Seguimiento |

**Experimento 10: Perfil completo y precarga**

| Evento | Plataforma | Se dispara cuando | Parámetros | Métrica |
|---|---|---|---|---|
| `profile_completed` | web, mobile | El perfil queda con DNI e ingreso mensual guardados. | `fields_completed_count` (sin los valores), `platform_origin` | 10 (P) segmentación |

Los eventos `preeval_started` y `preeval_completed` del Experimento 1 alimentan también las métricas 10 (P) y 10 (S) mediante el parámetro `prefilled`.

**Eventos transversales móviles (adopción móvil, brecha de 8.1.1)**

| Evento | Plataforma | Se dispara cuando | Parámetros |
|---|---|---|---|
| `app_opened` | mobile | Se abre la aplicación. | `app_version`, `is_returning` |

Los eventos `catalog_searched` y `vehicle_detail_viewed`, antes exclusivos del móvil, pasan a registrarse en ambas plataformas porque alimentan la métrica 6.

**Fórmulas de cálculo desde los eventos**

| Métrica (8.2.2) | Cálculo sobre `experiment_events` |
|---|---|
| 1 (P) Tasa de Guardado tras Pre-evaluación | `COUNT(DISTINCT session_id) con simulation_saved` ÷ `COUNT(DISTINCT session_id) con preeval_started` × 100 |
| 1 (S) Tiempo hasta Simulación Viable | Promedio de `elapsed_seconds` en `simulation_saved`, por `variant`; reducción = (T_control − T_treatment) ÷ T_control × 100 |
| 2 (P) Tasa de Envío a Evaluación | `COUNT(simulation_submitted)` ÷ `COUNT(simulation_saved)` × 100, por versión del cuadro |
| 2 (S) Variación de clientes que envían | (P_nueva − P_actual) ÷ P_actual × 100, con P = participantes que envían ÷ participantes de la sesión |
| 3 (P) Tasa de Aceptación del Piloto | `pilot_offer_result.accepted = true` ÷ concesionarias entrevistadas × 100 |
| 3 (S) Tasa de Solicitud de Demo | `COUNT(demo_requested)` ÷ `COUNT(pricing_viewed)` (concesionarias únicas) × 100 |
| 4 (P) Tasa de Acción Semanal | Concesionarias con ≥1 evento `dealer_*` en la semana ÷ concesionarias participantes × 100 |
| 4 (S) Variación de simulaciones por vehículo | (Sim/veh. semana de piloto − Sim/veh. semana previa) ÷ semana previa × 100 |
| 5 (P) Tareas sin asistencia | Tareas con `inventory_task_completed` y sin `inventory_task_assisted` ÷ tareas asignadas × 100 |
| 5 (S) Flujo completo | Concesionarias con las 4 tareas completadas sin asistencia ÷ participantes × 100 |
| 6 (P) Tasa de Ficha a Simulación | `COUNT(DISTINCT session_id)` con `vehicle_detail_viewed` y `simulation_started` posterior ÷ `COUNT(DISTINCT session_id)` con `vehicle_detail_viewed` × 100, por `variant` y `platform` |
| 6 (S) Variación de clientes que simulan | (P_nueva − P_actual) ÷ P_actual × 100, con P = Tasa de Ficha a Simulación de cada `variant` |
| 7 (P) Tasa de Apertura de la Proyección | `COUNT(DISTINCT session_id)` con `depreciation_opened` (`origin` = `detail_summary` o `detail_button`) ÷ `COUNT(DISTINCT session_id)` con `vehicle_detail_viewed` × 100, por `variant` |
| 7 (S) Variación de compradores que abren la proyección | (P_nueva − P_actual) ÷ P_actual × 100, con P = Tasa de Apertura de cada `variant` |
| 8 (P) |  |
| 8 (S) |  |
| 9 (P) Continuación tras Consulta IA | `COUNT(DISTINCT session_id)` con `ai_consultation_sent` y (`ai_next_step_clicked` con `target` en `preevaluation` o `simulation`, o `preeval_started` o `simulation_started` posterior) ÷ `COUNT(DISTINCT session_id)` con `ai_consultation_sent` × 100, por `variant` |
| 9 (S) Variación de sesiones que continúan | (P_nueva − P_actual) ÷ P_actual × 100, con P = Tasa de Continuación de cada `variant` |
| 10 (P) Pre-evaluación completada con perfil completo | `COUNT(DISTINCT session_id)` con `preeval_completed` y `prefilled = true` ÷ `COUNT(DISTINCT session_id)` con `preeval_started` y `prefilled = true` × 100 |
| 10 (S) Reducción del tiempo de pre-evaluación | (T_control − T_treatment) ÷ T_control × 100, con T = promedio de `elapsed_seconds` en `preeval_completed`, por `variant` |

**Etapa 1: Implementación inicial**

- **Recopilación:** número de usuarios activos, duración de sesión, recorrido búsqueda → detalle → simulación → guardado, y uso actual del cuadro multi-banco (versión de control).
- **Línea base de concesionarias:** simulaciones por vehículo de la semana previa al piloto, tomadas del panel de métricas (US-11).
- **Línea base del comprador:** conversión actual de ficha a simulación por plataforma (web y móvil), aperturas actuales de la proyección de depreciación, consultas ya realizadas al asistente IA, durante las dos semanas previas a la activación de los experimentos 6, 7 y 9. En esta etapa la ficha y el asistente se mantienen en su versión actual (control).
- **Validación de la instrumentación (criterio de salida):** antes de abrir las sesiones con participantes se ejecutan 5 recorridos internos completos y se comprueba en GA4 DebugView y en `experiment_events` que cada evento del catálogo aparece una sola vez, con sus parámetros y sin datos sensibles.

**Etapa 2: Seguimiento continuo**

- **Métricas casi en tiempo real:** consultas sobre `experiment_events` (vista `v_experiment_funnel`) y reportes de GA4.
- **Segmentación:** por rol (comprador, concesionaria de nuevos, concesionaria de usados), por plataforma (web o móvil) y por variante.
- **Retención:** el comprador que vuelve a la app móvil en 7 días (`app_opened` con `is_returning = true`) y la concesionaria que mantiene acciones semanales durante las 3 semanas del piloto.
- **Informes:** un reporte semanal del equipo con las métricas primarias y secundarias, contrastadas con la escala de 8.2.5, y las decisiones (escalar, iterar o descartar) alimentan la toma de decisiones del equipo y la evolución del backlog de experimentos.

**Plan de control de calidad de los datos**

| Riesgo | Control |
|---|---|
| Eventos duplicados por recargas del navegador | Idempotencia por `session_id` + `event_name` + `occurred_at` (segundo) en el backend. |
| Fuga de datos personales | Lista blanca de propiedades en el endpoint; todo campo fuera de la lista se descarta y se registra una advertencia. El texto de las consultas al asistente IA y los valores del perfil nunca se almacenan en la analítica. |
| Muestras pequeñas (6 a 20 participantes) | Los resultados se tratan como exploratorios (ver 8.2.5); se reportan conteos absolutos junto con los porcentajes. |
| Lentitud técnica confundida con abandono | Auditoría Lighthouse antes y durante el experimento (8.2.7). |
| Comparar web y móvil con sesiones de distinta duración o contexto | Se alterna el orden de plataforma entre participantes y se reporta cada plataforma por separado (Experimento 6). |
|  |  |

---

## 8.3. Experimentation

### 8.3.1. To-Be User Stories.

Las To-Be User Stories traducen los diez experimentos de 8.2.1 en funcionalidades concretas y en la instrumentación necesaria para medirlos. Para no colisionar con el Capítulo III (US-01 a US-22), usan el prefijo **UA** (*user stories de aprendizaje*), igual que el proyecto de referencia. Los escenarios usan el mismo formato Dado/Cuando/Entonces del Capítulo III. **Cabe señalar que las User Stories planteadas para los experimentos están dirigidas principalmente a la versión Web de la plataforma (Landing Page y Aplicación Web Vue.js soportadas por el backend RESTful en Spring Boot)**; las excepciones son UA-13 (instrumentación móvil) y las historias UA-15 y UA-21, que cubren tanto la web como la aplicación móvil porque los experimentos 6 y 10 se ejecutan en ambas plataformas.

| Epic ID | Epic | Experimento | Historias |
|---|---|---|---|
| EX01 | Pre-evaluación y simulación guiada | 1 | UA-01, UA-02, UA-03 |
| EX02 | Envío a evaluación desde el comparador multi-banco | 2 | UA-04, UA-05 |
| EX03 | Validación de la membresía B2B | 3 | UA-06 |
| EX04 | Insights accionables para concesionarias | 4 | UA-07, UA-08, UA-09 |
| EX05 | Gestión autónoma del inventario | 5 | UA-10 |
| EX06 | Instrumentación y analítica | 1 a 10 | UA-11, UA-12, UA-13, UA-14 |
| EX07 | Ficha con cuota ajustable (web y móvil) | 6 | UA-15 |
| EX08 | Resumen de depreciación en la ficha | 7 | UA-16 |
| EX09 |  | 8 |  |
| EX10 | Siguiente paso desde el asistente IA | 9 | UA-19, UA-20 |
| EX11 | Perfil del comprador y precarga | 10 | UA-21 |

**UA-01 — Ver la capacidad máxima de endeudamiento antes de simular**

| Campo | Detalle |
|---|---|
| User | Comprador |
| Priority | Alta |
| Epic | EX01 |
| Description | Como Comprador, quiero ver mi score, mi nivel de riesgo y mi capacidad máxima de endeudamiento antes de simular un crédito, para saber qué cuota puedo asumir sin probar varias simulaciones. |
| Acceptance Criteria | **Escenario 1 — Pre-evaluación exitosa.** Dado que el comprador tiene sesión activa y está en la ficha de un vehículo, cuando ingresa sus ingresos mensuales y deudas y solicita la pre-evaluación, entonces la plataforma muestra su score, su Risk Tier y su cuota máxima mensual. <br> **Escenario 2 — Datos inválidos.** Dado que el comprador completa el formulario, cuando ingresa ingresos en cero o valores negativos, entonces la plataforma indica los campos a corregir y no calcula. <br> **Escenario 3 — Transparencia de datos.** Dado que el comprador va a ingresar datos financieros, cuando abre el formulario, entonces ve para qué se usan sus datos y que la decisión final corresponde a la entidad financiera. |

**UA-02 — Precargar la cuota máxima en el simulador**

| Campo | Detalle |
|---|---|
| User | Comprador |
| Priority | Alta |
| Epic | EX01 |
| Description | Como Comprador, quiero que el simulador use mi cuota máxima como punto de partida, para llegar más rápido a una simulación viable. |
| Acceptance Criteria | **Escenario 1 — Precarga.** Dado que el comprador completó la pre-evaluación, cuando abre el simulador de crédito, entonces el campo de cuota máxima aparece precargado y editable. <br> **Escenario 2 — Sin pre-evaluación.** Dado que el comprador no realizó la pre-evaluación, cuando abre el simulador, entonces el flujo funciona como la versión actual (grupo de control). |

**UA-03 — Guardar la simulación y registrar el recorrido**

| Campo | Detalle |
|---|---|
| User | Comprador |
| Priority | Alta |
| Epic | EX01 |
| Description | Como Comprador, quiero guardar mi simulación desde la web o desde la app móvil, para retomarla después y compararla con otras. |
| Acceptance Criteria | **Escenario 1 — Guardado exitoso.** Dado que el comprador calculó una simulación, cuando presiona "Guardar", entonces la plataforma la almacena con la fecha y hora y la muestra en su historial. <br> **Escenario 2 — Medición del recorrido.** Dado que la simulación se guardó, cuando el sistema registra el evento, entonces incluye el tiempo transcurrido desde el inicio del recorrido y la variante, sin datos personales. |

**UA-04 — Enviar a evaluación desde el cuadro multi-banco**

| Campo | Detalle |
|---|---|
| User | Comprador |
| Priority | Alta |
| Epic | EX02 |
| Description | Como Comprador, quiero guardar y enviar a evaluación la oferta que elegí directamente desde el cuadro comparativo, para no volver a simular. |
| Acceptance Criteria | **Escenario 1 — Envío exitoso.** Dado que el comprador compara cotizaciones de varias entidades, cuando selecciona una oferta y presiona "Enviar a evaluación", entonces la plataforma guarda la simulación y crea la solicitud para la entidad elegida. <br> **Escenario 2 — Falla del envío.** Dado que el comprador intenta enviar, cuando ocurre un error de conexión o de validación, entonces la plataforma muestra un mensaje claro y conserva la simulación guardada. <br> **Escenario 3 — Versión de control.** Dado que el comprador está en la versión actual, cuando quiere enviar una oferta, entonces debe volver a simular (flujo base de comparación). |

**UA-05 — Confirmación y estado de la solicitud enviada**

| Campo | Detalle |
|---|---|
| User | Comprador |
| Priority | Media |
| Epic | EX02 |
| Description | Como Comprador, quiero ver una confirmación y el estado de mi solicitud, para saber que la entidad financiera la recibió. |
| Acceptance Criteria | **Escenario 1 — Confirmación.** Dado que el comprador envió su simulación, cuando el envío termina, entonces la plataforma muestra el resumen y la entidad destinataria. <br> **Escenario 2 — Consulta posterior.** Dado que existe una solicitud enviada, cuando el comprador abre su historial, entonces ve el estado actual (pendiente, aprobada o rechazada). |

**UA-06 — Solicitar una demo desde los planes de membresía (Landing Page)**

| Campo | Detalle |
|---|---|
| User | Visitante (concesionaria) |
| Priority | Alta |
| Epic | EX03 |
| Description | Como representante de una concesionaria, quiero solicitar una demo desde la sección de planes, para evaluar el piloto de 30 días antes de contratar. |
| Acceptance Criteria | **Escenario 1 — Solicitud de demo.** Dado que el visitante ve los planes con sus precios, cuando presiona "Solicitar demo" y completa nombre, tipo de concesionaria, correo y plan de interés, entonces la plataforma registra la solicitud y muestra un mensaje de agradecimiento. <br> **Escenario 2 — Datos incompletos.** Dado que el visitante envía el formulario, cuando omite campos obligatorios o usa un correo inválido, entonces la plataforma indica qué corregir. <br> **Escenario 3 — Transparencia.** Dado que el visitante solicita la demo, cuando completa el formulario, entonces se le informa que se trata de un piloto y que aún no se realiza ningún cobro. |

**UA-07 — Recibir un resumen semanal de estadísticas por vehículo**

| Campo | Detalle |
|---|---|
| User | Concesionaria |
| Priority | Alta |
| Epic | EX04 |
| Description | Como Concesionaria, quiero recibir cada semana por correo las vistas, simulaciones y clientes interesados por vehículo, para decidir qué precio ajustar o a quién contactar. |
| Acceptance Criteria | **Escenario 1 — Envío semanal.** Dado que la concesionaria participa en el piloto, cuando se cumple el corte semanal, entonces recibe un correo con vistas, simulaciones y clientes interesados por cada vehículo publicado. <br> **Escenario 2 — Sin actividad.** Dado que un vehículo no tuvo actividad, cuando se arma el resumen, entonces aparece indicado como "sin actividad". <br> **Escenario 3 — Falla del correo.** Dado que el servicio de correo falla, cuando se intenta enviar, entonces el sistema registra el error y permite reenviar. |

**UA-08 — Registrar las acciones de la concesionaria sobre un vehículo**

| Campo | Detalle |
|---|---|
| User | Concesionaria |
| Priority | Alta |
| Epic | EX04 |
| Description | Como Concesionaria, quiero ajustar el precio de un vehículo, contactar a un cliente o marcar un vehículo como vendido desde el panel, para actuar sobre lo que muestran las estadísticas. |
| Acceptance Criteria | **Escenario 1 — Ajuste de precio.** Dado que la concesionaria ve las estadísticas de un vehículo, cuando modifica su precio y guarda, entonces el catálogo se actualiza y la acción queda registrada. <br> **Escenario 2 — Marcar como vendido.** Dado que un vehículo fue vendido, cuando la concesionaria lo marca como vendido, entonces deja de mostrarse en el catálogo público y se registran los días en patio. <br> **Escenario 3 — Datos inválidos.** Dado que la concesionaria edita un precio, cuando ingresa un valor fuera de rango, entonces la plataforma lo rechaza y muestra el error. |

**UA-09 — Contactar a un cliente que simuló sobre un vehículo**

| Campo | Detalle |
|---|---|
| User | Concesionaria |
| Priority | Media |
| Epic | EX04 |
| Description | Como Concesionaria, quiero ver qué clientes simularon un crédito sobre mis vehículos y contactarlos, para convertir ese interés en una visita o prueba de manejo. |
| Acceptance Criteria | **Escenario 1 — Lista de interesados.** Dado que existen simulaciones sobre un vehículo, cuando la concesionaria abre el detalle de estadísticas, entonces ve la lista de clientes que consintieron compartir su contacto. <br> **Escenario 2 — Consentimiento.** Dado que un cliente no autorizó compartir sus datos, cuando se arma la lista, entonces su contacto no se muestra. <br> **Escenario 3 — Contacto.** Dado que la concesionaria ve un cliente interesado, cuando presiona "Contactar", entonces se abre el canal elegido y la acción se registra. |

**UA-10 — Gestionar el inventario con confirmaciones y mensajes claros**

| Campo | Detalle |
|---|---|
| User | Concesionaria |
| Priority | Media |
| Epic | EX05 |
| Description | Como Concesionaria, quiero publicar, consultar, editar y eliminar vehículos con confirmaciones y mensajes de error claros, para completar estas tareas sin pedir ayuda al equipo. |
| Acceptance Criteria | **Escenario 1 — Confirmación de operación.** Dado que la concesionaria completa una operación de inventario, cuando termina, entonces la plataforma muestra un mensaje de éxito visible. <br> **Escenario 2 — Eliminación segura.** Dado que la concesionaria elimina un vehículo, cuando presiona "Eliminar", entonces la plataforma pide confirmación antes de ejecutar la baja. <br> **Escenario 3 — Error comprensible.** Dado que la operación falla por datos inválidos, cuando la plataforma rechaza el cambio, entonces indica el campo y el motivo. |

**UA-11 — Registrar eventos de navegación en la web y la Landing Page**

| Campo | Detalle |
|---|---|
| User | Developer |
| Priority | Alta |
| Epic | EX06 |
| Description | Como Developer, quiero registrar los eventos del catálogo definido en 8.2.8 en la web y la Landing Page, para calcular los embudos de los experimentos. |
| Acceptance Criteria | **Escenario 1 — Evento enviado.** Dado que el usuario aceptó el aviso de cookies, cuando realiza una acción del catálogo, entonces se envía el evento con sus parámetros a GA4 y al backend. <br> **Escenario 2 — Sin consentimiento.** Dado que el usuario no aceptó el aviso, cuando navega, entonces no se envían eventos de visitantes anónimos. <br> **Escenario 3 — Sin datos sensibles.** Dado que el evento incluye parámetros, cuando se envía, entonces no contiene ingresos, deudas, DNI, RUC ni correos, ni el texto de las consultas al asistente IA. |

**UA-12 — Almacenar los eventos del experimento en el backend**

| Campo | Detalle |
|---|---|
| User | Developer |
| Priority | Alta |
| Epic | EX06 |
| Description | Como Developer, quiero un endpoint y una tabla para almacenar los eventos de producto, para disponer de una fuente oficial y consultable de las métricas. |
| Acceptance Criteria | **Escenario 1 — Registro exitoso.** Dado que el cliente envía un evento válido, cuando el backend lo recibe, entonces lo almacena en `experiment_events` y responde 202 Accepted. <br> **Escenario 2 — Evento inválido.** Dado que el evento tiene un nombre fuera del catálogo o propiedades no permitidas, cuando el backend lo valida, entonces responde 400 y no lo almacena. <br> **Escenario 3 — Idempotencia.** Dado que el mismo evento llega dos veces, cuando el backend lo procesa, entonces lo registra una sola vez. |

**UA-13 — Registrar eventos en la aplicación móvil**

| Campo | Detalle |
|---|---|
| User | Developer |
| Priority | Media |
| Epic | EX06 |
| Description | Como Developer, quiero que la aplicación móvil registre los eventos móviles del catálogo, para medir retención y conversión desde la búsqueda móvil hasta el guardado de simulaciones. |
| Acceptance Criteria | **Escenario 1 — Evento móvil.** Dado que el comprador usa la app, cuando abre el catálogo, ve un vehículo, presiona "Simular" o guarda una simulación, entonces la app envía el evento correspondiente al backend. <br> **Escenario 2 — Sin conexión.** Dado que el dispositivo no tiene conexión, cuando ocurre un evento, entonces la app lo guarda localmente y lo envía al recuperar la conexión. |

**UA-14 — Consultar y exportar las métricas del experimento**

| Campo | Detalle |
|---|---|
| User | Developer / Equipo |
| Priority | Media |
| Epic | EX06 |
| Description | Como integrante del equipo, quiero consultar y exportar las métricas de 8.2.2 desde los eventos almacenados, para analizar los resultados y preparar la sesión de shareback. |
| Acceptance Criteria | **Escenario 1 — Consulta del embudo.** Dado que existen eventos almacenados, cuando se ejecuta la consulta del experimento, entonces se obtienen los conteos y porcentajes por variante y por plataforma. <br> **Escenario 2 — Exportación.** Dado que se requiere el análisis, cuando se exporta, entonces se genera un archivo CSV sin identificadores personales. |

**UA-15 — Ajustar plazo y cuota inicial en la ficha y simular con esos valores (web y móvil)**

| Campo | Detalle |
|---|---|
| User | Comprador |
| Priority | Alta |
| Epic | EX07 |
| Description | Como Comprador, quiero ajustar el plazo y la cuota inicial en la ficha del vehículo y pasar al simulador con esos valores ya cargados, para saber cuánto pagaría al mes sin volver a buscar el vehículo ni repetir los datos. |
| Acceptance Criteria | **Escenario 1 — Cuota ajustable.** Dado que el comprador abre la ficha de un vehículo en la web o en la app móvil, cuando cambia el plazo o la cuota inicial, entonces la cuota mensual estimada se recalcula al instante con la aclaración de que es referencial. <br> **Escenario 2 — Simulación en un paso.** Dado que el comprador ajustó los valores, cuando presiona "Simular con estos valores", entonces se abre el simulador con el vehículo, su precio, el plazo y la cuota inicial ya cargados y editables. <br> **Escenario 3 — Versión de control.** Dado que el comprador está en la versión actual, cuando ve la ficha, entonces la cuota se muestra con los valores fijos y no hay acceso directo al simulador (flujo base). <br> **Escenario 4 — Medición.** Dado que el comprador ve la ficha, ajusta y presiona el botón, cuando el sistema registra los eventos, entonces guarda `vehicle_detail_viewed`, `fee_estimator_adjusted`, `simulate_clicked` y `simulation_started` con la plataforma y la variante, sin datos personales. |

**UA-16 — Ver un resumen de depreciación en la ficha con enlace a la proyección completa**

| Campo | Detalle |
|---|---|
| User | Comprador |
| Priority | Media |
| Epic | EX08 |
| Description | Como Comprador, quiero ver en la ficha un resumen de cuánto valor perderá el vehículo y un enlace a la proyección completa, para decidir con más información sin buscar la función en el menú. |
| Acceptance Criteria | **Escenario 1 — Resumen visible.** Dado que el comprador abre la ficha de un vehículo, cuando se muestran las acciones, entonces ve un resumen del tipo "pierde X% de su valor en 3 años" con la aclaración de que es una estimación. <br> **Escenario 2 — Enlace a la proyección.** Dado que el comprador ve el resumen, cuando presiona "Ver proyección completa", entonces se abre la proyección con el vehículo ya seleccionado. <br> **Escenario 3 — Versión de control.** Dado que el comprador está en la versión actual, cuando ve la ficha, entonces solo encuentra el botón "Ver Proyección de Depreciación" (flujo base). <br> **Escenario 4 — Medición.** Dado que el comprador ve el resumen y abre la proyección, cuando el sistema registra los eventos, entonces guarda `depreciation_summary_viewed` y `depreciation_opened` con su origen y la variante, sin datos personales. |

**UA-17 —**

| Campo | Detalle |
|---|---|
| User |  |
| Priority |  |
| Epic | EX09 |
| Description |  |
| Acceptance Criteria |  |

**UA-18 —**

| Campo | Detalle |
|---|---|
| User |  |
| Priority |  |
| Epic | EX09 |
| Description |  |
| Acceptance Criteria |  |

**UA-19 — Continuar a la pre-evaluación o a la simulación desde la respuesta del asistente IA**

| Campo | Detalle |
|---|---|
| User | Comprador |
| Priority | Alta |
| Epic | EX10 |
| Description | Como Comprador, quiero un botón de siguiente paso bajo la respuesta del asistente, para pasar de resolver mi duda a pre-evaluarme o simular sin buscar el siguiente paso. |
| Acceptance Criteria | **Escenario 1 — Siguiente paso visible.** Dado que el asistente respondió con una recomendación de cuota o de categoría de vehículo, cuando se muestra la respuesta, entonces aparece un botón "Hacer mi pre-evaluación" o "Simular". <br> **Escenario 2 — Navegación.** Dado que el comprador presiona el botón, cuando se abre la siguiente pantalla, entonces llega al paso elegido con la cuota recomendada como referencia. <br> **Escenario 3 — Versión de control.** Dado que el comprador está en la versión actual, cuando recibe la respuesta, entonces no ve el botón y la conversación termina en la respuesta (flujo base). <br> **Escenario 4 — Privacidad.** Dado que el comprador envía una pregunta, cuando el sistema registra el evento, entonces no almacena el texto de la pregunta ni de la respuesta. |

**UA-20 — Valorar la utilidad de la respuesta del asistente IA**

| Campo | Detalle |
|---|---|
| User | Comprador |
| Priority | Media |
| Epic | EX10 |
| Description | Como Comprador, quiero valorar si la respuesta del asistente me sirvió, para que el equipo mejore las respuestas que no resuelven mi duda. |
| Acceptance Criteria | **Escenario 1 — Valoración.** Dado que el asistente respondió, cuando el comprador elige una valoración de 1 a 5, entonces la plataforma la registra y agradece. <br> **Escenario 2 — Opcional.** Dado que el comprador no valora, cuando continúa la conversación, entonces puede seguir sin que se le exija responder. |

**UA-21 — Completar el perfil financiero para precargar la pre-evaluación (web y móvil)**

| Campo | Detalle |
|---|---|
| User | Comprador |
| Priority | Media |
| Epic | EX11 |
| Description | Como Comprador, quiero completar mi DNI y mis ingresos una sola vez en mi perfil, para que la pre-evaluación aparezca precargada. |
| Acceptance Criteria | **Escenario 1 — Perfil completo.** Dado que el comprador abre su perfil en la web o en la app móvil, cuando guarda su DNI e ingreso mensual, entonces el perfil queda marcado como completo. <br> **Escenario 2 — Precarga.** Dado que el comprador tiene el perfil completo, cuando abre la pre-evaluación, entonces el DNI y los ingresos aparecen precargados y editables. <br> **Escenario 3 — Perfil vacío.** Dado que el comprador no completó su perfil, cuando abre la pre-evaluación, entonces el formulario funciona como la versión actual (grupo de control). <br> **Escenario 4 — Privacidad.** Dado que el comprador guarda su perfil, cuando el sistema registra el evento, entonces no incluye el DNI ni los ingresos, solo la cantidad de campos completados. |

---

### 8.3.2. To-Be Product Backlog

El orden prioriza primero la instrumentación (sin ella no hay línea base), luego los experimentos según el puntaje del Question Backlog (8.1.4). La escala es 1, 2, 3, 5 y 8.

| # Orden | User Story ID | Título | Experimento | Story Points |
|---|---|---|---|---|
| 1 | UA-12 | Almacenar los eventos del experimento en el backend | 1 a 10 | 5 |
| 2 | UA-11 | Registrar eventos de navegación en la web y la Landing Page | 1 a 10 | 3 |
| 3 | UA-01 | Ver la capacidad máxima de endeudamiento antes de simular | 1 | 5 |
| 4 | UA-02 | Precargar la cuota máxima en el simulador | 1 | 3 |
| 5 | UA-03 | Guardar la simulación y registrar el recorrido | 1 | 3 |
| 6 | UA-04 | Enviar a evaluación desde el cuadro multi-banco | 2 | 5 |
| 7 | UA-05 | Confirmación y estado de la solicitud enviada | 2 | 2 |
| 8 | UA-06 | Solicitar una demo desde los planes de membresía | 3 | 3 |
| 9 | UA-15 | Ajustar plazo y cuota inicial en la ficha y simular con esos valores (web y móvil) | 6 | 3 |
| 10 |  |  |  |  |
| 11 | UA-08 | Registrar las acciones de la concesionaria sobre un vehículo | 4 | 5 |
| 12 | UA-07 | Recibir un resumen semanal de estadísticas por vehículo | 4 | 5 |
| 13 | UA-09 | Contactar a un cliente que simuló sobre un vehículo | 4 | 3 |
| 14 | UA-10 | Gestionar el inventario con confirmaciones y mensajes claros | 5 | 3 |
| 15 | UA-13 | Registrar eventos en la aplicación móvil | 1 a 10 | 3 |
| 16 | UA-14 | Consultar y exportar las métricas del experimento | 1 a 10 | 2 |
| 17 | UA-21 | Completar el perfil financiero para precargar la pre-evaluación (web y móvil) | 10 | 3 |
| 18 | UA-19 | Continuar a la pre-evaluación o a la simulación desde la respuesta del asistente IA | 9 | 3 |
| 19 | UA-20 | Valorar la utilidad de la respuesta del asistente IA | 9 | 2 |
| 20 |  |  |  |  |
| 21 | UA-16 | Ver un resumen de depreciación en la ficha con enlace a la proyección completa | 7 | 3 |
| | | **Total** | | **64** |

Distribución por Sprint: el Sprint 3 (instrumentación, Experimentos 1, 2 y 3) suma **29 Story Points**, igual que la velocidad del Sprint 1; el Sprint 4 (Experimentos 4 y 5, ficha con cuota ajustable, móvil y análisis) suma **24 Story Points**; y el Sprint 5 (perfil y precarga, asistente IA y resumen de depreciación) suma **11 Story Points**. Las historias del Experimento 8 (UA-17 y UA-18) están pendientes de definición.

Estimación de la capacidad por experimento: los experimentos 6, 7, 9 y 10 parten de funciones que ya existen en la web (ficha, asistente IA, proyección de depreciación y perfil) y le añaden una mejora puntual, por lo que sus historias son de bajo esfuerzo.

---

### 8.3.3. Pipeline-supported, Experiment-Driven To-Be Software Platform Lifecycle

#### 8.3.3.1. To-Be Sprint Backlogs

<p>
Este Sprint Backlog corresponde al Sprint 4 del To-Be Product Backlog (sección 8.3.2) y toma las historias de los
órdenes 9 a 16: UA-15, UA-17, UA-08, UA-07, UA-09, UA-10, UA-13 y UA-14. La fila de UA-17 (Experimento 8) queda
en blanco hasta que se defina; el sprint suma 24 story points, los mismos que le asigna la sección 8.3.2. Cada
historia se descompone en tareas con la misma nomenclatura del Capítulo V (<code>TS4-nn</code>); la asignación se
realizará en la reunión de Sprint Planning.
</p>

**Sprint 4**

**Sprint Planning 4**

| Sprint # | Sprint 4 |
| :--- | :--- |
| **Date** | 28-11-2026 |
| **Time** | 7:00 pm |
| **Location** | Reunión Virtual - Discord |
| **Prepared By** | Machacca Soto, Aldo Jeanfranco |
| **Attendees** | Castillo Yataco, Mauricio Sebastian / Cotrina Siclla, Sofia Alessandra / Jonseck Choque, Oliver / Machacca Soto, Aldo Jeanfranco / Acosta Elera, Abraam Bernabe |
| **Sprint 3 Review Summary** | . |
| **Sprint 3 Retrospective Summary** | . |
| **Sprint 4 Goal** | Our focus is on enabling the dealer-side experiments (E4 and E5), the adjustable fee estimator on the vehicle page for web and mobile (E6) and the mobile event tracking. We believe it delivers the evidence on whether dealers act on the weekly statistics and manage their inventory without assistance, and on whether buyers start more simulations from the vehicle page. This will be confirmed when the weekly summary reaches the participating dealers, the inventory tasks emit their events, the fee estimator variant runs on web and Android, and the funnel can be queried by variant and platform. |
| **Sprint 3 Velocity** | 29 Story Points (planificados en la sección 8.3.2) |
| **Sum of Story Points** | 24 Story Points |

**Aspects Leader Collaboration**

Se mantiene la matriz **LACX (Leader, Assistant, Collaborator, Executive)** definida en el Capítulo V.

| **Team Member** | **GitHub Username** | **Backend Services** | **Frontend** | **Native Mobile Application** | **Software Documentation & Reporting** |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Machacca Soto, Aldo Jeanfranco | **\@MarkOne-dev** | Leader (L) | Leader (L) | Collaborator (C) | Collaborator (C) |
| Acosta Elera, Abraam Bernabe | **\@AbraamAcostae** | Collaborator (C) | Collaborator (C) | Leader (L) | Collaborator (C) |
| Cotrina Siclla, Sofia Alessandra | **\@IamAndreek** | Collaborator (C) | Collaborator (C) | Collaborator (C) | Leader (L) |
| Castillo Yataco, Mauricio Sebastian | **\@M4uricioCastillo** | Collaborator (C) | Collaborator (C) | Collaborator (C) | Collaborator (C) |
| Jonseck Choque, Oliver | **\@Olizzy-upc** | Collaborator (C) | Collaborator (C) | Collaborator (C) | Collaborator (C) |

**Sprint Backlog 4**

<table>
<thead>
<tr><th>User Story Id</th><th>Title</th><th>Work-Item / Task Id</th><th>Title / Description</th><th>Estimation (Hours)</th><th>Assigned To</th><th>Status</th></tr>
</thead>
<tbody>
<tr><td rowspan="4">UA-15</td><td rowspan="4">Ajustar plazo y cuota inicial en la ficha y simular con esos valores (web y móvil)</td><td>TS4-01</td><td>Agregar a la ficha web los controles de plazo y cuota inicial con recálculo instantáneo de la cuota y la aclaración de que es referencial (condición experimental).</td><td>4</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-02</td><td>Agregar los mismos controles a la ficha de la aplicación móvil (Kotlin, Jetpack Compose).</td><td>4</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-03</td><td>Implementar «Simular con estos valores» para abrir el simulador con el vehículo, el precio, el plazo y la cuota inicial cargados y editables, en web y móvil.</td><td>4</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-04</td><td>Mantener la ficha actual para el grupo de control y registrar <code>fee_estimator_adjusted</code>, <code>simulate_clicked</code> y <code>simulation_started</code> con la plataforma y la variante.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>UA-17</td><td></td><td></td><td></td><td></td><td></td><td></td></tr>
<tr><td rowspan="4">UA-08</td><td rowspan="4">Registrar las acciones de la concesionaria sobre un vehículo</td><td>TS4-05</td><td>Permitir ajustar el precio desde las estadísticas del vehículo, con rechazo de valores fuera de rango.</td><td>4</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-06</td><td>Implementar «Marcar como vendido» que retire el vehículo del catálogo público y calcule los días en patio.</td><td>4</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-07</td><td>Registrar <code>dealer_price_changed</code> y <code>dealer_vehicle_marked_sold</code>.</td><td>2</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-08</td><td>Pruebas de los escenarios de UA-08.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td rowspan="4">UA-07</td><td rowspan="4">Recibir un resumen semanal de estadísticas por vehículo</td><td>TS4-09</td><td>Crear el corte semanal con vistas, simulaciones y clientes interesados por vehículo, e indicar «sin actividad».</td><td>5</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-10</td><td>Diseñar la plantilla del correo y enviarla con Brevo; registrar <code>weekly_summary_sent</code>.</td><td>4</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-11</td><td>Registrar el error de envío y permitir el reenvío.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-12</td><td>Registrar <code>vehicle_simulations_count</code> (corte semanal agregado).</td><td>2</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td rowspan="2">UA-09</td><td rowspan="2">Contactar a un cliente que simuló sobre un vehículo</td><td>TS4-13</td><td>Listar en el detalle de estadísticas solo a los clientes que consintieron compartir su contacto.</td><td>4</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-14</td><td>Agregar el botón «Contactar» (correo, teléfono o WhatsApp) y registrar <code>dealer_lead_contacted</code>.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td rowspan="4">UA-10</td><td rowspan="4">Gestionar el inventario con confirmaciones y mensajes claros</td><td>TS4-15</td><td>Mostrar mensajes de éxito visibles al publicar, consultar, editar y eliminar, y mantener la confirmación previa a la baja.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-16</td><td>Indicar el campo y el motivo cuando el backend o la validación rechazan una operación.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-17</td><td>Registrar <code>inventory_task_started</code>, <code>inventory_task_completed</code> y <code>inventory_task_error</code>.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-18</td><td>Preparar la hoja de verificación de las sesiones moderadas (tareas, asistencia, errores y tiempos).</td><td>2</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td rowspan="3">UA-13</td><td rowspan="3">Registrar eventos en la aplicación móvil</td><td>TS4-19</td><td>Crear la capa <code>EventTracker</code> en Kotlin que envíe los eventos al endpoint del backend.</td><td>4</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-20</td><td>Registrar <code>app_opened</code>, <code>catalog_searched</code>, <code>vehicle_detail_viewed</code>, <code>simulate_clicked</code> y <code>simulation_saved</code> en la aplicación móvil.</td><td>4</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-21</td><td>Guardar los eventos localmente sin conexión y enviarlos al recuperarla.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td rowspan="2">UA-14</td><td rowspan="2">Consultar y exportar las métricas del experimento</td><td>TS4-22</td><td>Crear la vista <code>v_experiment_funnel</code> con conteos y porcentajes por variante y por plataforma.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-23</td><td>Exportar los resultados a CSV sin identificadores personales.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
</tbody>
</table>

<p>
En total el Sprint 4 comprende 23 tareas y 77 horas estimadas, sin contar la historia UA-17. Las horas son
estimaciones de planificación.
</p>

**Evidencia del Sprint Backlog 4 en Jira:** [POR COMPLETAR: captura del tablero y enlace]

#### 8.3.3.2. Implemented To-Be Landing Page Evidence

#### 8.3.3.3. Implemented To-Be Frontend-Web Application Evidence

#### 8.3.3.4. Implemented To-Be Native-Mobile Application Evidence

#### 8.3.3.5. Implemented To-Be RESTful API and/or Serverless Backend Evidence

#### 8.3.3.6. Team Collaboration Insights

### 8.3.4. To-Be Validation Interviews

#### 8.3.4.1. Diseño de Entrevistas

<p>
Las entrevistas de validación To-Be se realizan después de implementar las To-Be User Stories, para comprobar si los
cambios introducidos para los experimentos se entienden y resultan útiles, y para obtener evidencia cualitativa que
ayude a interpretar los resultados cuantitativos de la sección 8.4.1. Mantienen el formato de la sección 6.3.1:
sesiones moderadas de aproximadamente 25 minutos, con grabación síncrona de pantalla y audio y la métrica de
usabilidad <strong>Single Ease Question (SEQ)</strong> en los pasos clave. Se entrevista a representantes de los tres
segmentos objetivo. Las sesiones con compradores incluyen los recorridos de los Experimentos 1, 2 y 6 a 10, y las
sesiones con concesionarias, las pruebas de los Experimentos 3, 4 y 5, de modo que una misma sesión sirve para la
entrevista y para la prueba.
</p>

<p>
<strong>Elementos incluidos en la sesión de validación por segmento:</strong>
</p>

| Elemento | Segmento 1: Compradores interesados | Segmentos 2 y 3: Concesionarias de vehículos nuevos y usados |
|---|---|---|
| Landing Page | No aplica. | Niveles de precio y botón «Solicitar demo» en la sección de planes (UA-06). |
| Web Application | Asistente IA con botón de siguiente paso y valoración (UA-19 y UA-20), ficha con cuota ajustable (UA-15), resumen de depreciación en la ficha (UA-16), perfil financiero con precarga (UA-21), pre-evaluación antes de simular (UA-01), cuota máxima precargada (UA-02), guardado de simulación (UA-03), envío a evaluación desde el cuadro multi-banco (UA-04) y confirmación y estado de la solicitud (UA-05). | Ajuste de precio y marcado como vendido (UA-08), clientes interesados con consentimiento (UA-09) y gestión del inventario con confirmaciones y mensajes claros (UA-10). |
| Correo electrónico | No aplica. | Resumen semanal de estadísticas por vehículo (UA-07). |
| Mobile Application | Ficha con cuota ajustable (UA-15), perfil financiero con precarga (UA-21) y guardado de la simulación (UA-03). | No aplica. |

<p>
<strong>User flows que forman parte del proceso de validación:</strong>
</p>

| # | User flow | Aplicación | Segmento | Experimento relacionado |
|---|---|---|---|---|
| 1 | Consultar al asistente IA y continuar a la pre-evaluación o a la simulación. | Web | Compradores | E9 |
| 2 | Ajustar el plazo y la cuota inicial en la ficha y simular con esos valores. | Web y móvil | Compradores | E6 |
| 3 | Ver el resumen de depreciación en la ficha y abrir la proyección completa. | Web | Compradores | E7 |
| 4 | Completar el perfil financiero y abrir la pre-evaluación precargada. | Web y móvil | Compradores | E10 |
| 5 | Pre-evaluar la capacidad máxima de endeudamiento y simular con la cuota máxima precargada. | Web | Compradores | E1 |
| 6 | Guardar la simulación y retomarla desde el historial. | Web y móvil | Compradores | E1 |
| 7 | Comparar cotizaciones multi-banco y enviar la oferta elegida a evaluación desde el mismo cuadro. | Web | Compradores | E2 |
| 8 | Consultar el estado de la solicitud enviada. | Web | Compradores | E2 |
| 9 |  |  |  | E8 |
| 10 | Revisar los planes con precio y solicitar una demo. | Landing Page | Concesionarias | E3 |
| 11 | Leer el resumen semanal y ajustar el precio o marcar un vehículo como vendido. | Correo y Web | Concesionarias | E4 |
| 12 | Contactar a un cliente que simuló sobre un vehículo. | Web | Concesionarias | E4 |
| 13 | Publicar, consultar, editar y eliminar un vehículo. | Web | Concesionarias | E5 |

**Guía de Pautas To-Be — Segmento 1: Compradores interesados**

**Población objetivo:** Usuarios particulares (22 a 55 años) en búsqueda de financiamiento o compra de vehículos nuevos o seminuevos.

**Objetivo de la sesión:** Validar si el asistente IA, la ficha con cuota ajustable, el resumen de depreciación, el perfil con precarga, la pre-evaluación previa y el envío desde el cuadro multi-banco se entienden y llevan al comprador al siguiente paso del financiamiento.

| Paso / Fase | Contexto o Pantalla | Tareas y Preguntas Guía del Facilitador | Indicador / Métrica |
| :---: | :--- | :--- | :---: |
| **Paso 1** | **Asistente IA con siguiente paso (UA-19 y UA-20)** | • Pregunte al asistente cuánta cuota podría pagar. ¿Qué haría después de leer la respuesta?<br>• ¿Qué entendió del botón bajo la respuesta? ¿Le sirvió la respuesta? Califíquela del 1 al 5. | **SEQ (1 a 7)**<br>Continuidad hacia pre-evaluación o simulación |
| **Paso 2** | **Ficha con cuota ajustable (UA-15)** | • En la ficha del vehículo, cambie el plazo y la cuota inicial. ¿Qué entendió de la cuota que aparece?<br>• Pase al simulador desde la ficha. ¿Qué pensó al ver los valores ya cargados? | **SEQ (1 a 7)**<br>Inicio de la simulación desde la ficha |
| **Paso 3** | **Resumen de depreciación (UA-16)** | • ¿Qué entiende del resumen de valor que pierde el vehículo? ¿Abriría la proyección completa? ¿Por qué? | **SEQ (1 a 7)**<br>Interés en la proyección |
| **Paso 4** | **Perfil y precarga (UA-21)** | • Complete su perfil con DNI e ingresos. ¿Qué le daría seguridad para ponerlos?<br>• Abra la pre-evaluación. ¿Qué pensó al verla ya precargada? | **SEQ (1 a 7)**<br>Esfuerzo y confianza del perfil |
| **Paso 5** | **Pre-evaluación previa (UA-01)** | • Explique con sus palabras qué significan su score, su nivel de riesgo y su cuota máxima. ¿Qué haría con esa información? | **SEQ (1 a 7)**<br>Comprensión de la pre-evaluación |
| **Paso 6** | **Simulación y guardado (UA-02 y UA-03)** | • Arme una simulación con la cuota máxima ya cargada y guárdela. ¿Dónde esperaba encontrarla después? | **SEQ (1 a 7)**<br>Tiempo hasta una simulación viable |
| **Paso 7** | **Comparación y envío desde el cuadro (UA-04 y UA-05)** | • Compare los bancos, elija una oferta y envíela a evaluación desde el mismo cuadro. ¿Qué información usó? ¿Qué lo frenaría?<br>• Después de enviar, ¿cómo sabría que el banco la recibió? ¿Quedó claro que lo decide el banco? | **SEQ (1 a 7)**<br>Disposición al envío de oferta |
| **Paso 8** | **Experimento 8** |  |  |
| **Paso 9** | **Valor y confianza global** | • ¿Qué parte le ahorró tiempo y cuál se lo hizo perder?<br>• ¿Qué le preocuparía de que sus datos lleguen al banco? | Evaluación cualitativa de valor y confianza |

**Guía de Pautas To-Be — Segmento 2: Concesionarias de vehículos nuevos**

**Población objetivo:** Gerentes comerciales, jefes de ventas o asesores de concesionarias autorizadas de vehículos 0 km.

 **Objetivo de la sesión:** Evaluar si los planes con precio, el resumen semanal y las acciones sobre los vehículos llevan a la concesionaria a actuar, y si puede gestionar su inventario sin asistencia.

| Paso / Fase | Contexto o Pantalla | Tareas y Preguntas Guía del Facilitador | Indicador / Métrica |
| :---: | :--- | :--- | :---: |
| **Paso 1** | **Planes con precio y demo (UA-06)** | • ¿Le queda claro qué obtiene en cada plan y qué le costaría? ¿Qué le falta para decidir?<br>• Solicite una demo. ¿Qué dudas tuvo al ver que es un piloto de 30 días sin cobro? | **SEQ (1 a 7)**<br>Aceptación del piloto |
| **Paso 2** | **Resumen semanal por correo (UA-07)** | • Revise este resumen. ¿Qué vehículo atendería primero y por qué? ¿Qué dato falta? | **SEQ (1 a 7)**<br>Accionabilidad del resumen |
| **Paso 3** | **Ajuste de precio y marcado como vendido (UA-08)** | • Cambie el precio de un vehículo y marque otro como vendido. ¿Qué tan fácil le resultó? | **SEQ (1 a 7)**<br>Acciones sobre el vehículo |
| **Paso 4** | **Clientes interesados (UA-09)** | • ¿Qué haría con esta lista de clientes que simularon? ¿Qué le preocupa del consentimiento de los clientes? | **SEQ (1 a 7)**<br>Utilidad del contacto |
| **Paso 5** | **Gestión del inventario (UA-10)** | • Publique, consulte, edite y elimine un vehículo sin ayuda.<br>• ¿Algún mensaje de error o de confirmación le resultó poco claro? | **SEQ (1 a 7)**<br>Tareas completadas sin asistencia |
| **Paso 6** | **Experimento 8** |  |  |
| **Paso 7** | **Precio y disposición de pago** | • ¿Cuál es el precio mensual que consideraría barato, conveniente, caro y demasiado caro?<br>• ¿Aceptaría un piloto de 30 días? | Aceptación del piloto y Van Westendorp |

**Guía de Pautas To-Be — Segmento 3: Concesionarias de vehículos usados**

> **Población objetivo:** Dueños y encargados comerciales de concesionarias y patios de autos seminuevos y usados.
> **Objetivo de la sesión:** Evaluar si los planes, el resumen semanal y las acciones sobre los vehículos ayudan a rotar el inventario y si la concesionaria acepta el piloto.

| Paso / Fase | Contexto o Pantalla | Tareas y Preguntas Guía del Facilitador | Indicador / Métrica |
| :---: | :--- | :--- | :---: |
| **Paso 1** | **Planes con precio y demo (UA-06)** | • ¿Le queda claro qué obtiene a cambio de la membresía? ¿Qué le falta para decidir?<br>• Solicite una demo. ¿Qué lo haría dudar de enviarla? | **SEQ (1 a 7)**<br>Aceptación del piloto |
| **Paso 2** | **Resumen semanal por correo (UA-07)** | • Con la unidad de menor interés de este resumen, ¿bajaría el precio, mejoraría la publicación o contactaría clientes? | **SEQ (1 a 7)**<br>Accionabilidad del resumen |
| **Paso 3** | **Ajuste de precio y marcado como vendido (UA-08)** | • Cambie el precio de una unidad y marque otra como vendida. ¿Qué tan fácil le resultó? | **SEQ (1 a 7)**<br>Acciones sobre el vehículo |
| **Paso 4** | **Clientes interesados (UA-09)** | • ¿Qué haría en las siguientes 24 horas con un cliente que simuló sobre una unidad parada? | **SEQ (1 a 7)**<br>Utilidad del contacto |
| **Paso 5** | **Gestión del inventario (UA-10)** | • Publique, consulte, edite y elimine una unidad sin ayuda.<br>• ¿Qué dato faltó en la ficha de un usado para dar confianza al comprador? | **SEQ (1 a 7)**<br>Tareas completadas sin asistencia |
| **Paso 6** | **Experimento 8** |  |  |
| **Paso 7** | **Precio y disposición de pago** | • ¿Cuál es el precio mensual que consideraría barato, conveniente, caro y demasiado caro?<br>• ¿Aceptaría un piloto de 30 días? ¿Qué debería pasar para que renueve? | Aceptación del piloto y Van Westendorp |

**Guía de Pautas To-Be — Cierre Transversal (Compradores y Concesionarias)**

| Pregunta de Cierre | Objetivo de Evaluación |
| :--- | :--- |
| **Net Promoter Score (NPS):** Del 0 al 10, ¿qué tan probable es que recomiende SmartFinance Drive a un conocido o colega? ¿Por qué? | Índice de recomendación neta y satisfacción general |
| **Prioridad de Cambio:** De lo que vio hoy, ¿cuál es el cambio que más le ahorra tiempo y cuál cambiaría primero? | Punto de fricción prioritario para la reasignación del Question Backlog (8.4.2) |
| **Comentarios Libres:** ¿Hay algo que no le preguntamos y que considere importante comentar? | Hallazgos no estructurados y recomendaciones abiertas |

#### 8.3.4.2. Registro de Entrevistas

## 8.4. Experiment Aftermath & Analysis

### 8.4.1. Analysis and Interpretation of Results

### 8.4.2. Re-scored and Re-prioritized Question Backlog

## 8.5. Continuous Learning

### 8.5.1. Shareback Session Artifacts: Learning Workflow

## 8.6. To-Be Software Platform Pre-launch

### 8.6.1. About-the-Product Intro Video

### 8.6.2. Resumen usando GEES Framework

**Matriz de Resumen del Sistema Informático (Framework GEES)**

| Lente GEES | Indicador / Criterio Clave | Hallazgo / Estado del Sistema | Estándar Internacional de Referencia |
| :--- | :--- | :--- | :--- |
| **Global** | Interoperabilidad, soberanía de datos y cadena de suministro tecnológica. | Arquitectura en la nube con API RESTful documentada con OpenAPI, autenticación JWT y servicios gestionados (Vercel, Render y Aiven PostgreSQL) en las regiones por defecto de cada proveedor (por ejemplo, US West); analítica sin datos personales, en línea con la Ley N.° 29733 de Protección de Datos Personales. | **ISO/IEC 27001** (Seguridad de la Información) / **ISO/IEC 27701** (Privacidad) |
| **Economic** | Costo total de propiedad (TCO), eficiencia operativa y retorno de la inversión (ROI). | Sin servidores propios: servicios gestionados con costo por uso y despliegue automatizado con GitHub Actions; modelo de ingresos por membresía B2B, cuya disposición de pago se valida con el piloto de 30 días del Experimento 3. | **ISO/IEC 25010** (Calidad del Software y de los Sistemas) / Marcos de Gestión Financiera TI |
| **Environmental** | Huella de carbono, eficiencia energética (PUE) y gestión de residuos electrónicos. | Alojamiento en centros de datos de proveedores de nube, sin hardware propio ni residuos electrónicos del equipo; aplicación web de una sola página (SPA) ligera, que reduce el consumo de datos y de procesamiento en el dispositivo del usuario. | **ISO 14001** (Gestión Ambiental) / **GHG Protocol** (Alcance 1, 2 y 3) |
| **Social** | Accesibilidad (UX/UI), equidad y protección del usuario. | Interfaz web con accesibilidad en mejora: Lighthouse da entre 79 y 88 sobre 100, con botones y enlaces sin nombre accesible, campos sin etiqueta y contraste por corregir; el cliente consiente compartir su contacto y el uso de cookies, y la pre-evaluación es referencial, porque la decisión crediticia la toma la entidad financiera. | **ISO 26000** (Responsabilidad Social) / **WCAG 2.2** (Accesibilidad Web) / Principios ODS de la ONU |
