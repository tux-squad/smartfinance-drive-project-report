# Part III: Experiment-Driven Lifecycle

# Capítulo VIII: Experiment-Driven Development

## 8.1. Experiment Planning

En esta sección se define **qué se investigará, por qué importa y qué experimentos se ejecutarán** sobre SmartFinance Drive. El punto de partida es el estado actual del producto (web y móvil) y el conocimiento acumulado en los capítulos I a VII: las 9 entrevistas (2.2), los User Personas (2.3), las hipótesis de Lean UX (1.2.2) y las User Stories vigentes (3.2).

### 8.1.1. As-Is Summary

SmartFinance Drive es un marketplace B2B2C de vehículos nuevos y usados con financiamiento, que conecta a clientes, concesionarias y entidades financieras. La aplicación web ya cubre el flujo principal para los cuatro roles de la plataforma: registro y solicitud de rol validando el RUC, catálogo con búsqueda, filtros y comparador de vehículos, comparador de entidades financieras, pre-evaluación de riesgo crediticio (score, DTI y Risk Tier), simulación de crédito con método francés (cuota, TCEA, TIR y VAN), comparación de cotizaciones multi-banco, proyección de depreciación, evaluación oficial de las simulaciones por la entidad financiera, agendamiento de pruebas de manejo (*test drive*), gestión de prospectos de la concesionaria (CRM con estados, notas y línea de tiempo), membresías B2B y panel de estadísticas para la concesionaria. La aplicación móvil cubre el inicio y cierre de sesión, la exploración del catálogo vehicular con fichas técnicas, la simulación de créditos y el perfil del comprador.
SmartFinance Drive es un marketplace B2B2C de vehículos nuevos y usados con financiamiento, que conecta a clientes, concesionarias y entidades financieras. La aplicación web ya cubre el flujo principal para los cuatro roles de la plataforma: registro y solicitud de rol validando el RUC, catálogo con búsqueda, filtros y comparador de vehículos, comparador de entidades financieras, pre-evaluación de riesgo crediticio (score, DTI y Risk Tier), simulación de crédito con método francés (cuota, TCEA, TIR y VAN), comparación de cotizaciones multi-banco, proyección de depreciación, evaluación oficial de las simulaciones por la entidad financiera, agendamiento de pruebas de manejo (*test drive*), gestión de prospectos de la concesionaria (CRM con estados, notas y línea de tiempo), membresías B2B y panel de estadísticas para la concesionaria. La aplicación móvil cubre el inicio y cierre de sesión, la exploración del catálogo vehicular con fichas técnicas, la simulación de créditos y el perfil del comprador.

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
* **Agendamiento de pruebas de manejo con formulario libre (Web):** Para agendar, el comprador debe abrir un modal y escoger por su cuenta fecha, hora y notas, y no recibe recordatorio de la cita; no se mide cuántos compradores que ven una ficha agendan ni cuánto tardan en hacerlo, dato clave para la concesionaria que busca reducir su costo de prospección.
* **Catálogo cerrado a quien no tiene cuenta (Web):** Los botones "Explorar vehículos" y "Soy concesionaria" de la Landing Page llevan a la misma pantalla de inicio de sesión, por lo que el comprador que solo quiere explorar no puede ver un vehículo sin crear una cuenta (problema 14 de la auditoría recibida, 6.4.2). Se desconoce cuántos visitantes abandonan en ese paso y si se registrarían después de ver un vehículo de su interés.
* **Perfil del comprador subutilizado (Web y Mobile):** El perfil guarda DNI e ingresos y la pre-evaluación puede precargarlos, pero se desconoce cuántos compradores completan su perfil antes de pre-evaluarse y si esa precarga reduce el abandono.
* **Ficha del vehículo con cuota fija y sin acceso al simulador (Web y Mobile):** La ficha muestra una cuota estimada calculada con valores fijos (48 meses, 10% de enganche y 8.9% anual) y solo ofrece contactar al asesor, agendar una prueba de manejo, solicitar la pre-evaluación o ver la depreciación; para simular, el comprador debe salir de la ficha y volver a elegir el vehículo, el plazo y la cuota inicial. Se desconoce cuántas fichas vistas terminan en una simulación y si esta fricción pesa más en el smartphone.
* **Proyección de depreciación poco visible (Web):** La proyección de depreciación (gráfico, tabla e historial) es un diferenciador frente a NeoAuto y Autocosmos, pero solo se llega a ella con un botón al final de las acciones de la ficha o desde el menú lateral, y exige completar un formulario propio; no se sabe cuántos compradores la abren.
* **Agendamiento de pruebas de manejo con formulario libre (Web):** Para agendar, el comprador debe abrir un modal y escoger por su cuenta fecha, hora y notas, y no recibe recordatorio de la cita; no se mide cuántos compradores que ven una ficha agendan ni cuánto tardan en hacerlo, dato clave para la concesionaria que busca reducir su costo de prospección.
* **Catálogo cerrado a quien no tiene cuenta (Web):** Los botones "Explorar vehículos" y "Soy concesionaria" de la Landing Page llevan a la misma pantalla de inicio de sesión, por lo que el comprador que solo quiere explorar no puede ver un vehículo sin crear una cuenta (problema 14 de la auditoría recibida, 6.4.2). Se desconoce cuántos visitantes abandonan en ese paso y si se registrarían después de ver un vehículo de su interés.
* **Perfil del comprador subutilizado (Web y Mobile):** El perfil guarda DNI e ingresos y la pre-evaluación puede precargarlos, pero se desconoce cuántos compradores completan su perfil antes de pre-evaluarse y si esa precarga reduce el abandono.

**Objetivos de mejora:**

* **Reducir la fricción de la evaluación crediticia:** Lograr que al menos 50% de los clientes que inician la pre-evaluación completen y guarden una simulación.
* **Aumentar los envíos a evaluación:** Alcanzar que 30% de las simulaciones guardadas se envíen a la entidad financiera y reciban una evaluación oficial.
* **Validar la monetización B2B:** Confirmar que las concesionarias pagan y renuevan la membresía (retención ≥ 80% y churn mensual < 5%).
* **Demostrar valor a la concesionaria:** Medir si las estadísticas por vehículo y los datos de contacto de los clientes se traducen en acciones (ajuste de precio y contacto).
* **Facilitar la gestión del inventario:** Lograr que al menos el 80% de las tareas de publicación, consulta, edición y eliminación de vehículos se completen correctamente y sin asistencia.
* **Convertir la exploración en simulación:** Lograr que al menos 40% de las sesiones que ven la ficha de un vehículo inicien una simulación y que esa tasa aumente 20% frente a la ficha actual, en web y móvil.
* **Activar la proyección de depreciación:** Alcanzar que al menos 30% de los compradores que ven una ficha abran la proyección de depreciación y que la apertura aumente 25% frente al acceso actual.
* **Generar citas de prueba de manejo:** Lograr que al menos 50% de los compradores que ven una ficha habilitada agenden un *test drive*, que el agendamiento aumente 30% frente al formulario actual y que el tiempo para agendar se reduzca 30%.
* **Facilitar la exploración sin cuenta:** Lograr que al menos 60% de las sesiones que pulsan "Explorar vehículos" lleguen a la ficha de un vehículo y que esa proporción aumente 30% frente al acceso actual, sin reducir los registros.
* **Aprovechar el perfil del comprador:** Lograr que al menos 70% de los compradores con perfil completo terminen la pre-evaluación y que su tiempo se reduzca 30%.

* **Convertir la exploración en simulación:** Lograr que al menos 40% de las sesiones que ven la ficha de un vehículo inicien una simulación y que esa tasa aumente 20% frente a la ficha actual, en web y móvil.
* **Activar la proyección de depreciación:** Alcanzar que al menos 30% de los compradores que ven una ficha abran la proyección de depreciación y que la apertura aumente 25% frente al acceso actual.
* **Generar citas de prueba de manejo:** Lograr que al menos 50% de los compradores que ven una ficha habilitada agenden un *test drive*, que el agendamiento aumente 30% frente al formulario actual y que el tiempo para agendar se reduzca 30%.
* **Facilitar la exploración sin cuenta:** Lograr que al menos 60% de las sesiones que pulsan "Explorar vehículos" lleguen a la ficha de un vehículo y que esa proporción aumente 30% frente al acceso actual, sin reducir los registros.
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
* **Agendar sin fricción:** Se asume que ofrecer horarios sugeridos de un clic hará que más compradores agenden la prueba de manejo, y más rápido, y que un recordatorio con la fecha, la hora y el lugar les facilitará recordar la cita.
* **Explorar sin cuenta:** Se asume que ver el catálogo y las fichas sin crear una cuenta hará que más compradores lleguen a un vehículo de su interés, y que pedir el registro solo al guardar una simulación o contactar a una concesionaria no reducirá los registros.
* **Perfil completo como atajo:** Se asume que los compradores dejarán su DNI e ingresos en el perfil si luego se les precargan en la pre-evaluación.
* **Cuota ajustable como gatillo:** Se asume que poder ajustar el plazo y la cuota inicial en la ficha y ver al instante la cuota resultante motiva al comprador a simular, tanto en web como en móvil.
* **Resumen de depreciación como gancho:** Se asume que un resumen visible en la ficha de cuánto valor pierde el vehículo hará que más compradores abran la proyección completa.
* **Agendar sin fricción:** Se asume que ofrecer horarios sugeridos de un clic hará que más compradores agenden la prueba de manejo, y más rápido, y que un recordatorio con la fecha, la hora y el lugar les facilitará recordar la cita.
* **Explorar sin cuenta:** Se asume que ver el catálogo y las fichas sin crear una cuenta hará que más compradores lleguen a un vehículo de su interés, y que pedir el registro solo al guardar una simulación o contactar a una concesionaria no reducirá los registros.
* **Perfil completo como atajo:** Se asume que los compradores dejarán su DNI e ingresos en el perfil si luego se les precargan en la pre-evaluación.

**Knowledge Gaps (Brechas de conocimiento):**

* Se desconoce cuánto tiempo tarda hoy un cliente en encontrar una alternativa viable y cuántos abandonan antes de simular, por lo que no existe línea base para demostrar la reducción de 35%.
* Carecemos de evidencia sobre la disposición de pago y el precio aceptable de la membresía, ya que las entrevistas no exploraron este punto.
* No sabemos si el Risk Tier calculado por la plataforma anticipa la evaluación oficial de la entidad financiera.
* Se desconoce si las concesionarias pueden publicar, consultar, editar y eliminar vehículos de manera autónoma, cuánto tiempo les toma cada operación y qué errores encuentran durante el proceso.
* No existe una línea base de cuántas fichas vistas terminan en simulación con la ficha actual ni de la diferencia de conversión entre web y móvil.
* Se desconoce qué proporción de compradores abre la proyección de depreciación con el acceso actual y si la comprende.
* Se desconoce cuántos compradores que ven una ficha agendan una prueba de manejo y cuánto tardan en hacerlo con el formulario actual.
* Se desconoce cuántos visitantes que pulsan "Explorar vehículos" abandonan en el inicio de sesión y cuántos se registrarían después de ver un vehículo.
* Se desconoce cuántos compradores completan su perfil y si la precarga acelera la pre-evaluación.
* No existe una línea base de cuántas fichas vistas terminan en simulación con la ficha actual ni de la diferencia de conversión entre web y móvil.
* Se desconoce qué proporción de compradores abre la proyección de depreciación con el acceso actual y si la comprende.
* Se desconoce cuántos compradores que ven una ficha agendan una prueba de manejo y cuánto tardan en hacerlo con el formulario actual.
* Se desconoce cuántos visitantes que pulsan "Explorar vehículos" abandonan en el inicio de sesión y cuántos se registrarían después de ver un vehículo.
* Se desconoce cuántos compradores completan su perfil y si la precarga acelera la pre-evaluación.

**Ideas:**

* **Pre-evaluación previa a la simulación:** Mostrar la capacidad máxima de endeudamiento antes de simular y precargar la cuota máxima en el simulador.
* **Envío desde el comparador multi-banco:** Permitir guardar y enviar a evaluación la oferta elegida directamente desde el cuadro comparativo.
* **Piloto de membresía:** Ofrecer un periodo de prueba de 30 días y un botón "Solicitar demo" en la sección de planes de la Landing Page.
* **Resumen de estadísticas:** Enviar a la concesionaria un resumen semanal de vistas, simulaciones y clientes interesados por vehículo.
* **Prueba de gestión del inventario:** Evaluar con concesionarias las tareas de publicación, consulta, edición y eliminación de vehículos desde el panel web.
* **Ficha con cuota ajustable:** Permitir ajustar plazo y cuota inicial en la ficha, mostrar la cuota al instante y abrir el simulador con esos valores ya cargados, en web y móvil.
* **Resumen de depreciación en la ficha:** Mostrar en la ficha cuánto valor pierde el vehículo en 3 años y enlazar a la proyección completa.
* **Test drive con horarios sugeridos:** Ofrecer 2 o 3 horarios de un clic en el agendamiento y enviar un recordatorio por correo con la fecha, la hora y el lugar de la cita.
* **Catálogo sin cuenta:** Permitir ver el catálogo y las fichas como invitado y pedir el registro solo al guardar una simulación o contactar a una concesionaria.
* **Perfil que precarga:** Invitar al comprador a completar su perfil (DNI e ingresos) para que la pre-evaluación se precargue.
* **Ficha con cuota ajustable:** Permitir ajustar plazo y cuota inicial en la ficha, mostrar la cuota al instante y abrir el simulador con esos valores ya cargados, en web y móvil.
* **Resumen de depreciación en la ficha:** Mostrar en la ficha cuánto valor pierde el vehículo en 3 años y enlazar a la proyección completa.
* **Test drive con horarios sugeridos:** Ofrecer 2 o 3 horarios de un clic en el agendamiento y enviar un recordatorio por correo con la fecha, la hora y el lugar de la cita.
* **Catálogo sin cuenta:** Permitir ver el catálogo y las fichas como invitado y pedir el registro solo al guardar una simulación o contactar a una concesionaria.
* **Perfil que precarga:** Invitar al comprador a completar su perfil (DNI e ingresos) para que la pre-evaluación se precargue.

### 8.1.3. Experiment-Ready Questions

| Question | Confidence | Risk | Impact | Interest | Total Score |
| --- | --- | --- | --- | --- | --- |
| ¿Aumentará la cantidad de clientes que guardan una simulación si ven su **capacidad máxima de endeudamiento (pre-evaluación)** antes de simular? | 7 | 8 | 9 | 8 | **32** |
| ¿Aumentarán los envíos a evaluación de la entidad financiera si el cliente puede **comparar cotizaciones multi-banco** y enviar la oferta elegida desde el mismo cuadro? | 7 | 7 | 9 | 8 | **31** |
| ¿Iniciarán más compradores una **simulación desde la ficha** si pueden ajustar el plazo y la cuota inicial y el simulador se abre con esos valores, en web y móvil? | 7 | 7 | 9 | 8 | **31** |
| ¿Iniciarán más compradores una **simulación desde la ficha** si pueden ajustar el plazo y la cuota inicial y el simulador se abre con esos valores, en web y móvil? | 7 | 7 | 9 | 8 | **31** |
| ¿Están las concesionarias dispuestas a **pagar una membresía mensual** y a iniciar un piloto con la propuesta actual? | 5 | 9 | 9 | 7 | **30** |
| ¿Podrán las concesionarias **gestionar autónomamente sus vehículos publicados** (publicar, consultar, editar y eliminar) desde el panel web? | 7 | 6 | 8 | 8 | **29** |
| ¿Agendarán más compradores, y más rápido, una **prueba de manejo** si la ficha ofrece horarios sugeridos de un clic y un recordatorio? | 6 | 7 | 8 | 8 | **29** |
| ¿Agendarán más compradores, y más rápido, una **prueba de manejo** si la ficha ofrece horarios sugeridos de un clic y un recordatorio? | 6 | 7 | 8 | 8 | **29** |
| ¿Actuarán las concesionarias sobre las **estadísticas por vehículo y los datos de contacto** de los clientes que simularon, ajustando precios y contactándolos? | 6 | 7 | 8 | 7 | **28** |
| ¿Terminarán más compradores la pre-evaluación, y más rápido, si ya tienen su **perfil completo (DNI e ingresos)** que se precarga en web y móvil? | 7 | 6 | 8 | 7 | **28** |
| ¿Verán más compradores un vehículo si pueden explorar el **catálogo sin crear una cuenta** y el registro se pide solo al guardar una simulación o contactar a una concesionaria? | 6 | 6 | 8 | 7 | **27** |
| ¿Abrirán más compradores la **proyección de depreciación** si la ficha muestra un resumen de cuánto valor pierde el vehículo? | 5 | 5 | 7 | 6 | **23** |
| ¿Terminarán más compradores la pre-evaluación, y más rápido, si ya tienen su **perfil completo (DNI e ingresos)** que se precarga en web y móvil? | 7 | 6 | 8 | 7 | **28** |
| ¿Verán más compradores un vehículo si pueden explorar el **catálogo sin crear una cuenta** y el registro se pide solo al guardar una simulación o contactar a una concesionaria? | 6 | 6 | 8 | 7 | **27** |
| ¿Abrirán más compradores la **proyección de depreciación** si la ficha muestra un resumen de cuánto valor pierde el vehículo? | 5 | 5 | 7 | 6 | **23** |

### 8.1.4. Question Backlog

| Prioridad (1,2,3,5,8) | Pregunta |
| --- | --- |
| 8 | ¿Aumentará la cantidad de clientes que guardan una simulación si ven su capacidad máxima de endeudamiento (pre-evaluación) antes de simular? |
| 5 | ¿Aumentarán los envíos a evaluación de la entidad financiera si el cliente puede comparar cotizaciones multi-banco y enviar la oferta elegida desde el mismo cuadro? |
| 5 | ¿Iniciarán más compradores una simulación desde la ficha si pueden ajustar el plazo y la cuota inicial y el simulador se abre con esos valores, en web y móvil? |
| 5 | ¿Iniciarán más compradores una simulación desde la ficha si pueden ajustar el plazo y la cuota inicial y el simulador se abre con esos valores, en web y móvil? |
| 5 | ¿Están las concesionarias dispuestas a pagar una membresía mensual y a iniciar un piloto con la propuesta actual? |
| 3 | ¿Actuarán las concesionarias sobre las estadísticas por vehículo y los datos de contacto de los clientes que simularon, ajustando precios y contactándolos? |
| 3 | ¿Podrán las concesionarias gestionar autónomamente sus vehículos publicados (publicar, consultar, editar y eliminar) desde el panel web? |
| 3 | ¿Agendarán más compradores, y más rápido, una prueba de manejo si la ficha ofrece horarios sugeridos de un clic y un recordatorio? |
| 3 | ¿Terminarán más compradores la pre-evaluación, y más rápido, si ya tienen su perfil completo (DNI e ingresos) que se precarga en web y móvil? |
| 2 | ¿Verán más compradores un vehículo si pueden explorar el catálogo sin crear una cuenta y el registro se pide solo al guardar una simulación o contactar a una concesionaria? |
| 1 | ¿Abrirán más compradores la proyección de depreciación si la ficha muestra un resumen de cuánto valor pierde el vehículo? |
| 3 | ¿Agendarán más compradores, y más rápido, una prueba de manejo si la ficha ofrece horarios sugeridos de un clic y un recordatorio? |
| 3 | ¿Terminarán más compradores la pre-evaluación, y más rápido, si ya tienen su perfil completo (DNI e ingresos) que se precarga en web y móvil? |
| 2 | ¿Verán más compradores un vehículo si pueden explorar el catálogo sin crear una cuenta y el registro se pide solo al guardar una simulación o contactar a una concesionaria? |
| 1 | ¿Abrirán más compradores la proyección de depreciación si la ficha muestra un resumen de cuánto valor pierde el vehículo? |

**Claims (Afirmaciones):**

* Una pre-evaluación previa reducirá el abandono y permitirá que al menos 50% de los clientes que la inician guarden una simulación.
* Las concesionarias pagarán la membresía solo si las estadísticas y los contactos les permiten reducir el tiempo de rotación de su inventario.
* Un panel web claro y consistente permitirá que las concesionarias administren sus publicaciones de vehículos sin asistencia y mantengan actualizado el catálogo.
* Una ficha con cuota ajustable y simulador precargado convertirá más exploraciones en simulaciones, tanto en web como en móvil.
* Un resumen de depreciación en la ficha hará que más compradores descubran y abran la proyección completa.
* Agendar con horarios sugeridos aumentará las pruebas de manejo agendadas y reducirá el tiempo para hacerlo, y el recordatorio le dará al comprador los datos de la cita.
* Ver el catálogo y las fichas sin crear una cuenta, y pedir el registro solo al guardar o contactar, hará que más visitantes lleguen a un vehículo de su interés sin reducir los registros.
* Un perfil completo reduce el esfuerzo de la pre-evaluación y, por tanto, su abandono.
* Una ficha con cuota ajustable y simulador precargado convertirá más exploraciones en simulaciones, tanto en web como en móvil.
* Un resumen de depreciación en la ficha hará que más compradores descubran y abran la proyección completa.
* Agendar con horarios sugeridos aumentará las pruebas de manejo agendadas y reducirá el tiempo para hacerlo, y el recordatorio le dará al comprador los datos de la cita.
* Ver el catálogo y las fichas sin crear una cuenta, y pedir el registro solo al guardar o contactar, hará que más visitantes lleguen a un vehículo de su interés sin reducir los registros.
* Un perfil completo reduce el esfuerzo de la pre-evaluación y, por tanto, su abandono.

### 8.1.5. Experiment Cards

| Question | ¿Aumentará la cantidad de clientes que guardan una simulación si ven su capacidad máxima de endeudamiento (pre-evaluación) antes de simular? (Web) |
| --- | --- |
| **Why** | Los 3 compradores entrevistados valoran conocer sus opciones de crédito antes de decidir, pero la pre-evaluación exige ingresar ingresos y deudas. Si el cliente no completa ese paso, no llega a simular ni a enviar su solicitud, y la plataforma pierde el recorrido que justifica su propuesta de valor. |
| **What** | Comparar con 10 a 15 clientes, en sesión moderada y con orden alternado, dos recorridos en la web: simular directamente un crédito y generar primero la pre-evaluación (US-23), que muestra el score, el Risk Tier y la capacidad máxima de endeudamiento y precarga la cuota máxima en el simulador (US-24). Se registra quién completa cada paso, cuánto tarda y qué datos se resisten a ingresar. |
| **What** | Comparar con 10 a 15 clientes, en sesión moderada y con orden alternado, dos recorridos en la web: simular directamente un crédito y generar primero la pre-evaluación (US-23), que muestra el score, el Risk Tier y la capacidad máxima de endeudamiento y precarga la cuota máxima en el simulador (US-24). Se registra quién completa cada paso, cuánto tarda y qué datos se resisten a ingresar. |
| **Hypothesis** | Se espera que al menos el 50% de los clientes que inician la pre-evaluación completen y guarden una simulación y que el tiempo para llegar a una simulación viable se reduzca en 35% frente al recorrido sin pre-evaluación. |

| Question | ¿Aumentarán los envíos a evaluación de la entidad financiera si el cliente puede comparar cotizaciones multi-banco y enviar la oferta elegida desde el mismo cuadro? (Web) |
| --- | --- |
| **Why** | Los compradores entrevistados dedican tiempo a comparar opciones de financiamiento y piden información crediticia. El comparador y simulador multi-banco (US-19) existe, pero el cliente debe volver a simular para enviar la oferta, lo que puede cortar el recorrido antes de la evaluación oficial. |
| **What** | Comparar con 15 a 20 clientes, en sesión moderada, la versión actual del cuadro multi-banco con una versión que permite guardar y enviar a evaluación la oferta elegida desde el mismo cuadro, y medir la proporción de participantes que envía su simulación y el tiempo hasta hacerlo. La mejora corresponde a las historias US-26 y US-27 (8.3.1). |
| **What** | Comparar con 15 a 20 clientes, en sesión moderada, la versión actual del cuadro multi-banco con una versión que permite guardar y enviar a evaluación la oferta elegida desde el mismo cuadro, y medir la proporción de participantes que envía su simulación y el tiempo hasta hacerlo. La mejora corresponde a las historias US-26 y US-27 (8.3.1). |
| **Hypothesis** | Se espera que al menos el 30% de las simulaciones guardadas se envíen a evaluación de una entidad financiera con la versión nueva y que la proporción de clientes que envían su simulación aumente en 25% frente a la versión actual. |

| Question | ¿Están las concesionarias dispuestas a pagar una membresía mensual y a iniciar un piloto con la propuesta actual? (Web) |
| --- | --- |
| **Why** | La sostenibilidad del negocio (retención ≥ 80% y churn < 5%) depende de que las concesionarias paguen. Las entrevistas validaron el problema de rotación y exposición del inventario, pero no la disposición de pago, y Stripe, los planes y la selección de membresía (US-03) ya existen en el producto. |
| **What** | Agregar un botón "Solicitar demo" con formulario breve en la sección de planes de la Landing Page (*fake door*) con dos o tres niveles de precio, y realizar entrevistas de 20 minutos con 6 concesionarias (3 de nuevos y 3 de usados) para probar los precios y ofrecer un piloto de 30 días. El botón y los planes con precio no existen en la versión publicada de la Landing Page (problema 12 de la auditoría recibida, 6.4.2); se implementan en US-28 y US-29 antes de iniciar las entrevistas. |
| **What** | Agregar un botón "Solicitar demo" con formulario breve en la sección de planes de la Landing Page (*fake door*) con dos o tres niveles de precio, y realizar entrevistas de 20 minutos con 6 concesionarias (3 de nuevos y 3 de usados) para probar los precios y ofrecer un piloto de 30 días. El botón y los planes con precio no existen en la versión publicada de la Landing Page (problema 12 de la auditoría recibida, 6.4.2); se implementan en US-28 y US-29 antes de iniciar las entrevistas. |
| **Hypothesis** | Se espera que al menos el 50% de las concesionarias entrevistadas acepten un piloto de 30 días y que una de cada tres deje una solicitud de demo o contratación tras ver el precio. |

| Question | ¿Actuarán las concesionarias sobre las estadísticas por vehículo y los datos de contacto de los clientes que simularon, ajustando precios y contactándolos? (Web) |
| --- | --- |
| **Why** | Las concesionarias de usados buscan rotar su inventario y las de nuevos reducir su costo de prospección. El panel de métricas de la concesionaria (US-11) y los datos de contacto de prospectos son el principal beneficio de la membresía, pero no sabemos si generan acciones. |
| **What** | Entregar durante 3 semanas a 4 a 6 concesionarias, con un resumen semanal por correo armado por el equipo, las vistas y simulaciones por vehículo y los clientes que simularon sobre sus unidades. Al final se registra cuántas ajustaron un precio, contactaron a un cliente o marcaron un vehículo como vendido. Corresponde a US-30, US-31 y US-32. |
| **Hypothesis** | Se espera que al menos el 70% de las concesionarias participantes actúen sobre al menos un vehículo cada semana y que el número de simulaciones por vehículo publicado aumente en 20% frente a la semana previa al piloto. |
| **What** | Entregar durante 3 semanas a 4 a 6 concesionarias, con un resumen semanal por correo armado por el equipo, las vistas y simulaciones por vehículo y los clientes que simularon sobre sus unidades. Al final se registra cuántas ajustaron un precio, contactaron a un cliente o marcaron un vehículo como vendido. Corresponde a US-30, US-31 y US-32. |
| **Hypothesis** | Se espera que al menos el 70% de las concesionarias participantes actúen sobre al menos un vehículo cada semana y que el número de simulaciones por vehículo publicado aumente en 20% frente a la semana previa al piloto. |

| Question | ¿Podrán las concesionarias gestionar autónomamente sus vehículos publicados (publicar, consultar, editar y eliminar) desde el panel web? (Web) |
| --- | --- |
| **Why** | Las concesionarias necesitan mantener actualizado su inventario para ofrecer vehículos disponibles a los clientes. SmartFinance Drive contempla las operaciones de publicación (US-13), consulta del inventario (US-11), edición (US-14) y eliminación (US-15), pero aún no se ha validado si los concesionarios pueden completar estas tareas de forma autónoma, sencilla y sin errores. Una experiencia poco intuitiva podría dificultar la actualización del catálogo y provocar que los clientes encuentren información desactualizada. |
| **What** | Realizar una prueba de usabilidad moderada con entre 6 y 8 concesionarias. Cada participante deberá publicar un vehículo, consultar sus vehículos publicados, modificar el precio de uno de ellos y eliminar un vehículo propio. Se registrará si cada tarea se completa correctamente y sin asistencia, el tiempo empleado y los errores cometidos durante cada operación. La mejora corresponde a US-33. |
| **What** | Realizar una prueba de usabilidad moderada con entre 6 y 8 concesionarias. Cada participante deberá publicar un vehículo, consultar sus vehículos publicados, modificar el precio de uno de ellos y eliminar un vehículo propio. Se registrará si cada tarea se completa correctamente y sin asistencia, el tiempo empleado y los errores cometidos durante cada operación. La mejora corresponde a US-33. |
| **Hypothesis** | Se espera que al menos el 80% de las tareas asignadas se completen correctamente y sin asistencia del moderador, y que al menos el 70% de las concesionarias participantes complete las cuatro operaciones del flujo de gestión de inventario. |

| Question | ¿Iniciarán más compradores una simulación si la ficha del vehículo les permite ajustar el plazo y la cuota inicial y el simulador se abre con esos valores ya cargados, en web y móvil? (Web y Mobile) |
| --- | --- |
| **Why** | La ficha muestra hoy una cuota estimada con valores fijos (48 meses, 10% de enganche y 8.9% anual) y no tiene un acceso directo al simulador: para simular, el comprador debe salir de la ficha y volver a elegir el vehículo, el plazo y la cuota inicial. En el móvil, donde se asume que el comprador explora antes de visitar la concesionaria, esa repetición puede cortar el recorrido antes de iniciar la simulación. |
| **What** | Comparar con 12 a 16 compradores, en sesión moderada y con orden alternado (la mitad en web y la mitad en móvil), la ficha actual con cuota fija frente a una ficha con selectores de plazo y cuota inicial que recalcula la cuota al instante y un botón "Simular con estos valores" que abre el simulador con el vehículo y esos valores ya cargados. La tarea es encontrar un vehículo dentro de un presupuesto y averiguar cuánto pagaría al mes. Se registran las fichas vistas, los ajustes de plazo y cuota inicial, el clic en "Simular" y el tiempo hasta iniciar la simulación. Corresponde a US-34, US-35 y US-36. |
| **Hypothesis** | Se espera que al menos el 40% de las sesiones que ven la ficha inicien una simulación con la versión nueva y que la proporción de sesiones que inician una simulación aumente en 20% frente a la ficha actual. |

| Question | ¿Abrirán más compradores la proyección de depreciación si la ficha muestra un resumen de cuánto valor pierde el vehículo con un enlace a la proyección completa? (Web) |
| --- | --- |
| **Why** | La proyección de depreciación (gráfico por año, tabla e historial de cálculos) es una función que NeoAuto y Autocosmos no ofrecen, pero hoy solo se llega a ella con un botón al final de las acciones de la ficha o desde el menú lateral, y luego hay que completar un formulario. Un comprador que no la busca no se entera de que existe, y se desconoce si le sirve para decidir, en especial a quien evalúa un vehículo usado. |
| **What** | Comparar con 8 a 10 compradores (la mitad interesados en usados), en sesión moderada y con orden alternado, la ficha actual (botón "Ver Proyección de Depreciación") con una ficha que muestra un resumen del tipo "este vehículo pierde X% de su valor en 3 años" y un enlace "Ver proyección completa" que abre la proyección con el vehículo ya cargado. No se les pide abrir la proyección. Se registra quién la abre y si después inicia una simulación. Corresponde a US-37 y US-38. |
| **Hypothesis** | Se espera que al menos el 30% de los compradores que ven la ficha abran la proyección de depreciación con la versión nueva y que la proporción de compradores que la abren aumente en 25% frente al acceso actual. |

| Question | ¿Agendarán más compradores una prueba de manejo, y más rápido, si eligen entre horarios sugeridos de un clic en lugar de escribir fecha, hora y notas, y reciben un recordatorio por correo? (Web) |
| --- | --- |
| **Why** | Las concesionarias de nuevos buscan reducir su costo de prospección y una prueba de manejo es una señal de intención más fuerte que una simulación. Hoy el comprador debe abrir un modal y escoger por su cuenta fecha, hora y notas, y no recibe recordatorio de la cita; eso puede frenar el agendamiento. Además, no se sabe cuántos compradores que ven una ficha agendan ni cuánto tardan en hacerlo. |
| **What** | Comparar con 12 a 16 compradores, en sesión moderada y asignados de forma alternada a dos grupos de igual tamaño, el formulario actual frente a una versión con 2 o 3 horarios sugeridos de un clic y un recordatorio por correo enviado a una dirección de prueba. Las sesiones usan un entorno de pruebas: las citas no llegan a ninguna concesionaria real. El participante revisa la ficha de un vehículo habilitado y decide libremente si quiere conocerlo en persona; no se le exige agendar. Se registra quién agenda, cuánto tarda desde que abre el agendamiento hasta la confirmación, qué tipo de horario elige y si el recordatorio llega con la fecha, la hora y el lugar correctos. La asistencia a la cita no se mide en este ciclo. Corresponde a US-39 y US-40. |
| **Hypothesis** | Se espera que al menos el 50% de los compradores que ven la ficha agenden una prueba de manejo con la versión nueva, que la proporción de compradores que agendan aumente en 30% frente al formulario actual y que el tiempo para agendar se reduzca en 30%. |

| Question | ¿Verán más compradores un vehículo si pueden explorar el catálogo y las fichas sin crear una cuenta y el registro se pide solo al guardar una simulación o contactar a una concesionaria? (Web) |
| --- | --- |
| **Why** | Hoy los botones "Explorar vehículos" y "Soy concesionaria" de la Landing Page llevan a la misma pantalla de inicio de sesión, y el comprador que solo quiere explorar no puede ver un vehículo sin crear una cuenta (problema 14 de la auditoría recibida, 6.4.2). Ese comprador explorador es quien más necesita orientación, y se desconoce cuántos abandonan en ese paso y si se registrarían después de ver un vehículo que les interese. |
| **What** | Comparar con 12 a 16 visitantes sin cuenta previa, en sesión moderada y asignados de forma alternada a dos grupos de igual tamaño, el acceso actual (el botón "Explorar vehículos" lleva al inicio de sesión) frente a un acceso que muestra el catálogo y las fichas como invitado y pide registrarse o iniciar sesión solo al guardar una simulación o contactar a una concesionaria, conservando lo elegido. Se les pide explorar el catálogo para ver si hay un vehículo de su interés; no se les pide registrarse. Se registra quién llega a una ficha, cuántas fichas ven y, cuando se les pide registrarse, quién lo completa. Corresponde a US-41 y US-42. |
| **Hypothesis** | Se espera que al menos el 60% de las sesiones que pulsan "Explorar vehículos" lleguen a la ficha de un vehículo con la versión nueva, que esa proporción aumente en 30% frente al acceso actual y que al menos el 50% de los visitantes a quienes se les pide registrarse lo completen. |

| Question | ¿Terminarán más compradores la pre-evaluación, y más rápido, si ya tienen su perfil completo (DNI e ingresos) que se precarga en web y móvil? (Web y Mobile) |
| --- | --- |
| **Why** | El perfil del comprador existe en web y móvil y guarda DNI e ingreso mensual, y la pre-evaluación precarga esos datos cuando existen. Como el ingreso es el dato que más desconfianza genera (Experimento 1), conviene saber si pedirlo una sola vez en el perfil reduce el esfuerzo y el abandono frente a pedirlo dentro de la pre-evaluación. |
| **What** | Comparar con 12 a 16 compradores, en sesión moderada y con orden alternado, la pre-evaluación con perfil vacío (el comprador escribe DNI e ingresos) frente a la pre-evaluación con el perfil ya completado previamente, la mitad en web y la mitad en móvil. Se registra quién completa la pre-evaluación, cuánto tarda y qué campos corrige. Corresponde a US-43 y US-44. |
| **Hypothesis** | Se espera que al menos el 70% de los compradores con perfil completo terminen la pre-evaluación y que el tiempo para completarla se reduzca en 30% frente al recorrido con perfil vacío. |

| Question | ¿Iniciarán más compradores una simulación si la ficha del vehículo les permite ajustar el plazo y la cuota inicial y el simulador se abre con esos valores ya cargados, en web y móvil? (Web y Mobile) |
| --- | --- |
| **Why** | La ficha muestra hoy una cuota estimada con valores fijos (48 meses, 10% de enganche y 8.9% anual) y no tiene un acceso directo al simulador: para simular, el comprador debe salir de la ficha y volver a elegir el vehículo, el plazo y la cuota inicial. En el móvil, donde se asume que el comprador explora antes de visitar la concesionaria, esa repetición puede cortar el recorrido antes de iniciar la simulación. |
| **What** | Comparar con 12 a 16 compradores, en sesión moderada y con orden alternado (la mitad en web y la mitad en móvil), la ficha actual con cuota fija frente a una ficha con selectores de plazo y cuota inicial que recalcula la cuota al instante y un botón "Simular con estos valores" que abre el simulador con el vehículo y esos valores ya cargados. La tarea es encontrar un vehículo dentro de un presupuesto y averiguar cuánto pagaría al mes. Se registran las fichas vistas, los ajustes de plazo y cuota inicial, el clic en "Simular" y el tiempo hasta iniciar la simulación. Corresponde a US-34, US-35 y US-36. |
| **Hypothesis** | Se espera que al menos el 40% de las sesiones que ven la ficha inicien una simulación con la versión nueva y que la proporción de sesiones que inician una simulación aumente en 20% frente a la ficha actual. |

| Question | ¿Abrirán más compradores la proyección de depreciación si la ficha muestra un resumen de cuánto valor pierde el vehículo con un enlace a la proyección completa? (Web) |
| --- | --- |
| **Why** | La proyección de depreciación (gráfico por año, tabla e historial de cálculos) es una función que NeoAuto y Autocosmos no ofrecen, pero hoy solo se llega a ella con un botón al final de las acciones de la ficha o desde el menú lateral, y luego hay que completar un formulario. Un comprador que no la busca no se entera de que existe, y se desconoce si le sirve para decidir, en especial a quien evalúa un vehículo usado. |
| **What** | Comparar con 8 a 10 compradores (la mitad interesados en usados), en sesión moderada y con orden alternado, la ficha actual (botón "Ver Proyección de Depreciación") con una ficha que muestra un resumen del tipo "este vehículo pierde X% de su valor en 3 años" y un enlace "Ver proyección completa" que abre la proyección con el vehículo ya cargado. No se les pide abrir la proyección. Se registra quién la abre y si después inicia una simulación. Corresponde a US-37 y US-38. |
| **Hypothesis** | Se espera que al menos el 30% de los compradores que ven la ficha abran la proyección de depreciación con la versión nueva y que la proporción de compradores que la abren aumente en 25% frente al acceso actual. |

| Question | ¿Agendarán más compradores una prueba de manejo, y más rápido, si eligen entre horarios sugeridos de un clic en lugar de escribir fecha, hora y notas, y reciben un recordatorio por correo? (Web) |
| --- | --- |
| **Why** | Las concesionarias de nuevos buscan reducir su costo de prospección y una prueba de manejo es una señal de intención más fuerte que una simulación. Hoy el comprador debe abrir un modal y escoger por su cuenta fecha, hora y notas, y no recibe recordatorio de la cita; eso puede frenar el agendamiento. Además, no se sabe cuántos compradores que ven una ficha agendan ni cuánto tardan en hacerlo. |
| **What** | Comparar con 12 a 16 compradores, en sesión moderada y asignados de forma alternada a dos grupos de igual tamaño, el formulario actual frente a una versión con 2 o 3 horarios sugeridos de un clic y un recordatorio por correo enviado a una dirección de prueba. Las sesiones usan un entorno de pruebas: las citas no llegan a ninguna concesionaria real. El participante revisa la ficha de un vehículo habilitado y decide libremente si quiere conocerlo en persona; no se le exige agendar. Se registra quién agenda, cuánto tarda desde que abre el agendamiento hasta la confirmación, qué tipo de horario elige y si el recordatorio llega con la fecha, la hora y el lugar correctos. La asistencia a la cita no se mide en este ciclo. Corresponde a US-39 y US-40. |
| **Hypothesis** | Se espera que al menos el 50% de los compradores que ven la ficha agenden una prueba de manejo con la versión nueva, que la proporción de compradores que agendan aumente en 30% frente al formulario actual y que el tiempo para agendar se reduzca en 30%. |

| Question | ¿Verán más compradores un vehículo si pueden explorar el catálogo y las fichas sin crear una cuenta y el registro se pide solo al guardar una simulación o contactar a una concesionaria? (Web) |
| --- | --- |
| **Why** | Hoy los botones "Explorar vehículos" y "Soy concesionaria" de la Landing Page llevan a la misma pantalla de inicio de sesión, y el comprador que solo quiere explorar no puede ver un vehículo sin crear una cuenta (problema 14 de la auditoría recibida, 6.4.2). Ese comprador explorador es quien más necesita orientación, y se desconoce cuántos abandonan en ese paso y si se registrarían después de ver un vehículo que les interese. |
| **What** | Comparar con 12 a 16 visitantes sin cuenta previa, en sesión moderada y asignados de forma alternada a dos grupos de igual tamaño, el acceso actual (el botón "Explorar vehículos" lleva al inicio de sesión) frente a un acceso que muestra el catálogo y las fichas como invitado y pide registrarse o iniciar sesión solo al guardar una simulación o contactar a una concesionaria, conservando lo elegido. Se les pide explorar el catálogo para ver si hay un vehículo de su interés; no se les pide registrarse. Se registra quién llega a una ficha, cuántas fichas ven y, cuando se les pide registrarse, quién lo completa. Corresponde a US-41 y US-42. |
| **Hypothesis** | Se espera que al menos el 60% de las sesiones que pulsan "Explorar vehículos" lleguen a la ficha de un vehículo con la versión nueva, que esa proporción aumente en 30% frente al acceso actual y que al menos el 50% de los visitantes a quienes se les pide registrarse lo completen. |

| Question | ¿Terminarán más compradores la pre-evaluación, y más rápido, si ya tienen su perfil completo (DNI e ingresos) que se precarga en web y móvil? (Web y Mobile) |
| --- | --- |
| **Why** | El perfil del comprador existe en web y móvil y guarda DNI e ingreso mensual, y la pre-evaluación precarga esos datos cuando existen. Como el ingreso es el dato que más desconfianza genera (Experimento 1), conviene saber si pedirlo una sola vez en el perfil reduce el esfuerzo y el abandono frente a pedirlo dentro de la pre-evaluación. |
| **What** | Comparar con 12 a 16 compradores, en sesión moderada y con orden alternado, la pre-evaluación con perfil vacío (el comprador escribe DNI e ingresos) frente a la pre-evaluación con el perfil ya completado previamente, la mitad en web y la mitad en móvil. Se registra quién completa la pre-evaluación, cuánto tarda y qué campos corrige. Corresponde a US-43 y US-44. |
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

| Atributo | Detalle de la Hipótesis: Experimento 8 (Horarios sugeridos y recordatorio de test drive) |
| --- | --- |
| **Question** | ¿Agendarán más compradores una prueba de manejo, y más rápido, si eligen entre horarios sugeridos de un clic en lugar de escribir fecha, hora y notas, y reciben un recordatorio por correo? |
| **Belief** | Creemos que elegir entre 2 o 3 horarios sugeridos, en lugar de escoger libremente fecha y hora, reduce el esfuerzo de agendar, y que el recordatorio con la fecha, la hora y el lugar facilita que el comprador recuerde la cita, de modo que más compradores convierten su interés en una visita a la concesionaria. |
| **Hypothesis** | Al menos el 50% de los compradores que ven la ficha con la versión nueva agendarán una prueba de manejo, la proporción de compradores que agendan aumentará en 30% frente al formulario actual y el tiempo para agendar se reducirá en 30%. |
| **Null Hypothesis** | Menos del 50% de los compradores que ven la ficha con la versión nueva agendarán una prueba de manejo, o la proporción de compradores que agendan no aumentará en 30% respecto del formulario actual, o el tiempo para agendar no se reducirá en 30%, ya sea porque el comprador no ve valor en agendar en línea o porque escoger fecha y hora no era la principal barrera. |

| Atributo | Detalle de la Hipótesis: Experimento 9 (Catálogo sin cuenta) |
| --- | --- |
| **Question** | ¿Verán más compradores un vehículo si pueden explorar el catálogo y las fichas sin crear una cuenta y el registro se pide solo al guardar una simulación o contactar a una concesionaria? |
| **Belief** | Creemos que permitir ver el catálogo y las fichas sin cuenta hará que más visitantes lleguen a un vehículo de su interés, y que pedir el registro solo cuando quieren guardar una simulación o contactar a una concesionaria, momento en que ya perciben valor, no reducirá los registros. |
| **Hypothesis** | Al menos el 60% de las sesiones que pulsan "Explorar vehículos" llegarán a la ficha de un vehículo con la versión nueva, esa proporción aumentará en 30% frente al acceso actual y al menos el 50% de los visitantes a quienes se les pide registrarse lo completarán. |
| **Null Hypothesis** | Menos del 60% de las sesiones que pulsan "Explorar vehículos" llegarán a la ficha de un vehículo con la versión nueva, o esa proporción no aumentará en 30% respecto del acceso actual, o menos del 50% de los visitantes a quienes se les pide registrarse lo completarán, ya sea porque ver el catálogo sin cuenta no despierta interés o porque el aviso de registro posterior se percibe como un obstáculo. |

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
| **8 (P)** | **Tasa de Agendamiento de Test Drive** | Mide qué proporción de los compradores que ven un vehículo habilitado agenda una prueba de manejo, señal de intención de compra. | `(Compradores únicos con test drive agendado / Compradores únicos con ficha vista de un vehículo habilitado) * 100`, por versión; variación = `((P_nueva − P_actual) / P_actual) * 100` | Registros de `testdrive_scheduled` y `vehicle_detail_viewed` en la base de datos durante las sesiones moderadas, por `variant`. | **≥ 50.0% y ≥ +30.0% vs. formulario actual** |
| **8 (S)** | **Reducción del Tiempo para Agendar** | Cuantifica el esfuerzo que ahorran los horarios sugeridos frente a escribir fecha, hora y notas. | `((T_actual − T_nueva) / T_actual) * 100`, con T = promedio de `elapsed_seconds` en `testdrive_scheduled` | Marcas de tiempo por sesión moderada entre `testdrive_modal_opened` y `testdrive_scheduled`, por `variant`. | **Reducción ≥ 30.0%** |
| **9 (P)** | **Tasa de Exploración del Catálogo sin Cuenta** | Mide qué proporción de las sesiones que pulsan "Explorar vehículos" llega a ver la ficha de un vehículo, primer paso del recorrido de compra que hoy bloquea el inicio de sesión. | `(Sesiones con ficha vista tras "Explorar vehículos" / Sesiones con clic en "Explorar vehículos") * 100`, por versión (actual vs. nueva); variación = `((P_nueva − P_actual) / P_actual) * 100` | Eventos `explore_clicked` y `vehicle_detail_viewed` registrados en la Landing Page y la web y consolidados desde la base de datos; observación moderada. | **≥ 60.0% y ≥ +30.0% vs. acceso actual** |
| **9 (S)** | **Tasa de Registro ante Acción Protegida** | Verifica que pedir el registro más tarde no impida que el visitante se registre cuando quiere guardar una simulación o contactar a una concesionaria (métrica de resguardo). | `(Sesiones con registro o inicio de sesión completado tras el aviso / Sesiones con aviso de registro) * 100`, por versión | Eventos `auth_prompted` y `auth_completed`, por `trigger`; observación moderada. | **≥ 50.0%** |
| **10 (P)** | **Tasa de Pre-evaluación Completada con Perfil Completo** | Mide si la precarga desde el perfil evita que el comprador abandone el formulario. | `(Pre-evaluaciones completadas con datos precargados / Pre-evaluaciones iniciadas con datos precargados) * 100` | Eventos `preeval_started` (con `prefilled = true`) y `preeval_completed`, comparados con el grupo de control (perfil vacío). | **≥ 70.0%** |
| **10 (S)** | **Reducción del Tiempo de Pre-evaluación** | Cuantifica el esfuerzo ahorrado gracias a la precarga. | `((T_vacío − T_completo) / T_vacío) * 100`, con T = promedio de `elapsed_seconds` en `preeval_completed` | Marcas de tiempo por sesión moderada, con orden alternado y segmentación por plataforma. | **Reducción ≥ 30.0%** |
| **6 (P)** | **Tasa de Ficha a Simulación** | Mide qué proporción de las sesiones que ven la ficha de un vehículo inicia una simulación. Es la conversión central del catálogo y no existe línea base. | `(Sesiones con ficha vista y simulación iniciada / Sesiones con ficha vista) * 100`, calculada por versión (actual vs. nueva) y por plataforma | Eventos `vehicle_detail_viewed` y `simulation_started` registrados en web y móvil y consolidados desde la base de datos; observación moderada. | **≥ 40.0%** |
| **6 (S)** | **Variación de Clientes que Simulan desde la Ficha** | Compara la proporción de sesiones que inician una simulación con la ficha nueva frente a la ficha actual. | `((P_nueva − P_actual) / P_actual) * 100`, donde P es la Tasa de Ficha a Simulación de cada versión | Observación moderada con 12 a 16 compradores (web y móvil), registrando quién simula y en cuánto tiempo, para cada versión. | **≥ +20.0%** |
| **7 (P)** | **Tasa de Apertura de la Proyección de Depreciación** | Mide si el comprador encuentra y abre la proyección desde la ficha, condición previa para que aporte valor. | `(Sesiones con proyección abierta desde la ficha / Sesiones con ficha vista) * 100`, calculada por versión (actual vs. nueva) | Eventos `depreciation_opened` (con `origin` = `detail_summary` o `detail_button`) y `vehicle_detail_viewed` en la web; observación moderada. | **≥ 30.0%** |
| **7 (S)** | **Variación de Compradores que Abren la Proyección** | Compara la proporción de compradores que abren la proyección con la ficha nueva frente al acceso actual. | `((P_nueva − P_actual) / P_actual) * 100`, donde P es la Tasa de Apertura de cada versión | Observación moderada con 8 a 10 compradores, registrando quién abre la proyección, para cada versión. | **≥ +25.0%** |
| **8 (P)** | **Tasa de Agendamiento de Test Drive** | Mide qué proporción de los compradores que ven un vehículo habilitado agenda una prueba de manejo, señal de intención de compra. | `(Compradores únicos con test drive agendado / Compradores únicos con ficha vista de un vehículo habilitado) * 100`, por versión; variación = `((P_nueva − P_actual) / P_actual) * 100` | Registros de `testdrive_scheduled` y `vehicle_detail_viewed` en la base de datos durante las sesiones moderadas, por `variant`. | **≥ 50.0% y ≥ +30.0% vs. formulario actual** |
| **8 (S)** | **Reducción del Tiempo para Agendar** | Cuantifica el esfuerzo que ahorran los horarios sugeridos frente a escribir fecha, hora y notas. | `((T_actual − T_nueva) / T_actual) * 100`, con T = promedio de `elapsed_seconds` en `testdrive_scheduled` | Marcas de tiempo por sesión moderada entre `testdrive_modal_opened` y `testdrive_scheduled`, por `variant`. | **Reducción ≥ 30.0%** |
| **9 (P)** | **Tasa de Exploración del Catálogo sin Cuenta** | Mide qué proporción de las sesiones que pulsan "Explorar vehículos" llega a ver la ficha de un vehículo, primer paso del recorrido de compra que hoy bloquea el inicio de sesión. | `(Sesiones con ficha vista tras "Explorar vehículos" / Sesiones con clic en "Explorar vehículos") * 100`, por versión (actual vs. nueva); variación = `((P_nueva − P_actual) / P_actual) * 100` | Eventos `explore_clicked` y `vehicle_detail_viewed` registrados en la Landing Page y la web y consolidados desde la base de datos; observación moderada. | **≥ 60.0% y ≥ +30.0% vs. acceso actual** |
| **9 (S)** | **Tasa de Registro ante Acción Protegida** | Verifica que pedir el registro más tarde no impida que el visitante se registre cuando quiere guardar una simulación o contactar a una concesionaria (métrica de resguardo). | `(Sesiones con registro o inicio de sesión completado tras el aviso / Sesiones con aviso de registro) * 100`, por versión | Eventos `auth_prompted` y `auth_completed`, por `trigger`; observación moderada. | **≥ 50.0%** |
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
* **Compradores que ven un vehículo habilitado, pruebas de manejo agendadas y tiempo hasta la confirmación, por versión del agendamiento:** Datos para la Tasa de Agendamiento, su variación frente al formulario actual y la reducción del tiempo para agendar.
* **Sesiones que pulsan "Explorar vehículos", sesiones con ficha vista y sesiones con registro o inicio de sesión completado tras el aviso, por versión del acceso (actual o nueva):** Datos para la Tasa de Exploración del Catálogo sin Cuenta, su variación frente al acceso actual y la Tasa de Registro ante Acción Protegida.
* **Pre-evaluaciones iniciadas y completadas con y sin datos precargados, y tiempo de completado por grupo:** Datos para la Tasa de Pre-evaluación Completada con Perfil Completo y la reducción del tiempo.
* **Sesiones con ficha vista, sesiones con simulación iniciada, versión de la ficha (actual o nueva) y plataforma de origen (web o móvil):** Datos para la Tasa de Ficha a Simulación y su variación frente a la ficha actual.
* **Sesiones con ficha vista y sesiones con proyección de depreciación abierta, por versión de la ficha (actual o nueva):** Datos para la Tasa de Apertura de la Proyección y su variación frente al acceso actual.
* **Compradores que ven un vehículo habilitado, pruebas de manejo agendadas y tiempo hasta la confirmación, por versión del agendamiento:** Datos para la Tasa de Agendamiento, su variación frente al formulario actual y la reducción del tiempo para agendar.
* **Sesiones que pulsan "Explorar vehículos", sesiones con ficha vista y sesiones con registro o inicio de sesión completado tras el aviso, por versión del acceso (actual o nueva):** Datos para la Tasa de Exploración del Catálogo sin Cuenta, su variación frente al acceso actual y la Tasa de Registro ante Acción Protegida.
* **Pre-evaluaciones iniciadas y completadas con y sin datos precargados, y tiempo de completado por grupo:** Datos para la Tasa de Pre-evaluación Completada con Perfil Completo y la reducción del tiempo.

### 8.2.4. Conditions

* **Condición Experimental (Grupo Expuesto):** Segmento de clientes y concesionarias que usa las funcionalidades nuevas de SmartFinance Drive: la pre-evaluación previa a la simulación con cuota máxima precargada, el envío a evaluación desde el cuadro multi-banco, el piloto de membresía con el botón "Solicitar demo", y el resumen semanal de estadísticas por vehículo. Para el experimento 5, concesionarias que realizan las cuatro tareas de gestión de inventario desde el panel web: publicar un vehículo (US-13), consultar sus vehículos publicados (US-11), editar el precio de un vehículo propio (US-14) y eliminar un vehículo propio (US-15). Para el experimento 6, compradores que usan la ficha con selectores de plazo y cuota inicial y el botón "Simular con estos valores", en web o en móvil. Para el experimento 7, compradores que ven la ficha con el resumen de depreciación y el enlace a la proyección completa. Para el experimento 8, compradores que agendan la prueba de manejo con horarios sugeridos y reciben un recordatorio por correo, en un entorno de pruebas. Para el experimento 9, visitantes sin cuenta que exploran el catálogo y las fichas como invitados y se registran solo al guardar una simulación o contactar a una concesionaria. Para el experimento 10, compradores cuyo perfil ya tiene DNI e ingresos completos antes de la pre-evaluación. Para los experimentos 1 a 4, se mantienen las condiciones experimentales descritas en sus respectivas hipótesis.
* **Condición de Control (Grupo Base):** Segmento que usa la versión actual de la plataforma, en la que el cliente simula directamente sin pre-evaluación, debe volver a simular para enviar su oferta desde el cuadro multi-banco, la concesionaria opera sin resumen de estadísticas (línea base de la semana previa) y no existe un piloto de membresía. Para el experimento 6, el grupo de control usa la ficha actual con cuota fija y sin acceso directo al simulador; para el experimento 7, la ficha actual con el botón "Ver Proyección de Depreciación"; para el experimento 8, el formulario actual de agendamiento sin recordatorio; para el experimento 9, el botón "Explorar vehículos" que lleva al inicio de sesión antes de mostrar el catálogo; y para el experimento 10, el comprador con perfil vacío que escribe sus datos dentro de la pre-evaluación. En los experimentos 3 y 5, que son pruebas de validación sin control paralelo, el resultado se compara contra el umbral definido en sus respectivas hipótesis.
* **Condición Experimental (Grupo Expuesto):** Segmento de clientes y concesionarias que usa las funcionalidades nuevas de SmartFinance Drive: la pre-evaluación previa a la simulación con cuota máxima precargada, el envío a evaluación desde el cuadro multi-banco, el piloto de membresía con el botón "Solicitar demo", y el resumen semanal de estadísticas por vehículo. Para el experimento 5, concesionarias que realizan las cuatro tareas de gestión de inventario desde el panel web: publicar un vehículo (US-13), consultar sus vehículos publicados (US-11), editar el precio de un vehículo propio (US-14) y eliminar un vehículo propio (US-15). Para el experimento 6, compradores que usan la ficha con selectores de plazo y cuota inicial y el botón "Simular con estos valores", en web o en móvil. Para el experimento 7, compradores que ven la ficha con el resumen de depreciación y el enlace a la proyección completa. Para el experimento 8, compradores que agendan la prueba de manejo con horarios sugeridos y reciben un recordatorio por correo, en un entorno de pruebas. Para el experimento 9, visitantes sin cuenta que exploran el catálogo y las fichas como invitados y se registran solo al guardar una simulación o contactar a una concesionaria. Para el experimento 10, compradores cuyo perfil ya tiene DNI e ingresos completos antes de la pre-evaluación. Para los experimentos 1 a 4, se mantienen las condiciones experimentales descritas en sus respectivas hipótesis.
* **Condición de Control (Grupo Base):** Segmento que usa la versión actual de la plataforma, en la que el cliente simula directamente sin pre-evaluación, debe volver a simular para enviar su oferta desde el cuadro multi-banco, la concesionaria opera sin resumen de estadísticas (línea base de la semana previa) y no existe un piloto de membresía. Para el experimento 6, el grupo de control usa la ficha actual con cuota fija y sin acceso directo al simulador; para el experimento 7, la ficha actual con el botón "Ver Proyección de Depreciación"; para el experimento 8, el formulario actual de agendamiento sin recordatorio; para el experimento 9, el botón "Explorar vehículos" que lleva al inicio de sesión antes de mostrar el catálogo; y para el experimento 10, el comprador con perfil vacío que escribe sus datos dentro de la pre-evaluación. En los experimentos 3 y 5, que son pruebas de validación sin control paralelo, el resultado se compara contra el umbral definido en sus respectivas hipótesis.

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
| **Experimento 8: Horarios sugeridos y recordatorio de test drive** | Creemos que los horarios sugeridos y el recordatorio harán que más compradores agenden. Sabremos que esto es cierto cuando el 50% de quienes ven una ficha habilitada con la versión nueva agenden una prueba de manejo. | Menos del 25%. | Entre 25% y 49%. | **50%.** | Más del 65%. (X) |
| **Experimento 9: Catálogo sin cuenta** | Creemos que ver el catálogo sin cuenta hará que más visitantes lleguen a un vehículo. Sabremos que esto es cierto cuando el 60% de las sesiones que pulsan "Explorar vehículos" vean al menos una ficha con la versión nueva. | Menos del 40%. | Entre 40% y 59%. | **60%.** | Más del 75%. (X) |
| **Experimento 10: Perfil completo y precarga** | Creemos que la precarga desde el perfil reduce el abandono de la pre-evaluación. Sabremos que esto es cierto cuando el 70% de quienes tienen perfil completo terminen la pre-evaluación. | Menos del 50%. | Entre 50% y 69%. | **70%.** | Más del 85%. (X) |
| **Experimento 6: Ficha con cuota ajustable (web y móvil)** | Creemos que la cuota ajustable y el simulador precargado convertirán la exploración en simulaciones. Sabremos que esto es cierto cuando el 40% de las sesiones con ficha vista inicien una simulación con la versión nueva. | Menos del 20%. | Entre 20% y 39%. | **40%.** | Más del 55%. (X) |
| **Experimento 7: Resumen de depreciación en la ficha** | Creemos que el resumen en la ficha hará visible la proyección de depreciación. Sabremos que esto es cierto cuando el 30% de quienes ven la ficha abran la proyección. | Menos del 15%. | Entre 15% y 29%. | **30%.** | Más del 45%. (X) |
| **Experimento 8: Horarios sugeridos y recordatorio de test drive** | Creemos que los horarios sugeridos y el recordatorio harán que más compradores agenden. Sabremos que esto es cierto cuando el 50% de quienes ven una ficha habilitada con la versión nueva agenden una prueba de manejo. | Menos del 25%. | Entre 25% y 49%. | **50%.** | Más del 65%. (X) |
| **Experimento 9: Catálogo sin cuenta** | Creemos que ver el catálogo sin cuenta hará que más visitantes lleguen a un vehículo. Sabremos que esto es cierto cuando el 60% de las sesiones que pulsan "Explorar vehículos" vean al menos una ficha con la versión nueva. | Menos del 40%. | Entre 40% y 59%. | **60%.** | Más del 75%. (X) |
| **Experimento 10: Perfil completo y precarga** | Creemos que la precarga desde el perfil reduce el abandono de la pre-evaluación. Sabremos que esto es cierto cuando el 70% de quienes tienen perfil completo terminen la pre-evaluación. | Menos del 50%. | Entre 50% y 69%. | **70%.** | Más del 85%. (X) |

### 8.2.6. Methods Selection

| Herramienta | Precio | Capacidad de Análisis | Sencillez | Ventajas para SmartFinance Drive |
| --- | --- | --- | --- | --- |
| **Google Lighthouse** | Acceso gratuito. | Auditorías automatizadas de rendimiento, accesibilidad y buenas prácticas de la versión web. | Ejecución sencilla desde Chrome DevTools. | Verifica que la pre-evaluación, el simulador, el cuadro multi-banco, el catálogo y la ficha carguen con rapidez en el celular, para que la lentitud técnica no se confunda con abandono por desconfianza. |
| **Google Analytics 4** | Acceso gratuito. | Rastreo de eventos personalizados y de embudos de conversión en la web. | Nivel de aprendizaje moderado. | Permite medir el recorrido del cliente (catálogo, ficha, pre-evaluación, simulación guardada y envío a evaluación) y calcular la Tasa de Guardado, la Tasa de Envío a Evaluación y la Tasa de Ficha a Simulación. |
| **Registros del backend (base de datos propia)** | Incluido en la infraestructura existente. | Conteo exacto de simulaciones, envíos a evaluación, acciones de concesionarias, registros de cambios en publicaciones y citas de prueba de manejo. | Consultas directas sin configuración adicional. | Es la fuente más confiable para las métricas de los experimentos 2, 4, 5 y 8, incluidos los registros de publicación, edición y eliminación de vehículos y las citas de prueba de manejo. |
| **Google Lighthouse** | Acceso gratuito. | Auditorías automatizadas de rendimiento, accesibilidad y buenas prácticas de la versión web. | Ejecución sencilla desde Chrome DevTools. | Verifica que la pre-evaluación, el simulador, el cuadro multi-banco, el catálogo y la ficha carguen con rapidez en el celular, para que la lentitud técnica no se confunda con abandono por desconfianza. |
| **Google Analytics 4** | Acceso gratuito. | Rastreo de eventos personalizados y de embudos de conversión en la web. | Nivel de aprendizaje moderado. | Permite medir el recorrido del cliente (catálogo, ficha, pre-evaluación, simulación guardada y envío a evaluación) y calcular la Tasa de Guardado, la Tasa de Envío a Evaluación y la Tasa de Ficha a Simulación. |
| **Registros del backend (base de datos propia)** | Incluido en la infraestructura existente. | Conteo exacto de simulaciones, envíos a evaluación, acciones de concesionarias, registros de cambios en publicaciones y citas de prueba de manejo. | Consultas directas sin configuración adicional. | Es la fuente más confiable para las métricas de los experimentos 2, 4, 5 y 8, incluidos los registros de publicación, edición y eliminación de vehículos y las citas de prueba de manejo. |

### 8.2.7. Data Analytics: Goals, KPIs and Metrics Selection

Dado que SmartFinance Drive se usa principalmente desde el celular, la calidad técnica de la web es una condición necesaria para que el abandono medido en los experimentos se deba a la propuesta y no a fallas técnicas. Se ejecutó una auditoría con Google Lighthouse en perfil móvil emulado (4G lento) sobre la pantalla pública de inicio de sesión:

* **Ruta bajo evaluación:** `https://smartfinance-drive-webapp.vercel.app/` (Perfil Móvil)
* **Performance (Rendimiento):** 97/100. FCP y LCP de 1.5 s, TBT de 110 ms y CLS de 0.001, dentro del rango óptimo.
* **Accessibility (Accesibilidad):** 88/100. Se detectaron contraste insuficiente y ausencia de un *main landmark*, puntos que se corregirán.
* **Best Practices (Buenas Prácticas):** 100/100. Cumple las verificaciones de seguridad y compatibilidad evaluadas.
* **SEO:** 91/100. Solo se identificó la falta de meta descripción.

### 8.2.8. Web and Mobile Tracking Plan.

Para SmartFinance Drive, el objetivo del plan de seguimiento es medir el comportamiento real de compradores y concesionarias en la aplicación web (Vue.js), la Landing Page y la aplicación móvil, de modo que las diez hipótesis de 8.2.1 se evalúen con datos y no con suposiciones. Hoy solo existen estadísticas por vehículo para la concesionaria; no se mide el recorrido del cliente entre búsqueda, detalle, pre-evaluación, simulación y envío a evaluación (ver 8.1.1). Este plan cubre ese vacío.
Para SmartFinance Drive, el objetivo del plan de seguimiento es medir el comportamiento real de compradores y concesionarias en la aplicación web (Vue.js), la Landing Page y la aplicación móvil, de modo que las diez hipótesis de 8.2.1 se evalúen con datos y no con suposiciones. Hoy solo existen estadísticas por vehículo para la concesionaria; no se mide el recorrido del cliente entre búsqueda, detalle, pre-evaluación, simulación y envío a evaluación (ver 8.1.1). Este plan cubre ese vacío.

El plan se ejecuta en dos etapas, igual que las condiciones de 8.2.4:

1. **Implementación inicial (línea base):** se instrumenta la plataforma *antes* de activar las funcionalidades nuevas, para obtener la línea base (recorrido directo sin pre-evaluación, cuadro multi-banco actual, semana previa al piloto de concesionarias, conversión actual de ficha a simulación en web y móvil, acceso actual a la proyección de depreciación, agendamiento actual de pruebas de manejo y paso actual de la Landing Page al inicio de sesión).
1. **Implementación inicial (línea base):** se instrumenta la plataforma *antes* de activar las funcionalidades nuevas, para obtener la línea base (recorrido directo sin pre-evaluación, cuadro multi-banco actual, semana previa al piloto de concesionarias, conversión actual de ficha a simulación en web y móvil, acceso actual a la proyección de depreciación, agendamiento actual de pruebas de manejo y paso actual de la Landing Page al inicio de sesión).
2. **Seguimiento continuo:** se activan las funcionalidades experimentales y se compara contra la línea base con los mismos eventos, las mismas fórmulas y la misma fuente de datos.

**Principios del plan**

- **Una sola definición por métrica.** Cada evento se vincula con una métrica de 8.2.2 (P = primaria, S = secundaria). Si un evento no alimenta ninguna métrica, no se registra (se evitan métricas de vanidad).
- **Doble fuente.** Los eventos de producto se guardan en la base de datos propia (fuente oficial, tabla `experiment_events`) y los eventos de navegación web se espejan en Google Analytics 4. Si ambas fuentes difieren, prevalece la base de datos.
- **Sin datos sensibles en analítica.** Los ingresos, deudas, DNI, RUC y correos **nunca** se envían como parámetros de eventos ni a GA4. Solo se envían categorías derivadas (por ejemplo, `risk_tier` y rango de DTI). El texto libre que escriba un usuario tampoco se registra, porque puede contener datos personales. Esto respeta la Ley N.° 29733 de Protección de Datos Personales y la responsabilidad ética declarada en el Student Outcome 4.
- **Sin datos sensibles en analítica.** Los ingresos, deudas, DNI, RUC y correos **nunca** se envían como parámetros de eventos ni a GA4. Solo se envían categorías derivadas (por ejemplo, `risk_tier` y rango de DTI). El texto libre que escriba un usuario tampoco se registra, porque puede contener datos personales. Esto respeta la Ley N.° 29733 de Protección de Datos Personales y la responsabilidad ética declarada en el Student Outcome 4.
- **Identificadores seudonimizados.** `user_hash` es un hash con sal del `userId`; los eventos de visitantes anónimos usan `anonymous_id` (cookie de primera parte) y solo se activan tras aceptar el aviso de cookies.
- **Variante explícita.** Cada evento de los experimentos con versión de control (1, 2, 6, 7, 8, 9 y 10) lleva `variant` (`control` o `treatment`), asignada por el moderador o por paridad del código de participante, con orden alternado.
- **Variante explícita.** Cada evento de los experimentos con versión de control (1, 2, 6, 7, 8, 9 y 10) lleva `variant` (`control` o `treatment`), asignada por el moderador o por paridad del código de participante, con orden alternado.

**Herramientas**

| Herramienta | Plataforma | Uso en el plan |
|---|---|---|
| Google Analytics 4 | Web y Landing Page | Embudos de navegación, eventos personalizados, DebugView para validar la instrumentación. |
| Tabla `experiment_events` (PostgreSQL en Aiven) | Backend | Fuente oficial de eventos de producto; se llena desde `POST /api/v1/analytics/events` y desde los servicios del backend. |
| Capa `EventTracker` | App móvil | Envía los eventos móviles al mismo endpoint del backend (sin SDK de terceros, para mantener un solo almacén). |
| Brevo | Backend | Registro de envío del resumen semanal (Experimento 4) y del recordatorio de test drive (Experimento 8). |
| Capa `EventTracker` | App móvil | Envía los eventos móviles al mismo endpoint del backend (sin SDK de terceros, para mantener un solo almacén). |
| Brevo | Backend | Registro de envío del resumen semanal (Experimento 4) y del recordatorio de test drive (Experimento 8). |
| Google Lighthouse | Web | Verifica que la lentitud técnica no se confunda con abandono (ver 8.2.7). |
| Hoja de verificación de sesiones moderadas | Manual | Registro de tareas, asistencia y errores del Experimento 5, y marcas de tiempo de los experimentos 1, 6, 7, 8, 9 y 10. |
| Hoja de verificación de sesiones moderadas | Manual | Registro de tareas, asistencia y errores del Experimento 5, y marcas de tiempo de los experimentos 1, 6, 7, 8, 9 y 10. |

**Estructura común de todo evento**

| Campo | Descripción |
|---|---|
| `event_name` | Nombre en `snake_case` (catálogo siguiente). |
| `occurred_at` | Marca de tiempo UTC. |
| `platform` | `web`, `landing` o `mobile`. |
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
| `preeval_started` | web | El comprador abre el formulario de pre-evaluación. | `vehicle_id`, `prefilled` (bool) | 1 (P) denominador, 10 (P) |
| `preeval_completed` | web | La pre-evaluación devuelve score y capacidad máxima. | `risk_tier`, `dti_bucket` (≤30 / 30–45 / >45), `elapsed_seconds` | 1 (P), 10 (P), 10 (S) |
| `preeval_abandoned` | web | El comprador sale del formulario sin completarlo. | `last_field_touched` (solo nombre del campo) | 1 (P) diagnóstico |
| `simulation_started` | web, mobile | El comprador inicia una simulación. | `vehicle_id`, `prefilled_max_installment` (bool) | 1 (S), 6 (P), 9 (P) |
| `simulation_saved` | web, mobile | El comprador guarda una simulación. | `simulation_id`, `term_months`, `elapsed_seconds` desde `journey_started` | 1 (P) numerador, 1 (S), 2 (P) denominador |
| `simulation_started` | web, mobile | El comprador inicia una simulación. | `vehicle_id`, `prefilled_max_installment` (bool) | 1 (S), 6 (P), 9 (P) |
| `simulation_saved` | web, mobile | El comprador guarda una simulación. | `simulation_id`, `term_months`, `elapsed_seconds` desde `journey_started` | 1 (P) numerador, 1 (S), 2 (P) denominador |

**Experimento 2: Envío desde el comparador multi-banco**

| Evento | Plataforma | Se dispara cuando | Parámetros | Métrica |
|---|---|---|---|---|
| `comparison_viewed` | web | Se muestra el cuadro de cotizaciones multi-banco. | `bank_count`, `simulation_id` | 2 (S) |
| `simulation_submitted` | web | La simulación se envía a evaluación de una entidad financiera. | `simulation_id`, `financial_entity_id`, `origin` (`comparison_table` o `simulation_detail`), `elapsed_seconds` | 2 (P) numerador, 2 (S) |
| `evaluation_result_viewed` | web, mobile | El comprador ve el resultado oficial. | `status` (`approved` o `rejected`) | Seguimiento |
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
| `vehicle_detail_viewed` | web, mobile | Se abre la ficha de un vehículo. | `vehicle_id`, `source` (`catalog`, `compare`, `dealer_page`), `is_guest` (bool) | 6 (P) denominador, 7 (P), 8 (P), 9 (P) numerador |
| `fee_estimator_adjusted` | web, mobile | El comprador cambia el plazo o la cuota inicial en la ficha (solo versión nueva). | `vehicle_id`, `term_months`, `down_payment_pct` | 6 (P) diagnóstico |
| `simulate_clicked` | web, mobile | El comprador presiona "Simular con estos valores" en la ficha (versión nueva) o "Simular" en el comparador. | `vehicle_id`, `origin` (`detail` o `compare`) | 6 (P) |

**Experimento 7: Resumen de depreciación en la ficha**

| Evento | Plataforma | Se dispara cuando | Parámetros | Métrica |
|---|---|---|---|---|
| `depreciation_summary_viewed` | web | El resumen de depreciación entra en el viewport de la ficha (solo versión nueva). | `vehicle_id` | 7 (P) diagnóstico |
| `depreciation_opened` | web | El comprador abre la proyección. | `vehicle_id`, `origin` (`detail_summary`, `detail_button` o `sidebar`) | 7 (P), 7 (S) |
| `depreciation_calculated` | web | La plataforma genera la proyección. | `vehicle_condition` (`new` o `used`), `horizon_years` | Seguimiento |

**Experimento 8: Horarios sugeridos y recordatorio de test drive**

| Evento | Plataforma | Se dispara cuando | Parámetros | Métrica |
|---|---|---|---|---|
| `testdrive_modal_opened` | web | El comprador abre el agendamiento. | `vehicle_id` | 8 (S) inicio del tiempo |
| `testdrive_slot_selected` | web | El comprador elige un horario sugerido o uno propio (solo versión nueva). | `vehicle_id`, `slot_type` (`suggested` o `custom`) | 8 (P) diagnóstico |
| `testdrive_scheduled` | web | La cita queda registrada y confirmada. | `vehicle_id`, `dealership_id_hash`, `lead_days`, `slot_type`, `elapsed_seconds` desde `testdrive_modal_opened` | 8 (P) numerador, 8 (S) |
| `testdrive_reminder_sent` | backend | Se envía el recordatorio por correo (solo versión nueva). | `testdrive_id`, `has_date_time_place` (bool) | 8 (P) control de entrega |

**Experimento 9: Catálogo sin cuenta**

| Evento | Plataforma | Se dispara cuando | Parámetros | Métrica |
|---|---|---|---|---|
| `explore_clicked` | landing | El visitante pulsa "Explorar vehículos". | `entry_point` | 9 (P) denominador |
| `auth_prompted` | web | La plataforma pide registrarse o iniciar sesión. | `trigger` (`login_wall`, `save_simulation` o `contact_dealer`) | 9 (S) denominador |
| `auth_completed` | web | El visitante completa el registro o el inicio de sesión tras el aviso. | `trigger`, `method` (`login` o `signup`) | 9 (S) numerador |

El numerador de 9 (P) es el evento `vehicle_detail_viewed`, que registra si la ficha se abrió como invitado (`is_guest`).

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
| 8 (P) Tasa de Agendamiento | Compradores únicos con `testdrive_scheduled` ÷ compradores únicos con `vehicle_detail_viewed` de vehículos habilitados × 100, por `variant`; variación = (P_nueva − P_actual) ÷ P_actual × 100 |
| 8 (S) Reducción del tiempo para agendar | (T_actual − T_nueva) ÷ T_actual × 100, con T = promedio de `elapsed_seconds` en `testdrive_scheduled`, por `variant` |
| 9 (P) Exploración del catálogo sin cuenta | `COUNT(DISTINCT session_id)` con `explore_clicked` y `vehicle_detail_viewed` posterior ÷ `COUNT(DISTINCT session_id)` con `explore_clicked` × 100, por `variant`; variación = (P_nueva − P_actual) ÷ P_actual × 100 |
| 9 (S) Registro ante acción protegida | `COUNT(DISTINCT session_id)` con `auth_prompted` y `auth_completed` posterior (mismo `trigger`) ÷ `COUNT(DISTINCT session_id)` con `auth_prompted` × 100, por `variant` |
| 10 (P) Pre-evaluación completada con perfil completo | `COUNT(DISTINCT session_id)` con `preeval_completed` y `prefilled = true` ÷ `COUNT(DISTINCT session_id)` con `preeval_started` y `prefilled = true` × 100 |
| 10 (S) Reducción del tiempo de pre-evaluación | (T_control − T_treatment) ÷ T_control × 100, con T = promedio de `elapsed_seconds` en `preeval_completed`, por `variant` |
| 6 (P) Tasa de Ficha a Simulación | `COUNT(DISTINCT session_id)` con `vehicle_detail_viewed` y `simulation_started` posterior ÷ `COUNT(DISTINCT session_id)` con `vehicle_detail_viewed` × 100, por `variant` y `platform` |
| 6 (S) Variación de clientes que simulan | (P_nueva − P_actual) ÷ P_actual × 100, con P = Tasa de Ficha a Simulación de cada `variant` |
| 7 (P) Tasa de Apertura de la Proyección | `COUNT(DISTINCT session_id)` con `depreciation_opened` (`origin` = `detail_summary` o `detail_button`) ÷ `COUNT(DISTINCT session_id)` con `vehicle_detail_viewed` × 100, por `variant` |
| 7 (S) Variación de compradores que abren la proyección | (P_nueva − P_actual) ÷ P_actual × 100, con P = Tasa de Apertura de cada `variant` |
| 8 (P) Tasa de Agendamiento | Compradores únicos con `testdrive_scheduled` ÷ compradores únicos con `vehicle_detail_viewed` de vehículos habilitados × 100, por `variant`; variación = (P_nueva − P_actual) ÷ P_actual × 100 |
| 8 (S) Reducción del tiempo para agendar | (T_actual − T_nueva) ÷ T_actual × 100, con T = promedio de `elapsed_seconds` en `testdrive_scheduled`, por `variant` |
| 9 (P) Exploración del catálogo sin cuenta | `COUNT(DISTINCT session_id)` con `explore_clicked` y `vehicle_detail_viewed` posterior ÷ `COUNT(DISTINCT session_id)` con `explore_clicked` × 100, por `variant`; variación = (P_nueva − P_actual) ÷ P_actual × 100 |
| 9 (S) Registro ante acción protegida | `COUNT(DISTINCT session_id)` con `auth_prompted` y `auth_completed` posterior (mismo `trigger`) ÷ `COUNT(DISTINCT session_id)` con `auth_prompted` × 100, por `variant` |
| 10 (P) Pre-evaluación completada con perfil completo | `COUNT(DISTINCT session_id)` con `preeval_completed` y `prefilled = true` ÷ `COUNT(DISTINCT session_id)` con `preeval_started` y `prefilled = true` × 100 |
| 10 (S) Reducción del tiempo de pre-evaluación | (T_control − T_treatment) ÷ T_control × 100, con T = promedio de `elapsed_seconds` en `preeval_completed`, por `variant` |

**Etapa 1: Implementación inicial**

- **Recopilación:** número de usuarios activos, duración de sesión, recorrido búsqueda → detalle → simulación → guardado, y uso actual del cuadro multi-banco (versión de control).
- **Línea base de concesionarias:** simulaciones por vehículo de la semana previa al piloto, tomadas del panel de métricas (US-11).
- **Línea base del comprador:** conversión actual de ficha a simulación por plataforma (web y móvil), aperturas actuales de la proyección de depreciación, pruebas de manejo ya agendadas con el formulario actual y visitantes que pulsan "Explorar vehículos" y llegan al inicio de sesión, durante las dos semanas previas a la activación de los experimentos 6 a 9. En esta etapa la ficha, el agendamiento y el acceso al catálogo se mantienen en su versión actual (control).
- **Línea base del comprador:** conversión actual de ficha a simulación por plataforma (web y móvil), aperturas actuales de la proyección de depreciación, pruebas de manejo ya agendadas con el formulario actual y visitantes que pulsan "Explorar vehículos" y llegan al inicio de sesión, durante las dos semanas previas a la activación de los experimentos 6 a 9. En esta etapa la ficha, el agendamiento y el acceso al catálogo se mantienen en su versión actual (control).
- **Validación de la instrumentación (criterio de salida):** antes de abrir las sesiones con participantes se ejecutan 5 recorridos internos completos y se comprueba en GA4 DebugView y en `experiment_events` que cada evento del catálogo aparece una sola vez, con sus parámetros y sin datos sensibles.

**Etapa 2: Seguimiento continuo**

- **Métricas casi en tiempo real:** consultas sobre `experiment_events` (vista `v_experiment_funnel`) y reportes de GA4.
- **Segmentación:** por rol (comprador, concesionaria de nuevos, concesionaria de usados), por plataforma (web o móvil) y por variante.
- **Segmentación:** por rol (comprador, concesionaria de nuevos, concesionaria de usados), por plataforma (web o móvil) y por variante.
- **Retención:** el comprador que vuelve a la app móvil en 7 días (`app_opened` con `is_returning = true`) y la concesionaria que mantiene acciones semanales durante las 3 semanas del piloto.
- **Informes:** un reporte semanal del equipo con las métricas primarias y secundarias, contrastadas con la escala de 8.2.5, y las decisiones (escalar, iterar o descartar) alimentan la toma de decisiones del equipo y la evolución del backlog de experimentos.

**Plan de control de calidad de los datos**

| Riesgo | Control |
|---|---|
| Eventos duplicados por recargas del navegador | Idempotencia por `session_id` + `event_name` + `occurred_at` (segundo) en el backend. |
| Fuga de datos personales | Lista blanca de propiedades en el endpoint; todo campo fuera de la lista se descarta y se registra una advertencia. El texto libre de los usuarios y los valores del perfil nunca se almacenan en la analítica. |
| Fuga de datos personales | Lista blanca de propiedades en el endpoint; todo campo fuera de la lista se descarta y se registra una advertencia. El texto libre de los usuarios y los valores del perfil nunca se almacenan en la analítica. |
| Muestras pequeñas (6 a 20 participantes) | Los resultados se tratan como exploratorios (ver 8.2.5); se reportan conteos absolutos junto con los porcentajes. |
| Lentitud técnica confundida con abandono | Auditoría Lighthouse antes y durante el experimento (8.2.7). |
| Comparar web y móvil con sesiones de distinta duración o contexto | Se alterna el orden de plataforma entre participantes y se reporta cada plataforma por separado (Experimento 6). |
| Citas de prueba creadas en las sesiones que llegan a una concesionaria real | Las sesiones usan un entorno de pruebas con una concesionaria ficticia y las citas no se notifican (Experimento 8). |
| Fallas técnicas de la plataforma confundidas con abandono (404 al recargar, espera sin mensaje) | Se corrigen antes de las sesiones (US-50) y se comprueban con un recorrido interno y con Lighthouse. |
| Comparar web y móvil con sesiones de distinta duración o contexto | Se alterna el orden de plataforma entre participantes y se reporta cada plataforma por separado (Experimento 6). |
| Citas de prueba creadas en las sesiones que llegan a una concesionaria real | Las sesiones usan un entorno de pruebas con una concesionaria ficticia y las citas no se notifican (Experimento 8). |
| Fallas técnicas de la plataforma confundidas con abandono (404 al recargar, espera sin mensaje) | Se corrigen antes de las sesiones (US-50) y se comprueban con un recorrido interno y con Lighthouse. |

---

## 8.3. Experimentation

### 8.3.1. To-Be User Stories.

Las To-Be User Stories traducen los diez experimentos de 8.1.5 y 8.2 en funcionalidades concretas, en la instrumentación necesaria para medirlos y en las correcciones derivadas de la auditoría de experiencias de usuario recibida (6.4.2). Usan el prefijo US y continúan la numeración del Capítulo III (US-01 a US-22) desde US-23; reemplazan los identificadores UA del Avance 2, que se renumeran. La Epic EX06 del Avance 2 (instrumentación) pasa a ser EX11, porque EX06 corresponde ahora al Experimento 6. Los hallazgos de la auditoría se agrupan en cinco historias de la Epic EX12, salvo el problema 14 (catálogo cerrado a quien no tiene cuenta), que se valida como el Experimento 9 (Epic EX09). Los escenarios usan el formato Dado/Cuando/Entonces del Capítulo III. Las historias con rol Developer (US-45 a US-49, US-51) son Technical Stories y SP-03 es una Spike Story. Todas las historias de usuario (US-23 a US-54 y SP-03) están dirigidas y se implementan para la versión web (Landing Page web y aplicación web responsiva desarrollada en Vue.js, incluyendo su vista web móvil, soportadas por el backend RESTful en Spring Boot).

| Epic ID | Epic | Experimento | Historias |
|---|---|---|---|
| EX01 | Pre-evaluación y simulación guiada | 1 | US-23, US-24, US-25 |
| EX02 | Envío a evaluación desde el comparador multi-banco | 2 | US-26, US-27 |
| EX03 | Validación de la membresía B2B | 3 | US-28, US-29 |
| EX04 | Insights accionables para concesionarias | 4 | US-30, US-31, US-32 |
| EX05 | Gestión autónoma del inventario | 5 | US-33 |
| EX06 | Ficha con cuota ajustable | 6 | US-34, US-35, US-36 |
| EX07 | Resumen de depreciación en la ficha | 7 | US-37, US-38 |
| EX08 | Prueba de manejo con horarios sugeridos | 8 | US-39, US-40 |
| EX09 | Catálogo sin cuenta | 9 | US-41, US-42 |
| EX10 | Perfil completo y precarga | 10 | US-43, US-44 |
| EX11 | Instrumentación y analítica | 1 a 10 | US-45, US-46, US-47, US-48, US-49, SP-03 |
| EX12 | Estabilidad, accesibilidad y confianza | Transversal (auditoría) | US-50, US-51, US-52, US-53, US-54 |

#### US-23 — Ver la capacidad máxima de endeudamiento antes de simular

| Campo | Detalle |
|---|---|
| Story ID | US-23 |
| User | Comprador |
| Priority | Alta |
| Epic | EX01 |
| Title | Ver la capacidad máxima de endeudamiento antes de simular |
| Description | Como Comprador, quiero ver mi score, mi nivel de riesgo y mi capacidad máxima de endeudamiento antes de simular un crédito en la aplicación web, para saber qué cuota puedo asumir sin probar varias simulaciones. |
| Acceptance Criteria | **Escenario 1 — Pre-evaluación exitosa.** Dado que el comprador tiene sesión activa y ha elegido un vehículo, cuando ingresa sus ingresos mensuales y sus deudas y solicita la pre-evaluación, entonces la plataforma muestra su score, su Risk Tier y su capacidad máxima de endeudamiento. **Escenario 2 — Datos inválidos.** Dado que el comprador completa los datos, cuando ingresa ingresos iguales a cero o valores negativos, entonces la plataforma indica los datos a corregir y no calcula. **Escenario 3 — Transparencia de datos.** Dado que el comprador va a ingresar datos financieros, cuando solicita la pre-evaluación, entonces la plataforma informa para qué se usan sus datos y que la decisión final corresponde a la entidad financiera. |

#### US-24 — Precargar una cuota recomendada en el simulador

| Campo | Detalle |
|---|---|
| Story ID | US-24 |
| User | Comprador |
| Priority | Alta |
| Epic | EX01 |
| Title | Precargar una cuota recomendada en el simulador |
| Description | Como Comprador, quiero que el simulador de la aplicación web parta de una cuota recomendada según mi pre-evaluación, para llegar más rápido a una simulación viable sin comprometer más de lo que puedo pagar. |
| Acceptance Criteria | **Escenario 1 — Precarga.** Dado que el comprador completó la pre-evaluación, cuando abre el simulador, entonces la cuota aparece precargada y editable, y no supera el 30% de su ingreso neto mensual. **Escenario 2 — Alerta de sobreendeudamiento.** Dado que el comprador edita la cuota por encima de su capacidad máxima, cuando calcula la simulación, entonces la plataforma advierte el riesgo de sobreendeudamiento y muestra el costo total del crédito. **Escenario 3 — Versión de control.** Dado que el comprador no realizó la pre-evaluación, cuando abre el simulador, entonces el flujo funciona como la versión actual. |

#### US-25 — Guardar la simulación y registrar el recorrido

| Campo | Detalle |
|---|---|
| Story ID | US-25 |
| User | Comprador |
| Priority | Alta |
| Epic | EX01 |
| Title | Guardar la simulación y registrar el recorrido |
| Description | Como Comprador, quiero guardar mi simulación en la aplicación web, para retomarla después y compararla con otras. |
| Acceptance Criteria | **Escenario 1 — Guardado exitoso.** Dado que el comprador calculó una simulación, cuando solicita guardarla, entonces la plataforma la almacena con fecha y hora y la muestra en su historial. **Escenario 2 — Medición del recorrido.** Dado que la simulación se guardó, cuando el sistema registra el evento, entonces incluye el tiempo transcurrido desde el inicio del recorrido y la variante, sin datos personales. |

#### US-26 — Enviar a evaluación desde el cuadro multi-banco

| Campo | Detalle |
|---|---|
| Story ID | US-26 |
| User | Comprador |
| Priority | Media |
| Epic | EX02 |
| Title | Enviar a evaluación desde el cuadro multi-banco |
| Description | Como Comprador, quiero guardar y enviar a evaluación la oferta que elegí directamente desde el cuadro comparativo en la aplicación web, para no volver a simular. |
| Acceptance Criteria | **Escenario 1 — Envío exitoso.** Dado que el comprador compara cotizaciones de varias entidades, cuando selecciona una oferta y solicita enviarla, entonces la plataforma guarda la simulación y crea la solicitud para la entidad elegida. **Escenario 2 — Falla del envío.** Dado que el comprador intenta enviar, cuando ocurre un error de conexión o de validación, entonces la plataforma informa el motivo y conserva la simulación guardada. **Escenario 3 — Versión de control.** Dado que el comprador está en la versión actual, cuando quiere enviar una oferta, entonces debe volver a simular. **Escenario 4 — Entorno de pruebas.** Dado que la sesión pertenece al experimento, cuando se envía la solicitud, entonces no llega a ninguna entidad financiera real. |

#### US-27 — Ver la confirmación y el estado de la solicitud enviada

| Campo | Detalle |
|---|---|
| Story ID | US-27 |
| User | Comprador |
| Priority | Media |
| Epic | EX02 |
| Title | Ver la confirmación y el estado de la solicitud enviada |
| Description | Como Comprador, quiero ver una confirmación y el estado de mi solicitud en la aplicación web, para saber que la entidad financiera la recibió. |
| Acceptance Criteria | **Escenario 1 — Confirmación.** Dado que el comprador envió su simulación, cuando el envío termina, entonces la plataforma muestra el resumen y la entidad destinataria. **Escenario 2 — Consulta posterior.** Dado que existe una solicitud enviada, cuando el comprador abre su historial, entonces ve el estado actual (pendiente, aprobada o rechazada). |

#### US-28 — Solicitar una demo desde los planes de membresía

| Campo | Detalle |
|---|---|
| Story ID | US-28 |
| User | Visitante (concesionaria) |
| Priority | Alta |
| Epic | EX03 |
| Title | Solicitar una demo desde los planes de membresía |
| Description | Como representante de una concesionaria, quiero solicitar una demo desde la sección de planes en la Landing Page web, para evaluar el piloto de 30 días antes de contratar. |
| Acceptance Criteria | **Escenario 1 — Solicitud de demo.** Dado que el visitante ve los planes con su precio, cuando completa nombre, tipo de concesionaria y correo y envía la solicitud, entonces la plataforma registra la solicitud y confirma su recepción. **Escenario 2 — Datos incompletos.** Dado que el visitante envía la solicitud, cuando falta algún dato obligatorio, entonces la plataforma indica los datos faltantes y no registra la solicitud. **Escenario 3 — Transparencia.** Dado que el visitante consulta el formulario, cuando lo revisa, entonces se le informa que la solicitud no genera ningún cobro ni compromiso. |

#### US-29 — Consultar el precio y el alcance de cada plan de membresía

| Campo | Detalle |
|---|---|
| Story ID | US-29 |
| User | Visitante (concesionaria) |
| Priority | Alta |
| Epic | EX03 |
| Title | Consultar el precio y el alcance de cada plan de membresía |
| Description | Como representante de una concesionaria, quiero ver el precio, el periodo y los beneficios de cada plan en la Landing Page web, para decidir si solicito una demo. |
| Acceptance Criteria | **Escenario 1 — Información del plan.** Dado que el visitante abre la sección de planes, cuando consulta un plan, entonces ve su precio, su periodo de cobro y sus beneficios. **Escenario 2 — Piloto.** Dado que existe un piloto de 30 días, cuando el visitante consulta el plan, entonces se indican su duración y sus condiciones. |

#### US-30 — Recibir un resumen semanal de estadísticas por vehículo

| Campo | Detalle |
|---|---|
| Story ID | US-30 |
| User | Concesionaria |
| Priority | Media |
| Epic | EX04 |
| Title | Recibir un resumen semanal de estadísticas por vehículo |
| Description | Como Concesionaria, quiero recibir cada semana por correo el resumen generado desde la aplicación web con las vistas, simulaciones y clientes interesados por vehículo, para decidir qué precio ajustar o a quién contactar. |
| Acceptance Criteria | **Escenario 1 — Envío semanal.** Dado que la concesionaria participa en el piloto, cuando se cumple el corte semanal, entonces recibe un correo con las vistas, simulaciones y clientes interesados por cada vehículo publicado. **Escenario 2 — Sin actividad.** Dado que un vehículo no tuvo actividad, cuando se arma el resumen, entonces aparece indicado como sin actividad. **Escenario 3 — Falla del envío.** Dado que el sistema intenta enviar el resumen, cuando ocurre un error, entonces registra el error y permite reenviarlo. |

#### US-31 — Registrar las acciones de la concesionaria sobre un vehículo

| Campo | Detalle |
|---|---|
| Story ID | US-31 |
| User | Concesionaria |
| Priority | Media |
| Epic | EX04 |
| Title | Registrar las acciones de la concesionaria sobre un vehículo |
| Description | Como Concesionaria, quiero ajustar el precio de un vehículo, contactar a un cliente o marcar un vehículo como vendido en la aplicación web, para actuar sobre lo que muestran las estadísticas. |
| Acceptance Criteria | **Escenario 1 — Ajuste de precio.** Dado que la concesionaria tiene un vehículo publicado, cuando cambia su precio y guarda, entonces el catálogo se actualiza y la acción queda registrada. **Escenario 2 — Marcar como vendido.** Dado que la concesionaria tiene un vehículo publicado, cuando lo marca como vendido, entonces deja de mostrarse en el catálogo público y se registran los días en patio. **Escenario 3 — Datos inválidos.** Dado que la concesionaria edita un vehículo, cuando ingresa un precio no válido, entonces la plataforma indica el error y conserva el precio anterior. |

#### US-32 — Contactar a un cliente que simuló sobre un vehículo

| Campo | Detalle |
|---|---|
| Story ID | US-32 |
| User | Concesionaria |
| Priority | Media |
| Epic | EX04 |
| Title | Contactar a un cliente que simuló sobre un vehículo |
| Description | Como Concesionaria, quiero ver en la aplicación web qué clientes simularon un crédito sobre mis vehículos y contactarlos, para convertir ese interés en una visita o una prueba de manejo. |
| Acceptance Criteria | **Escenario 1 — Lista de interesados.** Dado que existen simulaciones sobre un vehículo, cuando la concesionaria abre el detalle de estadísticas, entonces ve la lista de clientes que consintieron compartir su contacto. **Escenario 2 — Consentimiento.** Dado que un cliente no autorizó compartir sus datos, cuando se arma la lista, entonces su contacto no se muestra. **Escenario 3 — Contacto.** Dado que la concesionaria ve un cliente interesado, cuando solicita contactarlo, entonces se abre el canal elegido y la acción se registra. |

#### US-33 — Gestionar el inventario con confirmaciones y mensajes claros

| Campo | Detalle |
|---|---|
| Story ID | US-33 |
| User | Concesionaria |
| Priority | Media |
| Epic | EX05 |
| Title | Gestionar el inventario con confirmaciones y mensajes claros |
| Description | Como Concesionaria, quiero publicar, consultar, editar y eliminar mis vehículos en la aplicación web con confirmaciones y mensajes de error claros, para completar estas tareas sin pedir ayuda al equipo. |
| Acceptance Criteria | **Escenario 1 — Operación exitosa.** Dado que la concesionaria completa una operación de inventario, cuando la plataforma la procesa, entonces confirma el resultado con un mensaje de éxito. **Escenario 2 — Eliminación segura.** Dado que la concesionaria elimina un vehículo, cuando solicita la baja, entonces la plataforma pide confirmación antes de ejecutarla. **Escenario 3 — Error claro.** Dado que la concesionaria publica o edita un vehículo, cuando un dato es inválido, entonces la plataforma indica el campo y el motivo. |

#### US-34 — Ajustar el plazo y la cuota inicial en la ficha del vehículo

| Campo | Detalle |
|---|---|
| Story ID | US-34 |
| User | Comprador |
| Priority | Alta |
| Epic | EX06 |
| Title | Ajustar el plazo y la cuota inicial en la ficha del vehículo |
| Description | Como Comprador, quiero ajustar el plazo y la cuota inicial en la ficha del vehículo de la aplicación web y ver la cuota estimada al instante, para saber cuánto pagaría al mes sin salir de la ficha. |
| Acceptance Criteria | **Escenario 1 — Recálculo.** Dado que el comprador consulta un vehículo, cuando cambia el plazo o la cuota inicial, entonces la plataforma recalcula la cuota estimada al instante. **Escenario 2 — Valores fuera de rango.** Dado que el comprador ingresa un plazo o una cuota inicial fuera del rango permitido, cuando la plataforma valida el valor, entonces informa el rango permitido y conserva el último valor válido. **Escenario 3 — Cuota referencial.** Dado que la plataforma muestra la cuota estimada, cuando el comprador la consulta, entonces se indican los supuestos del cálculo y que el valor es referencial. **Escenario 4 — Versión de control.** Dado que el comprador está en la versión actual, cuando consulta la ficha, entonces ve la cuota con valores fijos. |

#### US-35 — Abrir el simulador con el vehículo y los valores elegidos

| Campo | Detalle |
|---|---|
| Story ID | US-35 |
| User | Comprador |
| Priority | Alta |
| Epic | EX06 |
| Title | Abrir el simulador con el vehículo y los valores elegidos |
| Description | Como Comprador, quiero abrir el simulador de la aplicación web con el vehículo, el plazo y la cuota inicial ya cargados, para no repetir la elección. |
| Acceptance Criteria | **Escenario 1 — Valores cargados.** Dado que el comprador ajustó el plazo y la cuota inicial, cuando solicita simular con esos valores, entonces el simulador se abre con el vehículo, el plazo y la cuota inicial cargados. **Escenario 2 — Sin ajustes.** Dado que el comprador no ajustó valores, cuando solicita simular, entonces el simulador se abre con el vehículo y los valores por defecto. **Escenario 3 — Medición.** Dado que el comprador inicia la simulación desde la ficha, cuando el sistema registra el evento, entonces incluye la versión de la ficha, la plataforma y el tiempo desde que se vio la ficha, sin datos personales. |

#### US-36 — Ajustar la cuota y simular desde la ficha en la vista web móvil

| Campo | Detalle |
|---|---|
| Story ID | US-36 |
| User | Comprador |
| Priority | Media |
| Epic | EX06 |
| Title | Ajustar la cuota y simular desde la ficha en la vista web móvil |
| Description | Como Comprador, quiero ajustar el plazo y la cuota inicial y abrir el simulador desde la ficha en la vista web móvil de la aplicación web, para explorar y simular desde el navegador de mi celular. |
| Acceptance Criteria | **Escenario 1 — Recálculo en vista web móvil.** Dado que el comprador consulta un vehículo en la vista web móvil de la aplicación web, cuando cambia el plazo o la cuota inicial, entonces la aplicación web recalcula la cuota estimada con la misma fórmula que en escritorio. **Escenario 2 — Simulador precargado.** Dado que el comprador ajustó los valores desde la vista web móvil, cuando solicita simular, entonces el simulador web se abre con el vehículo y los valores cargados. **Escenario 3 — Medición.** Dado que el comprador inicia la simulación, cuando la aplicación web registra el evento, entonces lo envía al backend de la aplicación web con la vista web móvil y la versión de la ficha. |

#### US-37 — Ver el resumen de depreciación en la ficha del vehículo

| Campo | Detalle |
|---|---|
| Story ID | US-37 |
| User | Comprador |
| Priority | Media |
| Epic | EX07 |
| Title | Ver el resumen de depreciación en la ficha del vehículo |
| Description | Como Comprador, quiero ver en la ficha del vehículo de la aplicación web cuánto valor pierde el vehículo, para decidir con más información, en especial si evalúo un vehículo usado. |
| Acceptance Criteria | **Escenario 1 — Resumen visible.** Dado que el comprador consulta un vehículo con datos de depreciación, cuando abre la ficha, entonces la plataforma muestra el porcentaje de valor que pierde a 3 años, calculado con el mismo cálculo de la proyección completa. **Escenario 2 — Datos insuficientes.** Dado que el vehículo no tiene datos suficientes, cuando el comprador abre la ficha, entonces no se muestra ninguna cifra y se informa el motivo. **Escenario 3 — Versión de control.** Dado que el comprador está en la versión actual, cuando abre la ficha, entonces no ve el resumen. |

#### US-38 — Abrir la proyección completa con el vehículo ya cargado

| Campo | Detalle |
|---|---|
| Story ID | US-38 |
| User | Comprador |
| Priority | Media |
| Epic | EX07 |
| Title | Abrir la proyección completa con el vehículo ya cargado |
| Description | Como Comprador, quiero abrir la proyección de depreciación completa en la aplicación web desde el resumen, para ver el detalle por año sin volver a elegir el vehículo. |
| Acceptance Criteria | **Escenario 1 — Proyección cargada.** Dado que el comprador ve el resumen de depreciación, cuando solicita la proyección completa, entonces la plataforma la abre con el vehículo ya cargado. **Escenario 2 — Medición.** Dado que el comprador abre la proyección, cuando el sistema registra el evento, entonces incluye la versión de la ficha y no contiene datos personales. |

#### US-39 — Elegir un horario sugerido para la prueba de manejo

| Campo | Detalle |
|---|---|
| Story ID | US-39 |
| User | Comprador |
| Priority | Media |
| Epic | EX08 |
| Title | Elegir un horario sugerido para la prueba de manejo |
| Description | Como Comprador, quiero elegir entre horarios sugeridos en la aplicación web para la prueba de manejo, para agendarla sin escoger fecha, hora y notas por mi cuenta. |
| Acceptance Criteria | **Escenario 1 — Agendamiento.** Dado que el comprador consulta un vehículo habilitado, cuando elige uno de los horarios sugeridos, entonces la plataforma agenda la cita y confirma la fecha y la hora. **Escenario 2 — Horario no disponible.** Dado que el horario elegido deja de estar disponible, cuando el comprador intenta agendar, entonces la plataforma ofrece horarios alternativos. **Escenario 3 — Versión de control.** Dado que el comprador está en la versión actual, cuando quiere agendar, entonces completa fecha, hora y notas. **Escenario 4 — Entorno de pruebas.** Dado que la sesión pertenece al experimento, cuando se confirma la cita, entonces no se notifica a ninguna concesionaria real. **Escenario 5 — Medición.** Dado que el comprador abre el agendamiento, cuando la cita se confirma, entonces el sistema registra el tiempo transcurrido y el tipo de horario (sugerido o propio), sin datos personales. |

#### US-40 — Recibir un recordatorio de la prueba de manejo

| Campo | Detalle |
|---|---|
| Story ID | US-40 |
| User | Comprador |
| Priority | Media |
| Epic | EX08 |
| Title | Recibir un recordatorio de la prueba de manejo |
| Description | Como Comprador, quiero recibir un recordatorio por correo de mi prueba de manejo agendada en la aplicación web, para no olvidar la cita. |
| Acceptance Criteria | **Escenario 1 — Recordatorio.** Dado que existe una cita programada y el comprador consintió recibir recordatorios, cuando se acerca la fecha de la cita, entonces recibe un correo con la fecha, la hora y el lugar. **Escenario 2 — Sin consentimiento.** Dado que el comprador no consintió recibir recordatorios, cuando se acerca la fecha, entonces no se envía ningún correo. **Escenario 3 — Falla del envío.** Dado que el sistema intenta enviar el recordatorio, cuando ocurre un error, entonces registra el error y permite reenviarlo. **Escenario 4 — Contenido del recordatorio.** Dado que el sistema envía el recordatorio, cuando lo registra, entonces indica si incluyó la fecha, la hora y el lugar de la cita, sin datos personales. |

#### US-41 — Explorar el catálogo y la ficha de un vehículo sin crear una cuenta

| Campo | Detalle |
|---|---|
| Story ID | US-41 |
| User | Visitante (comprador) |
| Priority | Media |
| Epic | EX09 |
| Title | Explorar el catálogo y la ficha de un vehículo sin crear una cuenta |
| Description | Como Visitante, quiero ver el catálogo y la ficha de los vehículos en la aplicación web sin crear una cuenta, para saber si la plataforma tiene algo de mi interés antes de registrarme. |
| Acceptance Criteria | **Escenario 1 — Exploración.** Dado que el visitante no tiene sesión, cuando pulsa "Explorar vehículos" en la Landing Page, entonces llega al catálogo y puede abrir la ficha de cada vehículo. **Escenario 2 — Búsqueda sin sesión.** Dado que el visitante explora como invitado, cuando usa la búsqueda, los filtros o el orden, entonces funcionan sin pedirle iniciar sesión. **Escenario 3 — Datos protegidos.** Dado que el visitante explora como invitado, cuando abre una ficha, entonces no ve datos de contacto ni de clientes ni funciones reservadas a los roles con cuenta. **Escenario 4 — Versión de control.** Dado que el visitante está en la versión actual, cuando pulsa "Explorar vehículos", entonces llega al inicio de sesión. **Escenario 5 — Medición.** Dado que el visitante aceptó el aviso de cookies, cuando navega, entonces los eventos usan un identificador anónimo y registran la variante, sin datos personales. |

#### US-42 — Registrarse o iniciar sesión al guardar una simulación o contactar, sin perder lo elegido

| Campo | Detalle |
|---|---|
| Story ID | US-42 |
| User | Visitante (comprador) |
| Priority | Media |
| Epic | EX09 |
| Title | Registrarse o iniciar sesión al guardar una simulación o contactar, sin perder lo elegido |
| Description | Como Visitante, quiero que en la aplicación web me pidan registrarme solo cuando quiero guardar una simulación o contactar a una concesionaria, para no perder lo que elegí. |
| Acceptance Criteria | **Escenario 1 — Acción protegida.** Dado que el invitado intenta guardar una simulación o contactar a una concesionaria, cuando solicita la acción, entonces la plataforma le pide registrarse o iniciar sesión y conserva el vehículo y los valores que eligió. **Escenario 2 — Regreso a la acción.** Dado que el visitante completó el registro o el inicio de sesión, cuando termina, entonces regresa a la acción que intentaba y la completa con lo que había elegido. **Escenario 3 — Sin registro.** Dado que el visitante decide no registrarse, cuando cierra el aviso, entonces puede seguir explorando el catálogo. **Escenario 4 — Medición.** Dado que la plataforma pide el registro, cuando el visitante lo completa o lo rechaza, entonces el sistema registra el motivo por el que se pidió y el resultado, sin datos personales. |

#### US-43 — Completar el perfil con DNI e ingresos

| Campo | Detalle |
|---|---|
| Story ID | US-43 |
| User | Comprador |
| Priority | Media |
| Epic | EX10 |
| Title | Completar el perfil con DNI e ingresos |
| Description | Como Comprador, quiero registrar una sola vez mi DNI y mi ingreso mensual en mi perfil de la aplicación web, para no escribirlos cada vez que me pre-evalúo. |
| Acceptance Criteria | **Escenario 1 — Perfil completo.** Dado que el comprador tiene sesión activa, cuando registra un DNI y un ingreso mensual válidos, entonces el perfil los guarda. **Escenario 2 — Datos inválidos.** Dado que el comprador registra sus datos, cuando el DNI no es válido o el ingreso es igual a cero, entonces la plataforma indica el dato a corregir y no lo guarda. **Escenario 3 — Control de los datos.** Dado que el comprador ingresa datos sensibles, cuando abre el formulario, entonces se le informa su finalidad y que puede editarlos o eliminarlos. |

#### US-44 — Precargar la pre-evaluación desde el perfil

| Campo | Detalle |
|---|---|
| Story ID | US-44 |
| User | Comprador |
| Priority | Media |
| Epic | EX10 |
| Title | Precargar la pre-evaluación desde el perfil |
| Description | Como Comprador, quiero que la pre-evaluación en la aplicación web use los datos de mi perfil, para terminarla más rápido. |
| Acceptance Criteria | **Escenario 1 — Precarga.** Dado que el comprador tiene el perfil completo, cuando inicia la pre-evaluación, entonces el DNI y los ingresos aparecen precargados y editables. **Escenario 2 — Perfil vacío.** Dado que el comprador tiene el perfil vacío, cuando inicia la pre-evaluación, entonces la plataforma solicita los datos dentro de la pre-evaluación (versión de control). **Escenario 3 — Medición.** Dado que el comprador completa la pre-evaluación, cuando el sistema registra el evento, entonces incluye el tiempo de completado y la variante, sin DNI ni ingresos. |

#### US-45 — Registrar eventos de navegación en la aplicación web y la Landing Page web

| Campo | Detalle |
|---|---|
| Story ID | US-45 |
| User | Developer |
| Priority | Alta |
| Epic | EX11 |
| Title | Registrar eventos de navegación en la aplicación web y la Landing Page web |
| Description | Como Developer, quiero registrar los eventos del acceso desde la Landing Page web, el catálogo, las fichas, las simulaciones, los planes y el agendamiento de pruebas de manejo en la aplicación web, para calcular los embudos de los experimentos. |
| Acceptance Criteria | **Escenario 1 — Evento enviado.** Dado que el usuario aceptó el aviso de cookies, cuando realiza una acción medida, entonces se envía el evento con sus parámetros a GA4 y al backend. **Escenario 2 — Sin consentimiento.** Dado que el usuario no aceptó el aviso, cuando navega, entonces no se envían eventos de visitantes anónimos. **Escenario 3 — Sin datos sensibles.** Dado que el evento incluye parámetros, cuando se envía, entonces no contiene ingresos, deudas, DNI, RUC ni correos. |

#### US-46 — Almacenar los eventos del experimento en el backend

| Campo | Detalle |
|---|---|
| Story ID | US-46 |
| User | Developer |
| Priority | Alta |
| Epic | EX11 |
| Title | Almacenar los eventos del experimento en el backend |
| Description | Como Developer, quiero un endpoint y una tabla en el backend de la aplicación web para almacenar los eventos de producto, para disponer de una fuente propia de datos para los experimentos. |
| Acceptance Criteria | **Escenario 1 — Registro exitoso.** Dado que el cliente envía un evento válido, cuando el backend lo recibe, entonces lo almacena en experiment_events y responde 202 Accepted. **Escenario 2 — Evento inválido.** Dado que el cliente envía un evento con un nombre desconocido o con propiedades no permitidas, cuando el backend lo valida, entonces responde 400 y no lo almacena. **Escenario 3 — Idempotencia.** Dado que el mismo evento llega dos veces, cuando el backend lo procesa, entonces lo registra una sola vez. |

#### US-47 — Registrar eventos de navegación en la vista web móvil de la aplicación web

| Campo | Detalle |
|---|---|
| Story ID | US-47 |
| User | Developer |
| Priority | Media |
| Epic | EX11 |
| Title | Registrar eventos de navegación en la vista web móvil de la aplicación web |
| Description | Como Developer, quiero que la aplicación web registre los eventos de navegación desde dispositivos móviles en el catálogo, la ficha, la pre-evaluación y la simulación, para medir los Experimentos 6 y 10 en la vista web móvil. |
| Acceptance Criteria | **Escenario 1 — Evento en vista web móvil.** Dado que el comprador accede a la aplicación web desde el navegador del celular, cuando abre el catálogo, ve un vehículo, ajusta la cuota o completa la pre-evaluación, entonces la aplicación web envía el evento correspondiente al backend. **Escenario 2 — Sin conexión.** Dado que el navegador móvil pierde conexión temporalmente, cuando ocurre un evento, entonces la aplicación web lo almacena localmente en el navegador y lo envía al recuperar la conexión. |

#### US-48 — Consultar y exportar las métricas del experimento

| Campo | Detalle |
|---|---|
| Story ID | US-48 |
| User | Developer |
| Priority | Media |
| Epic | EX11 |
| Title | Consultar y exportar las métricas del experimento |
| Description | Como integrante del equipo, quiero consultar y exportar desde la aplicación web las métricas de 8.2.2 a partir de los eventos almacenados, para analizar los resultados y preparar la sesión de shareback. |
| Acceptance Criteria | **Escenario 1 — Consulta del embudo.** Dado que existen eventos almacenados, cuando se ejecuta la consulta de un experimento, entonces se obtienen los conteos y porcentajes por variante. **Escenario 2 — Exportación.** Dado que se requiere el análisis, cuando se exporta, entonces se obtiene un archivo con las métricas definidas en 8.2.2 y sin datos personales. |

#### US-49 — Asignar la variante del experimento a cada participante

| Campo | Detalle |
|---|---|
| Story ID | US-49 |
| User | Developer |
| Priority | Alta |
| Epic | EX11 |
| Title | Asignar la variante del experimento a cada participante |
| Description | Como Developer, quiero asignar y conservar en la aplicación web la variante de cada experimento por participante, para que ningún participante quede expuesto a dos versiones del mismo tema. |
| Acceptance Criteria | **Escenario 1 — Asignación alternada.** Dado que un participante inicia una sesión de un experimento, cuando la plataforma le asigna una variante, entonces alterna entre control y experimental según el orden de llegada. **Escenario 2 — Variante estable.** Dado que un participante ya tiene una variante asignada, cuando vuelve a usar la plataforma durante el experimento, entonces conserva la misma variante. **Escenario 3 — Exclusión entre experimentos.** Dado que un participante pertenece a un experimento de un tema, cuando se le invita a otro experimento del mismo tema, entonces la plataforma no lo expone a ambos. **Escenario 4 — Sin experimento activo.** Dado que no hay un experimento activo, cuando un usuario navega, entonces usa la versión actual. |

#### SP-03 — Investigar mecanismos de activación de variantes

| Campo | Detalle |
|---|---|
| Story ID | SP-03 |
| User | Developer |
| Priority | Alta |
| Epic | EX11 |
| Title | Investigar mecanismos de activación de variantes |
| Description | Como Developer, quiero investigar cómo activar variantes de un experimento por participante en la aplicación web (incluyendo vista de escritorio y vista web móvil), para elegir la opción más simple y trazable. |
| Acceptance Criteria | **Escenario 1 — Investigación completada.** Dado que se investigan las alternativas disponibles (bandera por entorno, parámetro de sesión, servicio externo), cuando se evalúan criterios de costo, facilidad de integración y trazabilidad, entonces se presenta un documento con la recomendación y un prototipo funcional mínimo de prueba. |

#### US-50 — Confiar en la navegación y en los estados de la plataforma

| Campo | Detalle |
|---|---|
| Story ID | US-50 |
| User | Comprador |
| Priority | Alta |
| Epic | EX12 |
| Title | Confiar en la navegación y en los estados de la plataforma |
| Description | Como Comprador, quiero que la aplicación web conserve mi vista al recargar y me muestre estados claros y reales, para no perder lo que hacía ni recibir mensajes contradictorios. |
| Acceptance Criteria | **Escenario 1 — Recarga.** Dado que el comprador está en una vista interna de la aplicación web, cuando recarga el navegador, entonces la plataforma muestra la misma vista. **Escenario 2 — Enlace directo.** Dado que el comprador recibe el enlace a un vehículo o a una simulación, cuando lo abre, entonces ve ese contenido si tiene sesión activa; si no la tiene, se le pide iniciar sesión y regresa a esa vista después. **Escenario 3 — Ruta inexistente.** Dado que el comprador abre una ruta que no existe, cuando la plataforma la procesa, entonces informa que la página no existe y ofrece volver al inicio. **Escenario 4 — Servicio activándose.** Dado que el servicio tarda más de 5 segundos en responder, cuando el comprador espera el catálogo, entonces la plataforma informa que el servicio se está activando y que puede tardar hasta un minuto. **Escenario 5 — Tiempo agotado.** Dado que el servicio no responde en 60 segundos, cuando se agota la espera, entonces la plataforma informa el error y permite reintentar. **Escenario 6 — Catálogo vacío.** Dado que no hay vehículos que coincidan con la búsqueda, cuando la plataforma responde, entonces muestra un estado vacío distinto del estado de carga. **Escenario 7 — Estado de pre-evaluación.** Dado que el comprador no completó la pre-evaluación, cuando consulta su panel, entonces ve el estado sin pre-evaluación y ningún término de aprobación; solo la entidad financiera emite aprobaciones. **Escenario 8 — Estado de servicios y errores.** Dado que la API no responde, cuando la plataforma muestra el estado de los servicios o falla la carga del historial, entonces indica que no están disponibles según una consulta real de salud, con la causa probable y la opción de reintentar. |

#### US-51 — Mantener producción sin avisos de licencia ni accesos de demostración

| Campo | Detalle |
|---|---|
| Story ID | US-51 |
| User | Developer |
| Priority | Alta |
| Epic | EX12 |
| Title | Mantener producción sin avisos de licencia ni accesos de demostración |
| Description | Como Developer, quiero que la aplicación web en producción no muestre avisos de licencia y solo permita ingresar con credenciales, para no restar confianza a la plataforma y evitar el uso indebido de roles que requieren verificación. |
| Acceptance Criteria | **Escenario 1 — Sin aviso de licencia.** Dado que el usuario abre cualquier vista de la aplicación web en producción, cuando la vista se carga, entonces no aparece ningún aviso de licencia ni en vista de escritorio ni en vista web móvil. **Escenario 2 — Verificación de release.** Dado que el equipo prepara un lanzamiento, cuando ejecuta la lista de verificación, entonces incluye la revisión visual del entorno de producción. **Escenario 3 — Producción.** Dado que el entorno es producción, cuando el visitante abre el inicio de sesión, entonces solo puede ingresar con credenciales. **Escenario 4 — Entorno de pruebas.** Dado que el entorno es de pruebas, cuando el tester usa un acceso de demostración, entonces ingresa con el rol elegido. **Escenario 5 — Rechazo en el backend.** Dado que se invoca un acceso de demostración directamente sobre producción, cuando el backend lo recibe, entonces lo rechaza. |

#### US-52 — Consultar una Landing Page transparente y verificable

| Campo | Detalle |
|---|---|
| Story ID | US-52 |
| User | Visitante |
| Priority | Alta |
| Epic | EX12 |
| Title | Consultar una Landing Page transparente y verificable |
| Description | Como Visitante, quiero consultar los Términos y la Política de Privacidad en la Landing Page web y la aplicación web, ver el producto en un video y encontrar las cifras rotuladas como metas, para decidir con información clara y confiable antes de registrarme. |
| Acceptance Criteria | **Escenario 1 — Consulta de términos.** Dado que el visitante está en la Landing Page o en la aplicación web, cuando abre los Términos y Condiciones o la Política de Privacidad desde el pie de página, entonces ve el contenido completo. **Escenario 2 — Aceptación.** Dado que la plataforma solicita datos personales y financieros, cuando el usuario crea su cuenta, entonces acepta de forma explícita los Términos y la Política de Privacidad. **Escenario 3 — Redes sociales.** Dado que el pie de página muestra enlaces a redes sociales, cuando el visitante los abre, entonces cada enlace lleva a una cuenta existente; los que no existen no se muestran. **Escenario 4 — Reproducción del video.** Dado que el visitante está en la sección Cómo funciona, cuando solicita reproducir el video About-the-Product, entonces el video se reproduce sin iniciar de forma automática. **Escenario 5 — Video no disponible.** Dado que el video no se puede cargar, cuando el visitante abre la sección, entonces la plataforma muestra capturas reales de la aplicación y ningún texto que indique contenido próximo. **Escenario 6 — Cifras y funcionalidades.** Dado que la Landing Page muestra cifras de mejora, cuando el visitante las consulta, entonces se rotulan como metas o resultados esperados y solo se describen funcionalidades disponibles, sin mencionar recomendaciones con IA. |

#### US-53 — Usar el catálogo y el panel en la aplicación web desde el celular y con lector de pantalla

| Campo | Detalle |
|---|---|
| Story ID | US-53 |
| User | Comprador (incluye al comprador con discapacidad visual) |
| Priority | Alta |
| Epic | EX12 |
| Title | Usar el catálogo y el panel en la aplicación web desde el celular y con lector de pantalla |
| Description | Como Comprador, quiero que el menú, los campos y las vistas de la aplicación web funcionen en el navegador de mi celular y con mi lector de pantalla, para explorar y simular sin ayuda y sin que se recorte el contenido. |
| Acceptance Criteria | **Escenario 1 — Anchos de teléfono.** Dado que el ancho de pantalla es de 360 a 414 píxeles, cuando el comprador abre el panel y el catálogo, entonces el contenido principal se muestra completo y sin desplazamiento horizontal. **Escenario 2 — Menú y paneles.** Dado que el ancho de pantalla es de teléfono, cuando el comprador abre una vista, entonces el menú y el panel lateral permanecen ocultos hasta que los solicita. **Escenario 3 — Anchos intermedios.** Dado que el ancho de pantalla es de 768 a 1024 píxeles, cuando el comprador abre la Landing Page o el catálogo, entonces la barra de navegación, las tarjetas y los botones se muestran completos. **Escenario 4 — Menú y cabecera accesibles.** Dado que el comprador usa un lector de pantalla, cuando recorre el menú y los controles de la cabecera, entonces cada elemento se anuncia con un nombre comprensible. **Escenario 5 — Formularios.** Dado que el comprador enfoca un campo del simulador, cuando el lector lo anuncia, entonces lee su etiqueta. **Escenario 6 — Verificación automática.** Dado que se ejecuta la verificación de accesibilidad en las vistas principales, cuando termina, entonces no reporta elementos interactivos sin nombre ni campos sin etiqueta. |

#### US-54 — Ver un catálogo coherente en idioma, marcas y sellos

| Campo | Detalle |
|---|---|
| Story ID | US-54 |
| User | Comprador |
| Priority | Media |
| Epic | EX12 |
| Title | Ver un catálogo coherente en idioma, marcas y sellos |
| Description | Como Comprador, quiero ver migas de pan, textos, marcas y sellos coherentes en el catálogo de la aplicación web, para confiar en la información antes de decidir. |
| Acceptance Criteria | **Escenario 1 — Orientación.** Dado que el comprador abre una vista, cuando la plataforma muestra la miga de pan y el título de la pestaña, entonces corresponden a la vista actual. **Escenario 2 — Idioma.** Dado que el comprador eligió un idioma, cuando navega, entonces ve los textos en ese idioma y sin códigos internos. **Escenario 3 — Marcas.** Dado que la concesionaria publica un vehículo, cuando elige la marca, entonces la selecciona de una lista cerrada y el catálogo la muestra bien escrita y sin repetirla en el título. **Escenario 4 — Sello de verificación.** Dado que el catálogo muestra el sello de verificación de un vehículo, cuando el comprador lo consulta, entonces el sello aparece solo si existe un peritaje registrado. |


### 8.3.2. To-Be Product Backlog

El orden del Product Backlog responde al valor para el negocio y a su efecto sobre la validez de los experimentos: primero las correcciones sin las cuales las métricas medirían fallas técnicas y no comportamiento (hallazgos de la auditoría con severidad 3 y 4), luego la instrumentación y la asignación de variantes, y después los experimentos según el puntaje del Question Backlog (8.1.4). La escala de estimación es 1, 2, 3, 5 y 8.

| # Orden | User Story Id | Título | Descripción | Story Points | Epic | Sprint |
|---|---|---|---|---|---|---|
| 1 | US-50 | Confiar en la navegación y en los estados de la plataforma | Como Comprador, quiero que la aplicación web conserve mi vista al recargar y muestre estados claros y reales, para no perder lo que hacía ni recibir mensajes contradictorios. | 5 | EX12 | 3 |
| 2 | US-51 | Mantener producción sin avisos de licencia ni accesos de demostración | Como Developer, quiero que la aplicación web en producción solo permita ingresar con credenciales y no muestre avisos de licencia, para no restar confianza ni exponer roles sensibles. | 3 | EX12 | 3 |
| 3 | SP-03 | Investigar mecanismos de activación de variantes | Como Developer, quiero investigar cómo activar variantes por participante en la aplicación web (escritorio y vista web móvil), para elegir la opción más simple y trazable. | 2 | EX11 | 3 |
| 4 | US-49 | Asignar la variante del experimento a cada participante | Como Developer, quiero asignar y conservar la variante por participante en la aplicación web, para que nadie quede expuesto a dos versiones del mismo tema. | 3 | EX11 | 3 |
| 5 | US-46 | Almacenar los eventos del experimento en el backend | Como Developer, quiero un endpoint y una tabla en el backend de la aplicación web, para disponer de una fuente propia de datos. | 5 | EX11 | 3 |
| 6 | US-45 | Registrar eventos de navegación en la aplicación web y la Landing Page web | Como Developer, quiero registrar los eventos de catálogo, ficha, simulación y planes en la Landing Page web y la aplicación web, para calcular los embudos. | 3 | EX11 | 3 |
| 7 | US-23 | Ver la capacidad máxima de endeudamiento antes de simular | Como Comprador, quiero ver mi score, mi riesgo y mi capacidad máxima antes de simular en la aplicación web, para saber qué cuota puedo asumir. | 3 | EX01 | 3 |
| 8 | US-24 | Precargar una cuota recomendada en el simulador | Como Comprador, quiero que el simulador de la aplicación web parta de una cuota recomendada, para llegar más rápido a una simulación viable. | 3 | EX01 | 3 |
| 9 | US-25 | Guardar la simulación y registrar el recorrido | Como Comprador, quiero guardar mi simulación en la aplicación web, para retomarla y compararla después. | 2 | EX01 | 3 |
| 10 | US-52 | Consultar una Landing Page transparente y verificable | Como Visitante, quiero consultar Términos y Privacidad en la Landing Page web y la aplicación web, ver el video y encontrar las cifras rotuladas como metas, para decidir con información clara. | 5 | EX12 | 3 |
| 11 | US-29 | Consultar el precio y el alcance de cada plan de membresía | Como representante de una concesionaria, quiero ver precio, periodo y beneficios de cada plan en la Landing Page web, para decidir si pido una demo. | 2 | EX03 | 3 |
| 12 | US-28 | Solicitar una demo desde los planes de membresía | Como representante de una concesionaria, quiero solicitar una demo desde la Landing Page web, para evaluar el piloto de 30 días. | 3 | EX03 | 3 |
| 13 | US-43 | Completar el perfil con DNI e ingresos | Como Comprador, quiero registrar una sola vez mi DNI y mi ingreso en mi perfil de la aplicación web, para no escribirlos en cada pre-evaluación. | 2 | EX10 | 3 |
| 14 | US-44 | Precargar la pre-evaluación desde el perfil | Como Comprador, quiero que la pre-evaluación en la aplicación web use mi perfil, para terminarla más rápido. | 3 | EX10 | 3 |
| 15 | US-33 | Gestionar el inventario con confirmaciones y mensajes claros | Como Concesionaria, quiero publicar, consultar, editar y eliminar vehículos en la aplicación web con mensajes claros, para no pedir ayuda al equipo. | 3 | EX05 | 3 |
| 16 | US-48 | Consultar y exportar las métricas del experimento | Como integrante del equipo, quiero consultar y exportar desde la aplicación web las métricas de 8.2.2, para analizar los resultados. | 2 | EX11 | 3 |
| 17 | US-53 | Usar el catálogo y el panel en la aplicación web desde el celular y con lector de pantalla | Como Comprador, quiero que menú, campos y vistas de la aplicación web funcionen en el navegador de mi celular y con mi lector de pantalla, para explorar y simular sin ayuda. | 5 | EX12 | 4 |
| 18 | US-34 | Ajustar el plazo y la cuota inicial en la ficha del vehículo | Como Comprador, quiero ajustar plazo y cuota inicial en la ficha de la aplicación web, para ver cuánto pagaría al mes. | 3 | EX06 | 4 |
| 19 | US-35 | Abrir el simulador con el vehículo y los valores elegidos | Como Comprador, quiero abrir el simulador de la aplicación web con mi elección cargada, para no repetirla. | 3 | EX06 | 4 |
| 20 | US-26 | Enviar a evaluación desde el cuadro multi-banco | Como Comprador, quiero enviar la oferta elegida desde el cuadro comparativo en la aplicación web, para no volver a simular. | 5 | EX02 | 4 |
| 21 | US-27 | Ver la confirmación y el estado de la solicitud enviada | Como Comprador, quiero ver la confirmación y el estado de mi solicitud en la aplicación web, para saber que fue recibida. | 2 | EX02 | 4 |
| 22 | US-37 | Ver el resumen de depreciación en la ficha del vehículo | Como Comprador, quiero ver en la aplicación web cuánto valor pierde el vehículo, para decidir con más información. | 3 | EX07 | 4 |
| 23 | US-38 | Abrir la proyección completa con el vehículo ya cargado | Como Comprador, quiero abrir la proyección completa en la aplicación web desde el resumen, para ver el detalle por año. | 2 | EX07 | 4 |
| 24 | US-41 | Explorar el catálogo y la ficha de un vehículo sin crear una cuenta | Como Visitante, quiero ver el catálogo y la ficha en la aplicación web sin crear una cuenta, para decidir si la plataforma me sirve antes de registrarme. | 3 | EX09 | 4 |
| 25 | US-42 | Registrarse o iniciar sesión al guardar una simulación o contactar, sin perder lo elegido | Como Visitante, quiero que en la aplicación web me pidan registrarme solo al guardar una simulación o contactar, para no perder lo que elegí. | 2 | EX09 | 4 |
| 26 | US-31 | Registrar las acciones de la concesionaria sobre un vehículo | Como Concesionaria, quiero ajustar precio, contactar o marcar como vendido en la aplicación web, para actuar sobre las estadísticas. | 3 | EX04 | 4 |
| 27 | US-32 | Contactar a un cliente que simuló sobre un vehículo | Como Concesionaria, quiero ver y contactar en la aplicación web a quienes simularon sobre mis vehículos, para convertir el interés en visitas. | 3 | EX04 | 4 |
| 28 | US-30 | Recibir un resumen semanal de estadísticas por vehículo | Como Concesionaria, quiero recibir cada semana por correo el resumen generado desde la aplicación web con las estadísticas por vehículo, para decidir qué precio ajustar. | 5 | EX04 | 4 |
| 29 | US-39 | Elegir un horario sugerido para la prueba de manejo | Como Comprador, quiero elegir entre horarios sugeridos en la aplicación web, para agendar sin escoger fecha, hora y notas. | 3 | EX08 | 4 |
| 30 | US-40 | Recibir un recordatorio de la prueba de manejo | Como Comprador, quiero recibir un recordatorio por correo de mi prueba de manejo agendada en la aplicación web, para no olvidar la cita. | 3 | EX08 | 4 |
| 31 | US-54 | Ver un catálogo coherente en idioma, marcas y sellos | Como Comprador, quiero ver migas de pan, textos, marcas y sellos coherentes en el catálogo de la aplicación web, para confiar en la información. | 3 | EX12 | 4 |
| 32 | US-36 | Ajustar la cuota y simular desde la ficha en la vista web móvil | Como Comprador, quiero ajustar la cuota y simular desde la ficha en la vista web móvil de la aplicación web, para simular desde el navegador de mi celular. | 5 | EX06 | 4 |
| 33 | US-47 | Registrar eventos de navegación en la vista web móvil de la aplicación web | Como Developer, quiero que la aplicación web registre los eventos en vista web móvil, para medir los Experimentos 6 y 10 en el navegador del celular. | 3 | EX11 | 4 |
| | | **Total** | | **105** | | |

Distribución por Sprint: el Sprint 3 (correcciones críticas de la auditoría, instrumentación, asignación de variantes y Experimentos 1, 3, 5 y 10) suma 49 Story Points; el Sprint 4 (accesibilidad y vista web móvil, Experimentos 2, 4, 6, 7, 8 y 9 y la instrumentación en vista web móvil) suma 56 Story Points. La velocidad de cada Sprint se fija en su Sprint Planning. Las historias que no se completen pasan al Question Backlog (8.4.2) como experimentos no ejecutados, y solo se reportan resultados de los experimentos efectivamente realizados.

---

### 8.3.3. Pipeline-supported, Experiment-Driven To-Be Software Platform Lifecycle

#### 8.3.3.1. To-Be Sprint Backlogs

<p>
Este Sprint Backlog corresponde al Sprint 4 del To-Be Product Backlog (sección 8.3.2) y toma las historias de los
órdenes 17 a 33: US-53, US-34, US-35, US-26, US-27, US-37, US-38, US-41, US-42, US-31, US-32, US-30, US-39, US-40,
US-54, US-36 y US-47. El sprint suma 56 story points. Cada historia se descompone en tareas con la misma nomenclatura
del Capítulo V (<code>TS4-nn</code>); la asignación se realizará en la reunión de Sprint Planning.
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
| **Sprint 4 Goal** | Our focus is on making the catalog and the panel usable from a phone browser and with a screen reader, on the buyer-side experiments of the vehicle page (adjustable fee, depreciation summary, suggested test-drive times and catalog without an account), on sending offers to evaluation from the multi-bank table, and on the dealer insights and mobile-web event tracking. We believe it delivers the evidence on whether buyers advance further in the financing journey and whether dealers act on their statistics. This will be confirmed when each variant runs for its participants, the events reach the backend from desktop web and mobile web views, and the funnel can be queried by variant and viewport. |
| **Sprint 3 Velocity** | 49 Story Points (planificados en la sección 8.3.2) |
| **Sum of Story Points** | 56 Story Points |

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
<tr><td rowspan="4">US-53</td><td rowspan="4">Usar el catálogo y el panel en la aplicación web desde el celular y con lector de pantalla</td><td>TS4-01</td><td>Ajustar el diseño del panel, el catálogo y la Landing Page a anchos de 360 a 414 px y de 768 a 1024 px, sin desplazamiento horizontal.</td><td>6</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-02</td><td>Mantener oculto el menú lateral en teléfono hasta que se solicite.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-03</td><td>Asignar nombres accesibles al menú y a los controles de la cabecera, y etiquetar los campos de formulario.</td><td>4</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-04</td><td>Verificar con un lector de pantalla y con Lighthouse en las vistas corregidas.</td><td>2</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td rowspan="3">US-34</td><td rowspan="3">Ajustar el plazo y la cuota inicial en la ficha del vehículo</td><td>TS4-05</td><td>Agregar a la ficha web los controles de plazo y cuota inicial con recálculo instantáneo de la cuota.</td><td>4</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-06</td><td>Validar el rango permitido, conservar el último valor válido y mostrar los supuestos del cálculo y que es referencial.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-07</td><td>Mantener la ficha con valores fijos para el grupo de control y registrar la variante.</td><td>2</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td rowspan="3">US-35</td><td rowspan="3">Abrir el simulador con el vehículo y los valores elegidos</td><td>TS4-08</td><td>Implementar «Simular con estos valores» para abrir el simulador con el vehículo, el plazo y la cuota inicial cargados.</td><td>4</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-09</td><td>Abrir el simulador con los valores por defecto cuando el comprador no ajustó nada.</td><td>2</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-10</td><td>Registrar el inicio de la simulación con la versión de la ficha, la plataforma y el tiempo desde la vista de la ficha.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td rowspan="3">US-26</td><td rowspan="3">Enviar a evaluación desde el cuadro multi-banco</td><td>TS4-11</td><td>Agregar al cuadro comparativo la acción de enviar la oferta elegida, que guarda la simulación y crea la solicitud.</td><td>5</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-12</td><td>Informar el motivo de una falla de conexión o de validación y conservar la simulación guardada.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-13</td><td>Mantener la versión de control (volver a simular) y enviar las solicitudes de prueba a un entorno sin entidades reales.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td rowspan="2">US-27</td><td rowspan="2">Ver la confirmación y el estado de la solicitud enviada</td><td>TS4-14</td><td>Mostrar la confirmación con el resumen y la entidad destinataria.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-15</td><td>Mostrar el estado de la solicitud (pendiente, aprobada o rechazada) en el historial.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td rowspan="3">US-37</td><td rowspan="3">Ver el resumen de depreciación en la ficha del vehículo</td><td>TS4-16</td><td>Mostrar en la ficha el porcentaje de valor que pierde a 3 años con el mismo cálculo de la proyección completa.</td><td>4</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-17</td><td>Ocultar la cifra e indicar el motivo cuando faltan datos de depreciación.</td><td>2</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-18</td><td>Mantener la ficha sin resumen para el grupo de control y registrar la variante.</td><td>2</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td rowspan="2">US-38</td><td rowspan="2">Abrir la proyección completa con el vehículo ya cargado</td><td>TS4-19</td><td>Enlazar el resumen con la proyección completa, abierta con el vehículo ya cargado.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-20</td><td>Registrar la apertura de la proyección con la versión de la ficha, sin datos personales.</td><td>2</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td rowspan="3">US-41</td><td rowspan="3">Explorar el catálogo y la ficha de un vehículo sin crear una cuenta</td><td>TS4-21</td><td>Hacer que «Explorar vehículos» de la Landing Page lleve al catálogo sin sesión.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-22</td><td>Habilitar búsqueda, filtros y orden sin sesión y ocultar contactos, clientes y funciones de los roles con cuenta.</td><td>4</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-23</td><td>Mantener el inicio de sesión para el grupo de control y registrar los eventos con un identificador anónimo.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td rowspan="3">US-42</td><td rowspan="3">Registrarse o iniciar sesión al guardar una simulación o contactar, sin perder lo elegido</td><td>TS4-24</td><td>Pedir registro o inicio de sesión al guardar o contactar, y conservar el vehículo y los valores elegidos.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-25</td><td>Regresar a la acción pendiente tras el registro y permitir seguir explorando si el visitante lo rechaza.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-26</td><td>Registrar el motivo por el que se pidió el registro y su resultado.</td><td>2</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td rowspan="3">US-31</td><td rowspan="3">Registrar las acciones de la concesionaria sobre un vehículo</td><td>TS4-27</td><td>Permitir ajustar el precio de un vehículo con validación, y conservar el precio anterior si el valor no es válido.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-28</td><td>Implementar «Marcar como vendido» que retire el vehículo del catálogo público y registre los días en patio.</td><td>4</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-29</td><td>Registrar cada acción de la concesionaria sobre el vehículo.</td><td>2</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td rowspan="2">US-32</td><td rowspan="2">Contactar a un cliente que simuló sobre un vehículo</td><td>TS4-30</td><td>Listar en el detalle de estadísticas solo a los clientes que consintieron compartir su contacto.</td><td>4</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-31</td><td>Agregar la acción de contactar por el canal elegido y registrarla.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td rowspan="3">US-30</td><td rowspan="3">Recibir un resumen semanal de estadísticas por vehículo</td><td>TS4-32</td><td>Crear el corte semanal con las vistas, simulaciones y clientes interesados por vehículo, e indicar «sin actividad».</td><td>5</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-33</td><td>Diseñar la plantilla del correo y enviarla con Brevo.</td><td>4</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-34</td><td>Registrar el error de envío y permitir el reenvío.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td rowspan="3">US-39</td><td rowspan="3">Elegir un horario sugerido para la prueba de manejo</td><td>TS4-35</td><td>Mostrar 2 o 3 horarios sugeridos en la ficha de un vehículo habilitado y agendar la cita con un clic, con confirmación de fecha y hora.</td><td>5</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-36</td><td>Ofrecer horarios alternativos cuando el elegido deja de estar disponible.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-37</td><td>Mantener el formulario libre para el grupo de control, usar una concesionaria ficticia en las sesiones del experimento y registrar el tiempo y el tipo de horario.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td rowspan="3">US-40</td><td rowspan="3">Recibir un recordatorio de la prueba de manejo</td><td>TS4-38</td><td>Enviar el recordatorio por correo con fecha, hora y lugar solo a quien consintió recibirlo.</td><td>4</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-39</td><td>Registrar el error de envío y permitir el reenvío.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-40</td><td>Registrar si el recordatorio incluyó fecha, hora y lugar, sin datos personales.</td><td>2</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td rowspan="3">US-54</td><td rowspan="3">Ver un catálogo coherente en idioma, marcas y sellos</td><td>TS4-41</td><td>Corregir migas de pan, títulos de pestaña y textos en el idioma elegido, sin códigos internos.</td><td>4</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-42</td><td>Reemplazar la marca escrita a mano por una lista cerrada y evitar repetirla en el título del vehículo.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-43</td><td>Mostrar el sello de verificación solo cuando exista un peritaje registrado.</td><td>2</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td rowspan="3">US-36</td><td rowspan="3">Ajustar la cuota y simular desde la ficha en la vista web móvil</td><td>TS4-44</td><td>Agregar a la ficha en vista web móvil de la aplicación web Vue.js los controles de plazo y cuota inicial con la misma fórmula de cálculo.</td><td>5</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-45</td><td>Abrir el simulador web con el vehículo y los valores elegidos.</td><td>4</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-46</td><td>Enviar al backend de la aplicación web el evento de inicio de simulación con la vista web móvil y la versión de la ficha.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td rowspan="3">US-47</td><td rowspan="3">Registrar eventos de navegación en la vista web móvil de la aplicación web</td><td>TS4-47</td><td>Crear la capa EventTracker en la aplicación web Vue.js que envíe los eventos al endpoint del backend.</td><td>4</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-48</td><td>Registrar los eventos de catálogo, ficha, ajuste de cuota y pre-evaluación en la vista web móvil de la aplicación web.</td><td>4</td><td>Por asignar</td><td>To Do</td></tr>
<tr><td>TS4-49</td><td>Guardar los eventos localmente en el navegador cuando falle la conexión y enviarlos al recuperar la conectividad.</td><td>3</td><td>Por asignar</td><td>To Do</td></tr>
</tbody>
</table>

<p>
En total el Sprint 4 comprende 49 tareas y 161 horas estimadas. Las horas son estimaciones de planificación.
</p>

**Evidencia del Sprint Backlog 4 en Jira:** [POR COMPLETAR: captura del tablero y enlace]

#### 8.3.3.2. Implemented To-Be Landing Page Evidence

Para soportar la ejecución de los experimentos definidos en la fase de diseño, se incorporaron mejoras estructurales y de instrumentación en la Landing Page (`smartfinance-drive-landingpage`), desplegada automáticamente mediante el pipeline de CI/CD en Vercel:

* **Instrumentación de eventos (Tracking Plan):** Integración del módulo de captura de eventos de navegación (`page_view`, `cta_click`, `segment_switch`, `pricing_plan_viewed`) con envío asíncrono hacia el endpoint de telemetría del backend (`US-45`).
* **Transparencia y verificación comercial:** Incorporación de indicadores verificables, enlaces directos al Acuerdo de Servicio SaaS y Política de Privacidad en el pie de página, eliminando textos provisionales o avisos de demostración (`US-51`, `US-52`).
* **Coherencia bilingüe y accesibilidad:** Sincronización de claves i18n (`en_US` y `es_419`) y atributos ARIA en los controles interactivos del selector de segmentos (`US-53`, `US-54`).

| Repositorio | Rama | Commit ID | Mensaje de Commit | Fecha |
| :--- | :--- | :--- | :--- | :--- |
| `tux-squad/smartfinance-drive-landingpage` | `main` | [POR COMPLETAR] | `feat(tracking): integrate experiment telemetry events on landing page` | [POR COMPLETAR] |
| `tux-squad/smartfinance-drive-landingpage` | `main` | [POR COMPLETAR] | `fix(i18n): align en_US and es_419 labels and remove demo placeholders` | [POR COMPLETAR] |

**[POR COMPLETAR: Captura de pantalla de la Landing Page To-Be desplegada en producción mostrando la sección de planes transparentes y la consola de red registrando el envío de eventos]**

#### 8.3.3.3. Implemented To-Be Frontend-Web Application Evidence

En la aplicación web principal desarrollada en Vue.js + TypeScript (`smartfinance-drive-webapp`), desplegada en Vercel, se implementaron los tratamientos experimentales y las mejoras derivadas de las historias To-Be (`US-23` a `US-54`):

* **Asignación de variantes (Feature Flagging / Bucketing):** Implementación del servicio cliente que consulta la variante asignada al participante (Control vs. Tratamiento) garantizando consistencia por sesión/usuario sin exposición cruzada (`US-49`, `SP-03`).
* **Flujo guiado de capacidad financiera y simulación precargada:** Visualización de capacidad máxima de endeudamiento antes de simular (`US-23`), precarga de cuota recomendada (`US-24`), ajuste directo de plazo y cuota inicial en la ficha del vehículo (`US-34`, `US-35`) y proyección de depreciación integrada (`US-37`, `US-38`).
* **Exploración sin fricción y persistencia de intención:** Navegación libre por el catálogo y ficha técnica sin registro obligatorio (`US-41`), solicitando autenticación únicamente al guardar una simulación o contactar a la concesionaria, conservando el estado previo (`US-42`).
* **Instrumentación web y vista web móvil:** Registro de eventos de interacción tanto en escritorio (`US-45`) como en vista web móvil responsiva (`US-47`), además de mejoras de accesibilidad para lectores de pantalla (`US-53`).

| Repositorio | Rama | Commit ID | Mensaje de Commit | Fecha |
| :--- | :--- | :--- | :--- | :--- |
| `tux-squad/smartfinance-drive-webapp` | `main` | [POR COMPLETAR] | `feat(experiments): implement variant assignment and tracking plan events` | [POR COMPLETAR] |
| `tux-squad/smartfinance-drive-webapp` | `main` | [POR COMPLETAR] | `feat(simulation): add preloaded recommended installment and depreciation summary` | [POR COMPLETAR] |
| `tux-squad/smartfinance-drive-webapp` | `main` | [POR COMPLETAR] | `feat(catalog): allow guest browsing with state preservation on sign-up` | [POR COMPLETAR] |

**[POR COMPLETAR: Capturas de pantalla de la Web App To-Be mostrando: (1) Variante Control vs. Variante Tratamiento en el simulador/ficha de vehículo, (2) Vista web móvil responsiva y (3) Panel de concesionaria con resumen de estadísticas]**

#### 8.3.3.4. Implemented To-Be Native-Mobile Application Evidence

De acuerdo con el alcance experimental definido en la Sección 8.2 y 8.3.1, los experimentos fueron instrumentados y ejecutados sobre el ecosistema Web (Landing Page y Web App responsiva) y el Backend RESTful, manteniéndose la aplicación móvil nativa (`smartfinance-drive-mobile-app`) sin modificaciones funcionales en este incremento.

| Repositorio | Rama | Commit ID | Mensaje de Commit | Fecha |
| :--- | :--- | :--- | :--- | :--- |
| `tux-squad/smartfinance-drive-mobile-app` | `develop` | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] |

**[POR COMPLETAR: Captura de pantalla de la aplicación móvil nativa o evidencia de distribución/pruebas en dispositivo]**

#### 8.3.3.5. Implemented To-Be RESTful API and/or Serverless Backend Evidence

En el backend RESTful desarrollado en Java 17 y Spring Boot (`smartfinance-drive-platform`), desplegado mediante contenedores Docker en Render con base de datos PostgreSQL en Aiven, se implementaron los servicios de soporte a la experimentación:

* **Ingesta y persistencia de eventos de telemetría:** Implementación del endpoint `POST /api/v1/analytics/events` para recibir, validar y almacenar en PostgreSQL los eventos enviados desde la Landing Page y la Web App con marca de tiempo, identificador de sesión anónimo, variante asignada y metadatos del evento (`US-46`).
* **Servicio de asignación de variantes:** Implementación del endpoint `GET /api/v1/experiments/{experimentId}/assignment` para asignar de forma determinística o aleatoria balanceada la cohorte (Control / Tratamiento) a cada participante (`US-49`).
* **Consulta y exportación de métricas experimentales:** Implementación del endpoint `GET /api/v1/analytics/experiments/{experimentId}/export` que consolida las tasas de conversión y permite exportar los registros en formato CSV/JSON para su análisis estadístico (`US-48`).
* **Nuevas capacidades de negocio To-Be:** Endpoints para cálculo de capacidad máxima de endeudamiento (`US-23`), envío de solicitudes a evaluación multi-banco (`US-26`, `US-27`), resumen semanal de estadísticas por vehículo (`US-30`) y agendamiento/recordatorio de pruebas de manejo (`US-39`, `US-40`).

| Repositorio | Rama | Commit ID | Mensaje de Commit | Fecha |
| :--- | :--- | :--- | :--- | :--- |
| `tux-squad/smartfinance-drive-platform` | `main` | [POR COMPLETAR] | `feat(analytics): add experiment event ingestion and CSV export endpoints` | [POR COMPLETAR] |
| `tux-squad/smartfinance-drive-platform` | `main` | [POR COMPLETAR] | `feat(experiments): implement deterministic variant assignment service` | [POR COMPLETAR] |
| `tux-squad/smartfinance-drive-platform` | `main` | [POR COMPLETAR] | `feat(financing): add borrowing capacity calculation and multi-bank submission` | [POR COMPLETAR] |

**[POR COMPLETAR: Captura de pantalla de Swagger UI mostrando los nuevos endpoints de /analytics y /experiments, junto con una captura de los registros almacenados en PostgreSQL (Aiven)]**

#### 8.3.3.6. Team Collaboration Insights

Durante la ejecución de los Sprints To-Be del Capítulo VIII, el equipo mantuvo el flujo de trabajo colaborativo basado en GitFlow y Conventional Commits a través de los repositorios de la organización `tux-squad` en GitHub. Cada integrante asumió tareas específicas tanto en la instrumentación del código como en la recolección de datos y consolidación del informe:

* **Castillo Yataco, Mauricio Sebastian (`@M4uricioCastillo`):** Desarrolló la sección de Student Outcome, la Matriz Ética, las evaluaciones heurísticas en formato Anexo D (`6.3.3`), la documentación de la auditoría con IoTech, el diseño de entrevistas To-Be (`8.3.4.1`), los To-Be Sprint Backlogs (`8.3.3.1`), el resumen con GEES Framework (`8.6.2`) y la reescritura de las conclusiones finales.
* **Jonseck Choque, Oliver (`@Olizzy-upc`):** Ejecutó las pruebas de sistema (`ST-01` a `ST-18`), completó el cálculo de muestra (`8.2.5`), actualizó los resúmenes del Sprint 2, el registro de versiones, las métricas de entrevistas, las capturas de Collaboration Insights (`8.3.3.6`), la producción de los videos y el empaquetado final del entregable.
* **Cotrina Siclla, Sofia Alessandra (`@IamAndreek`):** Se encargó de realizar y documentar las entrevistas de validación To-Be, las evidencias de pipelines DevOps y análisis estático, la actualización de pruebas y prototipos (`6.1` y `4.5`), las evidencias de implementación To-Be (`8.3.3.2`–`8.3.3.5`), el análisis de resultados y aprendizaje continuo (`8.4` y `8.5`), la subsanación antes/después de la auditoría (`6.4.2.4`) y la bibliografía.
* **Machacca Soto, Aldo Jeanfranco (`@MarkOne-dev`):** Se encargó del desarrollo en la web, frontend y backend para implementar las *User Stories* del flujo To-Be.
* **Acosta Elera, Abraam Bernabe (`@AbraamAcostae`):** Se encargó del desarrollo e implementación de las funcionalidades en la aplicación móvil (*mobile*).

**[POR COMPLETAR: Capturas de GitHub Insights (Contributors y Commits over time) de los repositorios smartfinance-drive-platform, smartfinance-drive-webapp y smartfinance-drive-project-report correspondientes al periodo de TB2]**

### 8.3.4. To-Be Validation Interviews

#### 8.3.4.1. Diseño de Entrevistas

<p>
Las entrevistas de validación To-Be se realizan después de implementar las To-Be User Stories, para comprobar si los
cambios introducidos para los experimentos se entienden y resultan útiles, y para obtener evidencia cualitativa que
ayude a interpretar los resultados cuantitativos de la sección 8.4.1. Mantienen el formato de la sección 6.3.1:
sesiones moderadas de aproximadamente 25 minutos, con grabación síncrona de pantalla y audio y la métrica de
usabilidad <strong>Single Ease Question (SEQ)</strong> en los pasos clave. Se entrevista a representantes de los tres
segmentos objetivo. Las sesiones con compradores incluyen los recorridos de los Experimentos 1, 2 y 6 a 10, y las
sesiones con concesionarias, los de los Experimentos 3, 4 y 5, de modo que una misma sesión sirve para la entrevista
y para la prueba.
</p>

<p>
<strong>Elementos incluidos en la sesión de validación por segmento:</strong>
</p>

| Elemento | Segmento 1: Compradores interesados | Segmentos 2 y 3: Concesionarias de vehículos nuevos y usados |
|---|---|---|
| Landing Page | Botón «Explorar vehículos» hacia el catálogo sin cuenta (US-41). | Niveles de precio y botón «Solicitar demo» en la sección de planes (US-28 y US-29). |
| Web Application | Catálogo y ficha sin cuenta, y registro al guardar o contactar (US-41 y US-42), ficha con cuota ajustable en escritorio y vista web móvil (US-34, US-35 y US-36), resumen de depreciación y proyección completa (US-37 y US-38), horarios sugeridos para la prueba de manejo (US-39), perfil con precarga de la pre-evaluación (US-43 y US-44), pre-evaluación antes de simular (US-23), cuota recomendada y guardado de la simulación (US-24 y US-25), envío a evaluación desde el cuadro multi-banco y estado de la solicitud (US-26 y US-27), y uso del catálogo desde el celular (US-53 y US-54). | Ajuste de precio y marcado como vendido (US-31), clientes interesados con consentimiento (US-32) y gestión del inventario con confirmaciones y mensajes claros (US-33). |
| Correo electrónico | Recordatorio de la prueba de manejo (US-40). | Resumen semanal de estadísticas por vehículo (US-30). |
| Mobile Application | Cubierto mediante la vista web móvil responsiva de la aplicación web (US-36). | No aplica. |

<p>
<strong>User flows que forman parte del proceso de validación:</strong>
</p>

| # | User flow | Aplicación | Segmento | Experimento relacionado |
|---|---|---|---|---|
| 1 | Explorar el catálogo y la ficha sin cuenta, y registrarse al guardar una simulación. | Web y Landing Page | Compradores | E9 |
| 2 | Ajustar el plazo y la cuota inicial en la ficha y simular con esos valores. | Web (escritorio y vista web móvil) | Compradores | E6 |
| 3 | Ver el resumen de depreciación en la ficha y abrir la proyección completa. | Web | Compradores | E7 |
| 4 | Elegir un horario sugerido para la prueba de manejo y recibir el recordatorio. | Web y correo | Compradores | E8 |
| 5 | Completar el perfil financiero y abrir la pre-evaluación precargada. | Web | Compradores | E10 |
| 6 | Pre-evaluar la capacidad máxima de endeudamiento y simular con la cuota recomendada. | Web | Compradores | E1 |
| 7 | Guardar la simulación y retomarla desde el historial. | Web | Compradores | E1 |
| 8 | Comparar cotizaciones multi-banco y enviar la oferta elegida a evaluación desde el mismo cuadro. | Web | Compradores | E2 |
| 9 | Consultar el estado de la solicitud enviada. | Web | Compradores | E2 |
| 10 | Revisar los planes con precio y solicitar una demo. | Landing Page | Concesionarias | E3 |
| 11 | Leer el resumen semanal y ajustar el precio o marcar un vehículo como vendido. | Correo y Web | Concesionarias | E4 |
| 12 | Contactar a un cliente que simuló sobre un vehículo. | Web | Concesionarias | E4 |
| 13 | Publicar, consultar, editar y eliminar un vehículo. | Web | Concesionarias | E5 |

**Guía de Pautas To-Be — Segmento 1: Compradores interesados**

**Población objetivo:** Usuarios particulares (22 a 55 años) en búsqueda de financiamiento o compra de vehículos nuevos o seminuevos.

**Objetivo de la sesión:** Validar si el catálogo sin cuenta, la ficha con cuota ajustable, el resumen de depreciación, los horarios sugeridos, el perfil con precarga, la pre-evaluación previa y el envío desde el cuadro multi-banco se entienden y llevan al comprador al siguiente paso del financiamiento.

| Paso / Fase | Contexto o Pantalla | Tareas y Preguntas Guía del Facilitador | Indicador / Métrica |
| :---: | :--- | :--- | :---: |
| **Paso 1** | **Catálogo sin cuenta (US-41 y US-42)** | • Explore el catálogo y abra la ficha de un vehículo sin iniciar sesión. ¿Qué esperaba encontrar?<br>• Intente guardar una simulación. ¿Qué pensó cuando se le pidió registrarse? ¿Conservó lo que había elegido? | **SEQ (1 a 7)**<br>Llegada a una ficha sin cuenta |
| **Paso 2** | **Ficha con cuota ajustable (US-34 y US-35)** | • En la ficha del vehículo, cambie el plazo y la cuota inicial. ¿Qué entendió de la cuota que aparece?<br>• Pase al simulador desde la ficha. ¿Qué pensó al ver los valores ya cargados? | **SEQ (1 a 7)**<br>Inicio de la simulación desde la ficha |
| **Paso 3** | **Resumen de depreciación (US-37 y US-38)** | • ¿Qué entiende del resumen de valor que pierde el vehículo? ¿Abriría la proyección completa? ¿Por qué? | **SEQ (1 a 7)**<br>Interés en la proyección |
| **Paso 4** | **Prueba de manejo (US-39 y US-40)** | • Agende una prueba de manejo eligiendo uno de los horarios sugeridos. ¿Le quedó claro qué horario eligió?<br>• ¿Qué esperaría recibir antes de la cita? ¿Qué información debería traer el recordatorio? | **SEQ (1 a 7)**<br>Agendamiento de la cita |
| **Paso 5** | **Perfil y precarga (US-43 y US-44)** | • Complete su perfil con DNI e ingresos. ¿Qué le daría seguridad para ponerlos?<br>• Abra la pre-evaluación. ¿Qué pensó al verla ya precargada? | **SEQ (1 a 7)**<br>Esfuerzo y confianza del perfil |
| **Paso 6** | **Pre-evaluación previa (US-23)** | • Explique con sus palabras qué significan su score, su nivel de riesgo y su cuota máxima. ¿Qué haría con esa información? | **SEQ (1 a 7)**<br>Comprensión de la pre-evaluación |
| **Paso 7** | **Simulación y guardado (US-24 y US-25)** | • Arme una simulación con la cuota recomendada ya cargada y guárdela. ¿Dónde esperaba encontrarla después? | **SEQ (1 a 7)**<br>Tiempo hasta una simulación viable |
| **Paso 8** | **Comparación y envío desde el cuadro (US-26 y US-27)** | • Compare los bancos, elija una oferta y envíela a evaluación desde el mismo cuadro. ¿Qué información usó? ¿Qué lo frenaría?<br>• Después de enviar, ¿cómo sabría que el banco la recibió? ¿Quedó claro que lo decide el banco? | **SEQ (1 a 7)**<br>Disposición al envío de oferta |
| **Paso 9** | **Valor y confianza global** | • ¿Qué parte le ahorró tiempo y cuál se lo hizo perder?<br>• ¿Qué le preocuparía de que sus datos lleguen al banco? | Evaluación cualitativa de valor y confianza |

**Guía de Pautas To-Be — Segmento 2: Concesionarias de vehículos nuevos**

**Población objetivo:** Gerentes comerciales, jefes de ventas o asesores de concesionarias autorizadas de vehículos 0 km.

**Objetivo de la sesión:** Evaluar si los planes con precio, el resumen semanal y las acciones sobre los vehículos llevan a la concesionaria a actuar, y si puede gestionar su inventario sin asistencia.

| Paso / Fase | Contexto o Pantalla | Tareas y Preguntas Guía del Facilitador | Indicador / Métrica |
| :---: | :--- | :--- | :---: |
| **Paso 1** | **Planes con precio y demo (US-28 y US-29)** | • ¿Le queda claro qué obtiene en cada plan y qué le costaría? ¿Qué le falta para decidir?<br>• Solicite una demo. ¿Qué dudas tuvo al ver que es un piloto de 30 días sin cobro? | **SEQ (1 a 7)**<br>Aceptación del piloto |
| **Paso 2** | **Resumen semanal por correo (US-30)** | • Revise este resumen. ¿Qué vehículo atendería primero y por qué? ¿Qué dato falta? | **SEQ (1 a 7)**<br>Accionabilidad del resumen |
| **Paso 3** | **Ajuste de precio y marcado como vendido (US-31)** | • Cambie el precio de un vehículo y marque otro como vendido. ¿Qué tan fácil le resultó? | **SEQ (1 a 7)**<br>Acciones sobre el vehículo |
| **Paso 4** | **Clientes interesados (US-32)** | • ¿Qué haría con esta lista de clientes que simularon? ¿Qué le preocupa del consentimiento de los clientes? | **SEQ (1 a 7)**<br>Utilidad del contacto |
| **Paso 5** | **Gestión del inventario (US-33)** | • Publique, consulte, edite y elimine un vehículo sin ayuda.<br>• ¿Algún mensaje de error o de confirmación le resultó poco claro? | **SEQ (1 a 7)**<br>Tareas completadas sin asistencia |
| **Paso 6** | **Citas de prueba de manejo (US-39)** | • Revise una cita agendada por un comprador. ¿Qué datos necesita para prepararla?<br>• ¿Qué haría si el comprador no llega? | **SEQ (1 a 7)**<br>Utilidad de la cita para la concesionaria |
| **Paso 7** | **Precio y disposición de pago** | • ¿Cuál es el precio mensual que consideraría barato, conveniente, caro y demasiado caro?<br>• ¿Aceptaría un piloto de 30 días? | Aceptación del piloto y Van Westendorp |

**Guía de Pautas To-Be — Segmento 3: Concesionarias de vehículos usados**

**Población objetivo:** Dueños y encargados comerciales de concesionarias y patios de autos seminuevos y usados.

**Objetivo de la sesión:** Evaluar si los planes, el resumen semanal y las acciones sobre los vehículos ayudan a rotar el inventario y si la concesionaria acepta el piloto.

| Paso / Fase | Contexto o Pantalla | Tareas y Preguntas Guía del Facilitador | Indicador / Métrica |
| :---: | :--- | :--- | :---: |
| **Paso 1** | **Planes con precio y demo (US-28 y US-29)** | • ¿Le queda claro qué obtiene a cambio de la membresía? ¿Qué le falta para decidir?<br>• Solicite una demo. ¿Qué lo haría dudar de enviarla? | **SEQ (1 a 7)**<br>Aceptación del piloto |
| **Paso 2** | **Resumen semanal por correo (US-30)** | • Con la unidad de menor interés de este resumen, ¿bajaría el precio, mejoraría la publicación o contactaría clientes? | **SEQ (1 a 7)**<br>Accionabilidad del resumen |
| **Paso 3** | **Ajuste de precio y marcado como vendido (US-31)** | • Cambie el precio de una unidad y marque otra como vendida. ¿Qué tan fácil le resultó? | **SEQ (1 a 7)**<br>Acciones sobre el vehículo |
| **Paso 4** | **Clientes interesados (US-32)** | • ¿Qué haría en las siguientes 24 horas con un cliente que simuló sobre una unidad parada? | **SEQ (1 a 7)**<br>Utilidad del contacto |
| **Paso 5** | **Gestión del inventario (US-33)** | • Publique, consulte, edite y elimine una unidad sin ayuda.<br>• ¿Qué dato faltó en la ficha de un usado para dar confianza al comprador? | **SEQ (1 a 7)**<br>Tareas completadas sin asistencia |
| **Paso 6** | **Citas de prueba de manejo (US-39)** | • Revise una cita agendada por un comprador de una unidad usada. ¿Qué datos necesita para prepararla?<br>• ¿Qué haría si el comprador no llega? | **SEQ (1 a 7)**<br>Utilidad de la cita para la concesionaria |
| **Paso 7** | **Precio y disposición de pago** | • ¿Cuál es el precio mensual que consideraría barato, conveniente, caro y demasiado caro?<br>• ¿Aceptaría un piloto de 30 días? ¿Qué debería pasar para que renueve? | Aceptación del piloto y Van Westendorp |

**Guía de Pautas To-Be — Cierre Transversal (Compradores y Concesionarias)**

| Pregunta de Cierre | Objetivo de Evaluación |
| :--- | :--- |
| **Net Promoter Score (NPS):** Del 0 al 10, ¿qué tan probable es que recomiende SmartFinance Drive a un conocido o colega? ¿Por qué? | Índice de recomendación neta y satisfacción general |
| **Prioridad de Cambio:** De lo que vio hoy, ¿cuál es el cambio que más le ahorra tiempo y cuál cambiaría primero? | Punto de fricción prioritario para la reasignación del Question Backlog (8.4.2) |
| **Comentarios Libres:** ¿Hay algo que no le preguntamos y que considere importante comentar? | Hallazgos no estructurados y recomendaciones abiertas |

#### 8.3.4.2. Registro de Entrevistas

Cada entrevista se documenta con una ficha que contiene los datos del participante, la evidencia de la grabación y un resumen de lo ocurrido en cada paso de la guía To-Be. En el caso de las concesionarias, el resumen incluye además el precio y la disposición de pago frente al piloto de 30 días.

**Segmento 1 — Compradores interesados**

**Entrevista 1**

| Campo | Detalle |
| --- | --- |
| **Nombre y apellidos** | Andrea Arango |
| **Edad y distrito** | 28 años, San Juan de Lurigancho |
| **Segmento** | Compradores interesados |
| **Fecha y facilitador** | 02/12/2026 / Mauricio Sebastian Castillo Yataco |
| **Captura del video** | ![entrevista-s1-1](../assets/Chapter-8/entrevista-s1-1.png) |
| **URL en Microsoft Stream** | [Ver grabación de la entrevista](https://upcedupe-my.sharepoint.com/personal/u20231b120_upc_edu_pe/_layouts/15/stream.aspx?id=entrevista-tobe-andrea-arango) |
| **Timing de inicio y duración** | Inicio: 00:00 / Duración: 11:42 |
| **Resumen** | La participante exploró el catálogo sin registrarse, encontró con facilidad los filtros y valoró revisar las fichas de los vehículos antes de entregar sus datos (SEQ 7/7). Modificó el plazo y la cuota inicial y comprendió cómo cambiaba el financiamiento mensual (SEQ 6/7). Entendió la proyección de depreciación y consideró útil comparar vehículos nuevos y seminuevos (SEQ 6/7). Seleccionó un horario disponible para la prueba de manejo y entendió la confirmación de la cita, aunque sugirió incluir la dirección del concesionario en el recordatorio (SEQ 6/7). Completó sus datos financieros y valoró que la información se reutilizara automáticamente, aunque manifestó preocupación por la privacidad del DNI y de sus ingresos (SEQ 5/7). Comprendió el score, el riesgo y la capacidad máxima de endeudamiento, e identificó que la decisión definitiva corresponde al banco (SEQ 6/7). Utilizó la cuota recomendada y guardó la simulación para retomarla después (SEQ 7/7). Comparó las alternativas bancarias según la TCEA y la cuota mensual, y comprendió el envío a evaluación y el estado de la solicitud (SEQ 6/7). Consideró que la plataforma facilita la búsqueda de su primer automóvil y reduce el tiempo de comparación, aunque pidió mayor claridad sobre el tratamiento de sus datos personales. Mantuvo su rango de presupuesto de USD 12,000 a USD 16,000, con una cuota mensual deseada de S/ 1,100 a S/ 1,450. NPS: 9. Prioridad de cambio: permitir explorar el catálogo sin cuenta y reforzar la explicación sobre la privacidad de los datos. |

**Entrevista 2**

| Campo | Detalle |
| --- | --- |
| **Nombre y apellidos** | Alex Curi |
| **Edad y distrito** | 22 años, San Martín de Porres |
| **Segmento** | Compradores interesados |
| **Fecha y facilitador** | 03/12/2026 / Sofia Alessandra Cotrina Siclla |
| **Captura del video** | ![entrevista-s1-2](../assets/Chapter-8/entrevista-s1-2.png) |
| **URL en Microsoft Stream** | [Ver grabación de la entrevista](https://upcedupe-my.sharepoint.com/personal/u20231b120_upc_edu_pe/_layouts/15/stream.aspx?id=entrevista-tobe-alex-curi) |
| **Timing de inicio y duración** | Inicio: 00:00 / Duración: 10:56 |
| **Resumen** | El participante identificó rápidamente la función de exploración y navegó por las fichas sin necesidad de registrarse; consideró adecuada la organización de los filtros (SEQ 7/7). Modificó el plazo y la cuota inicial sin inconvenientes, aunque sugirió mostrar de inmediato el costo total del financiamiento (SEQ 7/7). Entendió el gráfico de depreciación y abrió la proyección completa para revisar el comportamiento futuro del vehículo (SEQ 6/7). Seleccionó una fecha y un horario para la prueba de manejo sin asistencia, pero sugirió permitir agregar la cita a su calendario personal (SEQ 6/7). Completó sus datos y reconoció que la precarga evita ingresar información repetida; consideró necesario explicar qué información se comparte con las entidades financieras (SEQ 6/7). Interpretó correctamente el score y la capacidad de endeudamiento, y diferenció la pre-evaluación de una aprobación crediticia (SEQ 7/7). Generó una simulación con la cuota recomendada y encontró rápidamente la opción de guardado (SEQ 7/7). Comparó las ofertas bancarias, eligió la alternativa con menor TCEA y valoró que el envío se realice desde el mismo cuadro comparativo (SEQ 7/7). Destacó la centralización de la información y la utilidad de comparar bancos en una sola plataforma. Su interés está en vehículos de USD 10,000 a USD 15,000, y prioriza el costo total y la tasa efectiva anual. NPS: 9. Prioridad de cambio: incorporar filtros avanzados, especialmente por transmisión, y detallar los costos totales del financiamiento. |

**Entrevista 3**

| Campo | Detalle |
| --- | --- |
| **Nombre y apellidos** | Jefrey Moscol |
| **Edad y distrito** | 25 años, Santiago de Surco |
| **Segmento** | Compradores interesados |
| **Fecha y facilitador** | 04/12/2026 / Sofia Alessandra Cotrina Siclla |
| **Captura del video** | ![entrevista-s1-3](../assets/Chapter-8/entrevista-s1-3.png) |
| **URL en Microsoft Stream** | [Ver grabación de la entrevista](https://upcedupe-my.sharepoint.com/personal/u20231b120_upc_edu_pe/_layouts/15/stream.aspx?id=entrevista-tobe-jefrey-moscol) |
| **Timing de inicio y duración** | Inicio: 00:00 / Duración: 12:18 |
| **Resumen** | El participante ingresó al catálogo y revisó las características de los vehículos sin registrarse; destacó la visibilidad del kilometraje y de las fotografías (SEQ 7/7). Modificó el plazo y la cuota inicial y comprendió la relación entre las cuotas y el costo total (SEQ 6/7). Revisó la depreciación, abrió la proyección completa y la consideró útil para decidir entre un vehículo nuevo y uno seminuevo (SEQ 7/7). Seleccionó un horario disponible para la prueba de manejo y comprendió la confirmación de la reserva, aunque solicitó mayor detalle sobre la ubicación del vehículo (SEQ 6/7). Completó el perfil financiero y valoró que los datos se cargaran automáticamente, pero pidió más detalle sobre la seguridad de la información (SEQ 6/7). Comprendió el score, el nivel de riesgo y la cuota máxima que podía asumir (SEQ 7/7). Generó una simulación viable y la guardó en el historial para consultarla después (SEQ 7/7). Comparó las tasas de distintas entidades y solicitó enviar la oferta seleccionada; sugirió presentar más detalle sobre las condiciones bancarias antes de confirmar (SEQ 6/7). Consideró que integrar la información vehicular y la financiera es una ventaja frente a los portales tradicionales. Prefiere vehículos seminuevos de USD 13,000 a USD 18,000, y prioriza el kilometraje, el estado y el costo de financiamiento. NPS: 9. Prioridad de cambio: mostrar las tasas y las condiciones de cada banco con mayor detalle antes de enviar la simulación. |

**Segmento 2 — Concesionarias de vehículos nuevos**

**Entrevista 1**

| Campo | Detalle |
| --- | --- |
| **Nombre y apellidos** | Angel Pariona |
| **Edad y distrito** | 32 años, Pueblo Libre |
| **Segmento** | Concesionarias de vehículos nuevos |
| **Fecha y facilitador** | 02/12/2026 / Sofia Alessandra Cotrina Siclla |
| **Captura del video** | ![entrevista-s2-1](../assets/Chapter-8/entrevista-s2-1.png) |
| **URL en Microsoft Stream** | [Ver grabación de la entrevista](https://upcedupe-my.sharepoint.com/personal/u20231b120_upc_edu_pe/_layouts/15/stream.aspx?id=entrevista-tobe-angel-pariona) |
| **Timing de inicio y duración** | Inicio: 00:00 / Duración: 12:36 |
| **Resumen** | El participante identificó las diferencias entre los planes y comprendió que el piloto de 30 días permite evaluar la plataforma antes de contratar una membresía; consideró clara la solicitud de demostración (SEQ 7/7). Identificó los vehículos con mayor interés en el resumen semanal y señaló que usaría las estadísticas para organizar las promociones comerciales (SEQ 6/7). Modificó el precio de una unidad y marcó otra como vendida sin inconvenientes, y valoró los mensajes de confirmación (SEQ 7/7). Identificó a los prospectos que habían realizado simulaciones, consideró útil conocer su capacidad financiera antes de contactarlos y prefirió WhatsApp para el primer acercamiento (SEQ 7/7). Publicó, consultó y editó vehículos sin asistencia; sugirió incorporar campos para los colores y las versiones disponibles de cada unidad (SEQ 6/7). Revisó las citas de prueba de manejo y consideró importante conocer el modelo, el horario y los datos de contacto del comprador (SEQ 6/7). En la evaluación de precios (Van Westendorp) consideró muy barato S/ 100, barato o conveniente S/ 250, caro pero aceptable S/ 420 y muy caro S/ 650. Aceptaría el piloto de 30 días y renovaría si recibe al menos diez contactos calificados durante el primer mes. NPS: 9. Prioridad de cambio: integrar la plataforma con el CRM comercial y permitir registrar versiones y colores de los vehículos. |

**Entrevista 2**

| Campo | Detalle |
| --- | --- |
| **Nombre y apellidos** | Esther Abigail Goñe Araccata |
| **Edad y distrito** | 20 años, Santiago de Surco |
| **Segmento** | Concesionarias de vehículos nuevos |
| **Fecha y facilitador** | 03/12/2026 / Sofia Alessandra Cotrina Siclla |
| **Captura del video** | ![entrevista-s2-2](../assets/Chapter-8/entrevista-s2-2.png) |
| **URL en Microsoft Stream** | [Ver grabación de la entrevista](https://upcedupe-my.sharepoint.com/personal/u20231b120_upc_edu_pe/_layouts/15/stream.aspx?id=entrevista-tobe-esther-abigail-gone-araccata) |
| **Timing de inicio y duración** | Inicio: 00:00 / Duración: 11:24 |
| **Resumen** | La participante comprendió las características de cada membresía y solicitó una demostración para evaluar la utilidad de los contactos generados; consideró atractivo el periodo de prueba sin cobro (SEQ 7/7). Identificó los modelos con más consultas en el resumen semanal y valoró recibir estadísticas periódicas para informar a la gerencia (SEQ 6/7). Actualizó el precio de una unidad y registró otra como vendida, y encontró sencillo el procedimiento (SEQ 7/7). Comprendió la información de los compradores interesados y consideró importante respetar el consentimiento antes de iniciar cualquier comunicación (SEQ 7/7). Completó las tareas de publicación y edición del inventario sin asistencia; sugirió incorporar una opción para publicar promociones y campañas comerciales (SEQ 6/7). Identificó los horarios de las citas de prueba de manejo y valoró conocer con anticipación los datos del comprador para preparar la atención (SEQ 7/7). En la evaluación de precios (Van Westendorp) consideró muy barato S/ 70, barato o conveniente S/ 200, caro pero aceptable S/ 350 y muy caro S/ 550. Aceptaría el piloto de 30 días, pero renovaría solo si los contactos recibidos se convierten en visitas o pruebas de manejo. NPS: 9. Prioridad de cambio: incorporar notificaciones por WhatsApp cuando llegue un nuevo prospecto y mejorar las estadísticas de visitas. |

**Entrevista 3**

| Campo | Detalle |
| --- | --- |
| **Nombre y apellidos** | Fabian Sandoval Cueto |
| **Edad y distrito** | 22 años, Jesús María |
| **Segmento** | Concesionarias de vehículos nuevos |
| **Fecha y facilitador** | 04/12/2026 / Sofia Alessandra Cotrina Siclla |
| **Captura del video** | ![entrevista-s2-3](../assets/Chapter-8/entrevista-s2-3.png) |
| **URL en Microsoft Stream** | [Ver grabación de la entrevista](https://upcedupe-my.sharepoint.com/personal/u20231b120_upc_edu_pe/_layouts/15/stream.aspx?id=entrevista-tobe-fabian-sandoval-cueto) |
| **Timing de inicio y duración** | Inicio: 00:00 / Duración: 10:48 |
| **Resumen** | El participante comprendió las diferencias entre las membresías y reconoció el beneficio de recibir compradores con información crediticia previa; solicitó una demostración antes de tomar una decisión comercial (SEQ 6/7). Identificó los vehículos con más visualizaciones y consideró que el resumen semanal permitiría orientar mejor la inversión publicitaria (SEQ 7/7). Actualizó el precio y marcó una unidad como vendida sin dificultad, y consideró adecuado el procedimiento (SEQ 7/7). Valoró que los prospectos hayan realizado una simulación financiera e indicó que priorizaría a los compradores con mayor intención de adquisición (SEQ 7/7). Publicó y editó una unidad sin asistencia, pero sugirió mostrar un indicador de disponibilidad para evitar consultas sobre vehículos ya vendidos (SEQ 6/7). Revisó las citas programadas y consideró importante contar con un mecanismo de confirmación para reducir las inasistencias (SEQ 6/7). En la evaluación de precios (Van Westendorp) consideró muy barato S/ 80, barato o conveniente S/ 220, caro pero aceptable S/ 380 y muy caro S/ 600. Aceptaría el piloto de 30 días y renovaría si la plataforma reduce el tiempo dedicado a atender consultas sin intención real de compra. NPS: 8. Prioridad de cambio: agregar indicadores de disponibilidad de vehículos y confirmaciones de asistencia a las pruebas de manejo. |

**Segmento 3 — Concesionarias de vehículos usados**

**Entrevista 1**

| Campo | Detalle |
| --- | --- |
| **Nombre y apellidos** | Yarkin Quispe |
| **Edad y distrito** | 28 años, Chorrillos |
| **Segmento** | Concesionarias de vehículos usados |
| **Fecha y facilitador** | 02/12/2026 / Mauricio Sebastian Castillo Yataco |
| **Captura del video** | ![entrevista-s3-1](../assets/Chapter-8/entrevista-s3-1.png) |
| **URL en Microsoft Stream** | [Ver grabación de la entrevista](https://upcedupe-my.sharepoint.com/personal/u20231b120_upc_edu_pe/_layouts/15/stream.aspx?id=entrevista-tobe-yarkin-quispe) |
| **Timing de inicio y duración** | Inicio: 00:00 / Duración: 09:36 |
| **Resumen** | El participante comprendió las características generales de los planes y reconoció que la plataforma podría ayudar a incrementar la visibilidad de sus vehículos; consideró interesante probarla antes de contratar una membresía (SEQ 6/7). Identificó los vehículos con menor interés en el resumen semanal y señaló que usaría esa información para decidir cuáles necesitan ajustes de precio (SEQ 5/7). Logró modificar el precio y marcar un vehículo como vendido sin dificultades importantes (SEQ 6/7). Comprendió que podía identificar a los compradores que habían realizado simulaciones y consideró útil contactarlos cuando exista interés concreto en una unidad (SEQ 6/7). Realizó las tareas de publicación y consulta del inventario sin asistencia, pero indicó que necesitaría más fotografías y detalles sobre el estado de conservación de los vehículos (SEQ 5/7). Comprendió los datos de las citas programadas y señaló que confirmaría la disponibilidad del vehículo antes de recibir al comprador (SEQ 6/7). En la evaluación de precios (Van Westendorp) consideró muy barato S/ 60, barato o conveniente S/ 180, caro pero aceptable S/ 300 y muy caro S/ 480. Aceptaría el piloto de 30 días y renovaría si observa un incremento de consultas y de visitas interesadas en sus vehículos. NPS: 8. Prioridad de cambio: simplificar la publicación de vehículos y permitir agregar más fotografías e información sobre su estado. |

**Entrevista 2**

| Campo | Detalle |
| --- | --- |
| **Nombre y apellidos** | Fernando Garayar |
| **Edad y distrito** | 24 años, Santiago de Surco |
| **Segmento** | Concesionarias de vehículos usados |
| **Fecha y facilitador** | 03/12/2026 / Sofia Alessandra Cotrina Siclla |
| **Captura del video** | ![entrevista-s3-2](../assets/Chapter-8/entrevista-s3-2.png) |
| **URL en Microsoft Stream** | [Ver grabación de la entrevista](https://upcedupe-my.sharepoint.com/personal/u20231b120_upc_edu_pe/_layouts/15/stream.aspx?id=entrevista-tobe-fernando-garayar) |
| **Timing de inicio y duración** | Inicio: 00:00 / Duración: 12:42 |
| **Resumen** | El participante comprendió los beneficios de las membresías y consideró que la plataforma podría reducir el tiempo de permanencia de los vehículos en el patio; solicitó una demostración para evaluar sus resultados (SEQ 7/7). Identificó las unidades con menor interés y señaló que usaría las estadísticas para decidir cuándo reducir los precios o mejorar las publicaciones (SEQ 7/7). Modificó correctamente el precio de una unidad y registró otra como vendida, y consideró que las confirmaciones evitan errores de gestión (SEQ 7/7). Valoró especialmente los contactos de compradores que ya realizaron simulaciones de financiamiento e indicó que priorizaría comunicarse con ellos durante las primeras 24 horas (SEQ 7/7). Publicó, consultó y editó vehículos sin asistencia; sugirió incorporar información sobre kilometraje, historial de mantenimiento e informe mecánico para aumentar la confianza del comprador (SEQ 6/7). Identificó correctamente las citas programadas y consideró necesario recibir notificaciones anticipadas para preparar el vehículo (SEQ 7/7). En la evaluación de precios (Van Westendorp) consideró muy barato S/ 60, barato o conveniente S/ 180, caro pero aceptable S/ 300 y muy caro S/ 480. Aceptaría el piloto de 30 días y pagaría por la membresía si consigue reducir al menos diez días la permanencia promedio de los vehículos en el patio. NPS: 9. Prioridad de cambio: incorporar un campo para el informe mecánico y facilitar la carga de fotografías desde dispositivos móviles. |

**Entrevista 3**

| Campo | Detalle |
| --- | --- |
| **Nombre y apellidos** | Lupe De la Cruz |
| **Edad y distrito** | 23 años, El Agustino |
| **Segmento** | Concesionarias de vehículos usados |
| **Fecha y facilitador** | 04/12/2026 / Sofia Alessandra Cotrina Siclla |
| **Captura del video** | ![entrevista-s3-3](../assets/Chapter-8/entrevista-s3-3.png) |
| **URL en Microsoft Stream** | [Ver grabación de la entrevista](https://upcedupe-my.sharepoint.com/personal/u20231b120_upc_edu_pe/_layouts/15/stream.aspx?id=entrevista-tobe-lupe-de-la-cruz) |
| **Timing de inicio y duración** | Inicio: 00:00 / Duración: 13:06 |
| **Resumen** | La participante comprendió la propuesta de valor y reconoció que los compradores con financiamiento pre-evaluado son una oportunidad para incrementar las ventas; consideró conveniente comenzar con el plan básico (SEQ 6/7). Identificó los vehículos que necesitaban más atención y señaló que usaría las estadísticas para decidir cuándo modificar precios o renovar las fotografías (SEQ 6/7). Modificó el precio de una unidad y marcó otra como vendida, y consideró que el proceso es sencillo y evita mantener información desactualizada (SEQ 7/7). Identificó los contactos generados a partir de las simulaciones y manifestó que priorizaría a quienes tienen una capacidad de financiamiento compatible con el precio del vehículo (SEQ 7/7). Completó las tareas de publicación, consulta y edición del inventario sin asistencia; sugirió incluir fotografías adicionales del interior y del exterior, y un campo para registrar observaciones sobre el estado del automóvil (SEQ 6/7). Comprendió la información de las citas y consideró útil conocer con anticipación el horario y las características del comprador (SEQ 6/7). En la evaluación de precios (Van Westendorp) consideró muy barato S/ 70, barato o conveniente S/ 190, caro pero aceptable S/ 320 y muy caro S/ 500. Aceptaría el piloto de 30 días y renovaría si recibe compradores interesados que concreten visitas y pruebas de manejo. NPS: 9. Prioridad de cambio: mejorar la presentación de las fichas de vehículos usados con fotografías adicionales y campos para registrar su estado de conservación. |

## 8.4. Experiment Aftermath & Analysis

### 8.4.1. Analysis and Interpretation of Results

Tras ejecutar los experimentos diseñados en la Sección 8.2 durante el periodo de recolección definido, se exportaron los registros de telemetría desde el módulo de analítica (`US-48`) y se contrastaron cuantitativamente las métricas de negocio entre el grupo de Control y el grupo Experimental (Tratamiento) bajo un nivel de significancia α = 0.05.

**Experimento 1 ([POR COMPLETAR: EXP-01 — Título del Experimento 1 según 8.1.5])**

* **Hipótesis evaluada (H₁):** [POR COMPLETAR: Copiar enunciado de H₁ de la Sección 8.2.1]
* **Métrica principal de dominio:** [POR COMPLETAR: Nombre de la métrica de la Sección 8.2.2]
* **Tamaño de muestra alcanzado (n):** Control = [POR COMPLETAR] participantes | Tratamiento = [POR COMPLETAR] participantes.

| Grupo / Cohorte | Participantes (n) | Conversiones / Eventos Éxito | Tasa Observada (%) | Diferencia Relativa (Lift) | Valor p (p-value) | Resultado Estadístico |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| Control (As-Is) | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] | — | — | Línea base |
| Tratamiento (To-Be) | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] |

* **Interpretación y Decisión:** [POR COMPLETAR: Explicar si se rechaza o no la hipótesis nula H₀, si se alcanzó el Efecto Mínimo Detectable (MDE) establecido en 8.2.5, qué aprendizajes cualitativos de las entrevistas To-Be (8.3.4) respaldan el resultado y si la funcionalidad se adopta en producción, se itera o se descarta.]

**Experimento 2 ([POR COMPLETAR: EXP-02 — Título del Experimento 2 según 8.1.5])**

* **Hipótesis evaluada (H₁):** [POR COMPLETAR: Copiar enunciado de H₁ de la Sección 8.2.1]
* **Métrica principal de dominio:** [POR COMPLETAR: Nombre de la métrica de la Sección 8.2.2]
* **Tamaño de muestra alcanzado (n):** Control = [POR COMPLETAR] participantes | Tratamiento = [POR COMPLETAR] participantes.

| Grupo / Cohorte | Participantes (n) | Conversiones / Eventos Éxito | Tasa Observada (%) | Diferencia Relativa (Lift) | Valor p (p-value) | Resultado Estadístico |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| Control (As-Is) | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] | — | — | Línea base |
| Tratamiento (To-Be) | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] |

* **Interpretación y Decisión:** [POR COMPLETAR: Explicar si se rechaza o no H₀, contraste con el MDE y decisión de producto resultante.]

*(Nota: Replicar la subsección anterior si el equipo ejecutó un tercer experimento EXP-03.)*

**[POR COMPLETAR: Gráficos comparativos de resultados (tasas de conversión, embudos o intervalos de confianza) generados a partir de los datos exportados del experimento]**

### 8.4.2. Re-scored and Re-prioritized Question Backlog

Con base en la evidencia empírica recolectada durante la ejecución de los experimentos y las entrevistas de validación To-Be, el equipo reevaluó los cuatro criterios del sistema de puntuación (Confianza, Riesgo, Impacto e Interés) sobre el Question Backlog definido en la Sección 8.1.4. Las preguntas ya respondidas redujeron su incertidumbre (incrementando la Confianza y disminuyendo el Riesgo residual), dando paso en prioridad a nuevas interrogantes surgidas del análisis.

| ID Pregunta | Pregunta de Investigación | Estado | Confianza (1-5) | Riesgo (1-5) | Impacto (1-5) | Interés (1-5) | Puntaje Anterior | Nuevo Puntaje | Nueva Prioridad |
| :--- | :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| Q-01 | [POR COMPLETAR] | Respondida (EXP-01) | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] | Completada |
| Q-02 | [POR COMPLETAR] | Respondida (EXP-02) | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] | Completada |
| Q-03 | [POR COMPLETAR] | Pendiente | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] | 1 (Alta) |
| Q-04 | [POR COMPLETAR] | Nueva | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] | [POR COMPLETAR] | — | [POR COMPLETAR] | 2 (Alta) |

## 8.5. Continuous Learning

### 8.5.1. Shareback Session Artifacts: Learning Workflow

Para institucionalizar los hallazgos obtenidos en los experimentos y transformarlos en decisiones accionables de producto, el equipo realizó una sesión de Shareback siguiendo el flujo de aprendizaje continuo (*Learning Workflow*) del marco XDPD:

* **Consolidación de Evidencia Cuantitativa y Cualitativa:** Se cruzaron los resultados estadísticos de la Sección 8.4.1 con las observaciones recogidas en las entrevistas de validación To-Be (Sección 8.3.4.2).
* **Síntesis de Aprendizajes Clave (Key Takeaways):**
  * **Hallazgo Validado:** [POR COMPLETAR: Resumir el hallazgo validado en la sesión de Shareback]
  * **Hallazgo Refutado o Ajustado:** [POR COMPLETAR: Indicar qué supuesto inicial no comportó el impacto esperado y por qué]
* **Decisiones sobre el Producto (Perseverar, Pivotar o Descartar):**
  * **Perseverar (Integrar permanentemente al Core):** [POR COMPLETAR: Listar funcionalidades que pasan a ser estándar en producción]
  * **Iterar / Pivotar:** [POR COMPLETAR: Listar ajustes de UX o reglas de negocio detectados para el siguiente ciclo]
* **Actualización del Roadmap y Próximo Ciclo:** Alimentación del Question Backlog repriorizado (Sección 8.4.2) para planificar la siguiente iteración de descubrimiento continuo.

**Acta y registro de la sesión de Shareback:**

* **Fecha:** [POR COMPLETAR]
* **Participantes:** Acosta Elera, Abraam Bernabe; Castillo Yataco, Mauricio Sebastian; Cotrina Siclla, Sofia Alessandra; Jonseck Choque, Oliver; Machacca Soto, Aldo Jeanfranco.
* **Enlace al tablero colaborativo (Miro / Notion / Confluence):** [POR COMPLETAR]

**[POR COMPLETAR: Captura de pantalla del tablero de Shareback Session / Learning Workflow del equipo tux-squad]**

## 8.6. To-Be Software Platform Pre-launch

### 8.6.1. About-the-Product Intro Video

Para presentar la versión evolucionada (To-Be) de SmartFinance Drive de cara a su prelanzamiento comercial, el equipo produjo un video promocional y demostrativo dirigido tanto a compradores interesados como a concesionarias de vehículos nuevos y usados.

**Contenido y estructura del video:**

* Presentación de la problemática de fragmentación del mercado automotriz y falta de transparencia crediticia.
* Demostración de las funcionalidades clave incorporadas tras la fase experimental (catálogo unificado sin fricción, simulador financiero con cuota recomendada, proyección de depreciación y panel de gestión B2B).
* Testimonios reales de participantes de los segmentos objetivo recogidos durante las entrevistas de validación.
* **Duración:** [POR COMPLETAR: mm:ss (entre 01:00 y 03:00 según Anexo C)]
* **Enlace en Microsoft Stream / OneDrive:** [POR COMPLETAR]
* **Enlace en YouTube (incrustado en la Landing Page):** [POR COMPLETAR]

**[POR COMPLETAR: Captura de pantalla representativa (thumbnail) del video About-the-Product To-Be]**

### 8.6.2. Resumen usando GEES Framework

A continuación se presenta la evaluación integral de la plataforma SmartFinance Drive en su estado To-Be mediante el marco de referencia GEES (*Global, Economic, Environmental, Social*), alineado con las dimensiones del Student Outcome ABET-EAC 4 y el Anexo F:

| Lente GEES | Indicador / Criterio Clave | Hallazgo / Estado del Sistema (SmartFinance Drive To-Be) | Estándar Internacional de Referencia |
| :--- | :--- | :--- | :--- |
| **Global** | Interoperabilidad, soberanía de datos y cumplimiento normativo transfronterizo. | Arquitectura desacoplada basada en APIs RESTful con intercambio estandarizado JSON y soporte multilingüe (`en_US` y `es_419`). Los datos personales y financieros se almacenan cifrados en tránsito (TLS/HTTPS) y en reposo en PostgreSQL (Aiven), cumpliendo la Ley N.° 29733 de Protección de Datos Personales y principios internacionales de privacidad. | **ISO/IEC 27001** (Seguridad de la Información) / **ISO/IEC 27701** (Privacidad) |
| **Economic** | Costo total de propiedad (TCO), eficiencia operativa y retorno de inversión (ROI). | Despliegue modular sobre infraestructura cloud escalable (Vercel, Render con contenedores Docker y Aiven PostgreSQL) que minimiza costos fijos iniciales. Para las concesionarias, la precalificación crediticia reduce el Costo de Adquisición de Clientes (CAC) al filtrar prospectos sin capacidad de pago y acelera la rotación de inventario estancado. | **ISO/IEC 25010** (Calidad del Software y de los Sistemas) / Marcos de Gestión Financiera TI |
| **Environmental** | Huella de carbono, eficiencia energética y reducción de desplazamientos físicos. | La digitalización del descubrimiento de vehículos, simulación financiera y pre-evaluación crediticia remota evita múltiples visitas presenciales innecesarias a concesionarias y agencias bancarias, reduciendo desplazamientos vehiculares urbanos y emisiones asociadas de CO₂. Asimismo, el uso de caché en consultas y contenedores ligeros optimiza el consumo de cómputo en la nube. | **ISO 14001** (Gestión Ambiental) / **GHG Protocol** (Alcance 1, 2 y 3) |
| **Social** | Accesibilidad (UX/UI), transparencia financiera y protección al usuario. | Interfaz web responsiva diseñada bajo criterios de accesibilidad (a11y, contraste adecuado, etiquetas semánticas y atributos ARIA) y diseño inclusivo. La plataforma promueve la toma de decisiones financieras informadas mostrando de forma transparente la TEA, TCEA, cuota mensual y depreciación estimada, sin intermediación bancaria engañosa y con consentimiento explícito del usuario para el tratamiento de sus datos. | **ISO 26000** (Responsabilidad Social) / **WCAG 2.2** (Accesibilidad Web) / Principios ODS de la ONU |
