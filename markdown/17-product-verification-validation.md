# Part II: Verification, Validation & Pipeline

# Capítulo VI: Product Verification & Validation

Este capítulo documenta la estrategia de pruebas aplicada al backend de SmartFinance Drive (`smartfinance-drive-platform`), una aplicación Spring Boot 4.1.1 con Java 26 organizada en bounded contexts bajo Domain-Driven Design. Para el hito TB1 se cubren las cuatro secciones de **Testing Suites & Validation**: pruebas unitarias de entidades, pruebas de integración, Behavior-Driven Development y pruebas de sistema.

Los contextos que se consideran *core* son los más críticos para el negocio del marketplace y del simulador financiero:

| Bounded context | Por qué es core |
| --- | --- |
| IAM | Registro, autenticación con JWT y roles; es la puerta de entrada de todo el sistema. |
| Catalog | Gestión de vehículos publicados; el simulador lee de aquí el precio y las características. |
| Financing | Cálculo del cronograma de pagos (método francés), TCEA, TIR, VAN y solicitudes de crédito. |
| Scoring | Evaluación de riesgo crediticio (DTI y nivel de riesgo A/B/C) que ajusta la tasa. |

Además se prueban los *value objects* compartidos (`Money`, `Percent`) porque todos los contextos dependen de ellos para los cálculos monetarios.

**Herramientas de prueba utilizadas**

| Herramienta | Uso |
| --- | --- |
| JUnit Jupiter | Motor de ejecución y aserciones de todas las pruebas. |
| Mockito | Simulación de repositorios, servicios de aplicación y clientes externos. |
| Spring MockMvc (`@WebMvcTest`) | Pruebas de integración de la capa HTTP con Spring Security. |
| Spring Security Test | Simulación de usuarios autenticados y roles (`@WithMockUser`). |
| Cucumber (Gherkin) | Escenarios BDD sobre las reglas de negocio del dominio. |

**Inventario del conjunto de pruebas del repositorio**

El repositorio contiene 90 clases de prueba en `src/test/java` con 405 métodos de prueba (403 anotados con `@Test` y 2 con `@ParameterizedTest`), distribuidos así:

| Bounded context | Clases de prueba | Métodos de prueba |
| --- | ---: | ---: |
| IAM | 24 | 118 |
| Partners | 16 | 96 |
| Analytics | 4 | 32 |
| Billing | 11 | 30 |
| Catalog | 5 | 28 |
| Shared (value objects, seguridad) | 3 | 22 |
| CRM | 4 | 19 |
| Profiles | 6 | 17 |
| Financing | 6 | 16 |
| Scoring | 4 | 12 |
| Projections | 4 | 11 |
| Consultations | 2 | 3 |
| Aplicación (`SmartfinanceDrivePlatformApplicationTests`) | 1 | 1 |

## 6.1. Testing Suites & Validation

### 6.1.1. Core Entities Unit Tests

Las pruebas unitarias de entidades verifican que los agregados, los *value objects* y los servicios de dominio cumplan sus reglas de negocio **en aislamiento**, sin base de datos ni contexto de Spring. Cada prueba construye el objeto directamente y valida el estado resultante o la excepción de dominio (`DomainValidationException`) cuando se viola una invariante.

**Pruebas por contexto**

**IAM**

| Clase probada | Clase de prueba | Pruebas | Comportamientos verificados |
| --- | --- | ---: | --- |
| `User` (aggregate root) | `UserTest` | 4 | Creación con usuario y contraseña válidos y rol `ROLE_USER` por defecto; rechazo de correos inválidos, vacíos o nulos; rechazo de contraseñas vacías o nulas; alta y baja de roles. |
| `UserCommandServiceImpl` | `UserCommandServiceImplTest` | 11 | Asignación de `ROLE_DEALER` y `ROLE_FINANCIAL_INSTITUTION` solo si el RUC está activo, habido y con CIIU correcto; rechazo con CIIU no automotriz o no financiero; verificación corporativa con dominio no autorizado, límite de 5 solicitudes diarias, enfriamiento de 60 segundos y código OTP inválido. |
| `JwtTokenService` | `JwtTokenServiceTest` | 4 | Generación y extracción del usuario desde el JWT; validación de tokens válidos e inválidos; validación por tipo de token (acceso y refresco); rechazo de secretos nulos o menores de 32 caracteres. |

**Catalog**

| Clase probada | Clase de prueba | Pruebas | Comportamientos verificados |
| --- | --- | ---: | --- |
| `Vehicle` (aggregate root) | `VehicleTest` | 7 | Creación válida; rechazo de marca vacía, modelo en blanco, año de fabricación inválido (1899), condición fuera de catálogo y precio nulo; actualización de detalles. |
| `FuzzySearchUtils` | `FuzzySearchUtilsTest` | 4 | Distancia de Levenshtein exacta y con errores tipográficos, similitud por trigramas y coincidencia aproximada para la búsqueda del catálogo. |

**Financing**

| Clase probada | Clase de prueba | Pruebas | Comportamientos verificados |
| --- | --- | ---: | --- |
| `FinancingPlanBuilder` (servicio de dominio) | `FinancingPlanBuilderTest` | 3 | Cronograma francés estándar sin gracia (24 cuotas, monto financiado de 16 000 USD, saldo final cero, TCEA positiva); periodo de gracia total con capitalización de intereses; Compra Inteligente con cuota balón de 9 000 USD al final del plazo. |
| `Simulation` (aggregate root) | `SimulationTest` | 2 | Al crear la simulación se calculan automáticamente el cronograma (24 periodos), el monto financiado, la TCEA, la TIR y el VAN; rechazo de títulos nulos o en blanco. |
| `CreditApplication` (aggregate root) | `CreditApplicationTest` | 5 | Estado inicial `PENDING`; transición `PENDING` → `IN_REVIEW`; imposibilidad de modificar el estado terminal `DISBURSED`, de volver a `PENDING` y de desembolsar sin aprobación previa. |

**Scoring**

| Clase probada | Clase de prueba | Pruebas | Comportamientos verificados |
| --- | --- | ---: | --- |
| `CreditScoringEngine` (servicio de dominio) | `CreditScoringEngineTest` | 4 | Tier A (DTI ≤ 30 %, aprobado, ajuste de tasa de 1.5), Tier B (30 % < DTI ≤ 45 %, aprobado condicionalmente, sin ajuste), Tier C (DTI > 45 %, rechazado, ajuste de 2.5); rechazo de ingreso cero. |
| `CreditScore` (aggregate root) | `CreditScoreTest` | 2 | Evaluación automática del nivel de riesgo y estado al crear el agregado; rechazo de `profileId` nulo o en blanco. |

**Shared (value objects usados por todos los contextos)**

| Clase probada | Clase de prueba | Pruebas | Comportamientos verificados |
| --- | --- | ---: | --- |
| `Money` | `MoneyTest` | 10 | Creación válida y con moneda por defecto; rechazo de importes inválidos; suma y resta; rechazo de operaciones entre monedas distintas; multiplicación por entero y por decimal; comparaciones. |
| `Percent` | `PercentTest` | 6 | Creación válida e inválida, fábricas `of` y `fromDecimal`, conversión a decimal y formato de texto. |

**Ejemplos de pruebas**

**`UserTest` — gestión de roles del agregado `User`**

```java
@DisplayName("User Aggregate Root Unit Tests")
class UserTest {

    @Test
    @DisplayName("Should allow adding and removing roles")
    void shouldAddAndRemoveRoles() {
        User user = new User(new Username("admin@smartfinance.com"), new Password("SecretPassword123!"));

        user.addRole(Roles.ROLE_ADMIN);
        assertEquals(2, user.getRoles().size());
        assertTrue(user.getRoles().contains(Roles.ROLE_ADMIN));

        user.removeRole(Roles.ROLE_ADMIN);
        assertEquals(1, user.getRoles().size());
        assertFalse(user.getRoles().contains(Roles.ROLE_ADMIN));
    }
}
```

**`CreditScoringEngineTest` — clasificación de riesgo por DTI**

```java
@Test
@DisplayName("Should evaluate Tier A (Low Risk) when DTI <= 30%")
void shouldEvaluateTierAWhenDtiIsLow() {
    Money monthlyIncome = Money.of(5000.0, "PEN");
    Money installment = Money.of(1200.0, "PEN"); // DTI = 24%

    CreditScoringEngine.EvaluationResult result = engine.evaluateRisk(monthlyIncome, installment);

    assertEquals(RiskTier.TIER_A, result.riskTier());
    assertEquals(ScoringStatus.APPROVED, result.status());
    assertEquals(new BigDecimal("1.500000"), result.rateAdjustment().value());
    assertTrue(result.dtiRatio().value().compareTo(new BigDecimal("30.0")) <= 0);
}
```

**`FinancingPlanBuilderTest` — cronograma francés sin gracia**

```java
@Test
@DisplayName("Should generate valid French payment schedule for standard credit without grace")
void shouldGenerateStandardPaymentSchedule() {
    // precio 20 000 USD, cuota inicial 20 %, TEA 12 %, 24 meses
    FinancingPlanBuilder.CalculationOutput output = builder.buildPlan(
            vehiclePrice, downPayment, balloon, tea, desgravamen, vehicleInsFee,
            vehicleInsType, loanTermMonths, graceType, graceMonths, initialFees,
            discountRate, startDate
    );

    assertEquals(24, output.periods().size());
    assertEquals(new BigDecimal("16000.00"), output.financedAmount().amount());
    assertEquals(new BigDecimal("4000.00"), output.downPaymentAmount().amount());

    PaymentPeriod lastPeriod = output.periods().get(23);
    assertEquals(new BigDecimal("0.00"), lastPeriod.getFinalBalance().amount());
    assertTrue(output.tcea().value().compareTo(BigDecimal.ZERO) > 0);
}
```

**`CreditApplicationTest` — máquina de estados de la solicitud de crédito**

```java
@Test
@DisplayName("Should throw exception when attempting to change terminal status DISBURSED")
void shouldPreventChangingTerminalDisbursedState() {
    CreditApplication app = createSampleApplication();
    app.updateStatus("PRE_APPROVED", "Pre approved");
    app.updateStatus("DISBURSED", "Disbursed funds");

    assertThrows(DomainValidationException.class, () ->
        app.updateStatus("REJECTED", "Cannot alter terminal state")
    );
}
```

**Ejecución de las pruebas**

Las pruebas se ejecutan con Maven desde la raíz del repositorio `smartfinance-drive-platform` (requiere JDK 26, según `pom.xml`):

```bash
./mvnw test
```

Para ejecutar solo las pruebas unitarias de los contextos core:

```bash
./mvnw test -Dtest="UserTest,UserCommandServiceImplTest,JwtTokenServiceTest,VehicleTest,FuzzySearchUtilsTest,FinancingPlanBuilderTest,SimulationTest,CreditApplicationTest,CreditScoringEngineTest,CreditScoreTest,MoneyTest,PercentTest"
```

| Alcance ejecutado | Pruebas ejecutadas | Exitosas | Fallidas | Omitidas |
| --- | ---: | ---: | ---: | ---: |
| Pruebas unitarias de entidades core (12 clases) | 62 | 62 | 0 | 0 |

**Desglose por bounded context**

| Bounded context | Clases de prueba | Pruebas ejecutadas | Exitosas | Fallidas |
| --- | ---: | ---: | ---: | ---: |
| IAM | 3 | 19 | 19 | 0 |
| Catalog | 2 | 11 | 11 | 0 |
| Financing | 3 | 10 | 10 | 0 |
| Scoring | 2 | 6 | 6 | 0 |
| Shared | 2 | 16 | 16 | 0 |
| **Total** | **12** | **62** | **62** | **0** |

![Figura 6.1](../assets/Chapter-6/figura-6-1.png)

### 6.1.2. Core Integration Tests

Las pruebas de integración verifican que los controladores REST interactúen correctamente con la capa de aplicación, con la seguridad de Spring Security y con el manejo de errores, devolviendo los códigos de estado HTTP esperados. Se aplican dos niveles:

1. **Pruebas de controladores con servicios simulados.** Cada controlador se instancia con sus servicios de aplicación simulados con Mockito y se invoca como lo haría Spring MVC. Validan el mapeo recurso ↔ comando/consulta y el código de estado (`201 Created`, `200 OK`, `204 No Content`).
2. **Pruebas de integración de la capa HTTP con `@WebMvcTest` y `MockMvc`.** Levantan el contexto web de Spring con la cadena de seguridad y envían peticiones HTTP reales contra los controladores. Validan autenticación (`401`), autorización por rol y propiedad (`403`), validación de entrada (`400`) y respuestas exitosas (`200`).

**Pruebas de controladores core**

| Controlador | Clase de prueba | Pruebas | Escenarios verificados |
| --- | --- | ---: | --- |
| `AuthenticationController` (IAM) | `AuthenticationControllerTest` | 4 | `201 Created` en registro; `200 OK` con `token` y `refreshToken` en inicio de sesión, renovación de token e inicio de sesión con Google. |
| `VehiclesController` (Catalog) | `VehiclesControllerTest` | 10 | Creación de vehículo; consulta por id, por usuario y propias; subida de imagen (y borrado de la anterior); listado con filtros vacíos; límite de tamaño de página a 50; rechazo de condición de filtro inválida. |
| `SimulationsController` (Financing) | `SimulationsControllerTest` | 3 | `201 Created` al crear la simulación con el cronograma de 24 pagos en la respuesta; `200 OK` al listar; `204 No Content` al eliminar. |
| `CreditApplicationsController` (Financing) | `CreditApplicationsControllerTest` | 1 | Listado de solicitudes de crédito del usuario. |
| `CreditScoresController` (Scoring) | `CreditScoresControllerTest` | 4 | `201 Created` con `riskTier = TIER_A` al evaluar; `200 OK` al listar y al consultar por perfil; `204 No Content` al eliminar. |

**`SimulationsControllerTest` — creación de una simulación (extracto)**

```java
@Test
@DisplayName("Should create simulation and return 201 Created with full payload")
void shouldCreateSimulation() {
    UsernamePasswordAuthenticationToken auth = new UsernamePasswordAuthenticationToken(
            "usr-1", "password", Collections.emptyList()
    );
    auth.setDetails(new SecurityUtils.AuthenticatedUserDetails("usr-1", "usr-1"));
    SecurityContextHolder.getContext().setAuthentication(auth);

    when(simulationCommandService.handle(any(CreateSimulationCommand.class)))
            .thenReturn(Optional.of(sampleSimulation));

    ResponseEntity<SimulationResource> response = simulationsController.createSimulation(resource);

    assertEquals(HttpStatus.CREATED, response.getStatusCode());
    assertEquals("RAV4 BCP 2026", response.getBody().title());
    assertEquals(24, response.getBody().paymentSchedule().size());
}
```

**`CreditScoresControllerTest` — evaluación de riesgo (extracto)**

```java
@Test
@DisplayName("Should evaluate credit score and return 201 Created")
void shouldEvaluateCreditScore() {
    when(creditScoreCommandService.handle(any(EvaluateCreditScoreCommand.class)))
            .thenReturn(Optional.of(sampleScore));

    ResponseEntity<CreditScoreResource> response = creditScoresController.evaluateCreditScore(resource);

    assertEquals(HttpStatus.CREATED, response.getStatusCode());
    assertEquals("prof-100", response.getBody().profileId());
    assertEquals("TIER_A", response.getBody().riskTier());
}
```

**Pruebas de integración HTTP con MockMvc**

| Clase de prueba | Contexto | Pruebas | Escenarios verificados |
| --- | --- | ---: | --- |
| `CorporateVerificationWebMvcSecurityTest` | IAM | 9 | Las consultas y el inicio de verificación corporativa exigen autenticación; con sesión válida responden correctamente; iniciar o confirmar la verificación de otro usuario es `403 Forbidden`, salvo que sea el propio usuario o un administrador. |
| `PhoneVerificationWebMvcTest` | IAM | 4 | Verificación de token de Firebase: éxito, token inválido, token en blanco y servicio no disponible. |
| `FinancialEntitiesWebMvcSecurityTest` | Partners | 6 | `403 Forbidden` al modificar una entidad ajena, al registrar benchmarks de tasas sin ser propietario, al suplantar el `userId` y al subir un logo con rol de usuario; permitido para el rol de institución financiera. |
| `AnalyticsWebMvcSecurityTest` | Analytics | 10 | Un concesionario o un banco solo consulta sus propias métricas (se bloquea el acceso a datos de otro, IDOR); el administrador consulta cualquiera; periodo inválido responde `400 Bad Request`; el panel de administración está vedado a no administradores. |

**`AnalyticsWebMvcSecurityTest` — un concesionario no puede leer las métricas de otro (IDOR)**

```java
@Test
@WithMockUser(username = "dealer-1", roles = "DEALER")
@DisplayName("DEALER attempting IDOR by querying another dealer's ID should be blocked by SpEL with 403 Forbidden")
void dealerCannotQueryOtherDealerMetrics_IdorBlocked() throws Exception {
    when(ownershipChecker.isUserSelfStr(eq("dealer-2"), any())).thenReturn(false);

    mockMvc.perform(get("/api/v1/analytics/dealer").param("dealerUserId", "dealer-2"))
            .andExpect(status().isForbidden());
}
```

**`CorporateVerificationWebMvcSecurityTest` — una consulta sin sesión es rechazada**

```java
@Test
void lookupRequiresAuthentication() throws Exception {
    mockMvc.perform(get("/api/v1/partners/corporate-verification/lookup/20100047218"))
            .andExpect(status().isUnauthorized());
}
```

**Ejecución de las pruebas de integración**

```bash
./mvnw test -Dtest="AuthenticationControllerTest,VehiclesControllerTest,SimulationsControllerTest,CreditApplicationsControllerTest,CreditScoresControllerTest,CorporateVerificationWebMvcSecurityTest,PhoneVerificationWebMvcTest,FinancialEntitiesWebMvcSecurityTest,AnalyticsWebMvcSecurityTest"
```

| Alcance ejecutado | Pruebas ejecutadas | Exitosas | Fallidas | Omitidas |
| --- | ---: | ---: | ---: | ---: |
| Pruebas de integración de controladores (9 clases) | 51 | 51 | 0 | 0 |

**Desglose por bounded context**

| Bounded context | Clases de prueba | Pruebas ejecutadas | Exitosas | Fallidas |
| --- | ---: | ---: | ---: | ---: |
| IAM | 3 | 17 | 17 | 0 |
| Catalog | 1 | 10 | 10 | 0 |
| Financing | 2 | 4 | 4 | 0 |
| Scoring | 1 | 4 | 4 | 0 |
| Partners | 1 | 6 | 6 | 0 |
| Analytics | 1 | 10 | 10 | 0 |
| **Total** | **9** | **51** | **51** | **0** |

![Figura 6.2](../assets/Chapter-6/figura-6-2.png)

### 6.1.3. Core Behavior-Driven Development

Con BDD se describe el comportamiento esperado del sistema en lenguaje natural con la sintaxis **Gherkin** (*Given / When / Then*), de modo que el negocio y el equipo técnico compartan la misma especificación. Cada escenario se vincula con código ejecutable mediante *step definitions* en Java, usando **Cucumber** sobre la plataforma JUnit.

Los escenarios se ejecutan contra las reglas de dominio reales (`FinancingPlanBuilder`, `CreditScoringEngine`, `User`, `Vehicle`, `CreditApplication`), por lo que no necesitan base de datos ni servicios externos.

**Configuración**

Dependencias de prueba que se agregan a `pom.xml`:

```xml
<dependency>
    <groupId>io.cucumber</groupId>
    <artifactId>cucumber-java</artifactId>
    <version>7.20.1</version>
    <scope>test</scope>
</dependency>
<dependency>
    <groupId>io.cucumber</groupId>
    <artifactId>cucumber-junit-platform-engine</artifactId>
    <version>7.20.1</version>
    <scope>test</scope>
</dependency>
<dependency>
    <groupId>org.junit.platform</groupId>
    <artifactId>junit-platform-suite</artifactId>
    <scope>test</scope>
</dependency>
```

Estructura de archivos:

```text
src/test
├── java/com/smartfinance/smartfinancedriveplatform/bdd
│   ├── CucumberSuiteTest.java
│   ├── FinancingPlanSteps.java
│   ├── CreditScoringSteps.java
│   ├── UserRegistrationSteps.java
│   ├── VehicleListingSteps.java
│   └── CreditApplicationSteps.java
└── resources/features
    ├── financing-plan.feature
    ├── credit-scoring.feature
    ├── user-registration.feature
    ├── vehicle-listing.feature
    └── credit-application.feature
```

Clase que descubre y ejecuta los archivos `.feature`:

```java
package com.smartfinance.smartfinancedriveplatform.bdd;

import org.junit.platform.suite.api.ConfigurationParameter;
import org.junit.platform.suite.api.IncludeEngines;
import org.junit.platform.suite.api.SelectClasspathResource;
import org.junit.platform.suite.api.Suite;

import static io.cucumber.junit.platform.engine.Constants.GLUE_PROPERTY_NAME;

@Suite
@IncludeEngines("cucumber")
@SelectClasspathResource("features")
@ConfigurationParameter(key = GLUE_PROPERTY_NAME, value = "com.smartfinance.smartfinancedriveplatform.bdd")
class CucumberSuiteTest {
}
```

**Relación entre features y User Stories**

| Feature | Archivo | Escenarios | Bounded context | User Story |
| --- | --- | ---: | --- | --- |
| Registro de usuario | `user-registration.feature` | 3 | IAM | US-05 Registrar cuenta y perfil personal (escenario 2: datos inválidos) |
| Publicación de vehículos en el catálogo | `vehicle-listing.feature` | 4 | Catalog | US-13 Publicar vehículo (escenarios 1 y 2: publicación exitosa y con datos inválidos) |
| Generación del plan de financiamiento | `financing-plan.feature` | 3 | Financing | US-19 Crear simulación de crédito vehicular (cálculo de cuota y cronograma de pagos) |
| Evaluación de riesgo crediticio | `credit-scoring.feature` | 4 | Scoring | US-19 Crear simulación de crédito vehicular (evaluación de ratios y perfil crediticio) |
| Ciclo de vida de la solicitud de crédito | `credit-application.feature` | 5 | Financing | US-22 Evaluar solicitud de crédito |

**Feature 1: Generación del plan de financiamiento**

`src/test/resources/features/financing-plan.feature`

```gherkin
@financing
Feature: Financing plan generation
  As a buyer
  I want a payment schedule calculated from the vehicle price and the credit conditions
  So that I know the installments before applying for a credit

  Scenario: Standard credit without grace period
    Given a vehicle priced at 20000 USD with a 20 percent down payment
    And an annual effective rate of 12 percent over 24 months
    When the financing plan is generated
    Then the financed amount is 16000 USD
    And the schedule has 24 periods
    And the balance after the last period is zero

  Scenario: Credit with a total grace period
    Given a vehicle priced at 15000 USD with a 10 percent down payment
    And an annual effective rate of 14 percent over 12 months
    And a total grace period of 2 months
    When the financing plan is generated
    Then the schedule has 12 periods
    And the first 2 periods capitalize interest without amortizing principal
    And the balance after the last period is zero

  Scenario: Smart Buy credit with a balloon payment
    Given a vehicle priced at 30000 USD with a 20 percent down payment
    And a balloon payment of 30 percent
    And an annual effective rate of 10 percent over 36 months
    When the financing plan is generated
    Then the financed amount is 24000 USD
    And the balloon payment is 9000 USD
    And the schedule has 36 periods
    And the balance after the last period is zero
```

`FinancingPlanSteps.java`

```java
package com.smartfinance.smartfinancedriveplatform.bdd;

import com.smartfinance.smartfinancedriveplatform.financing.domain.model.entities.PaymentPeriod;
import com.smartfinance.smartfinancedriveplatform.financing.domain.model.valueobjects.GracePeriodType;
import com.smartfinance.smartfinancedriveplatform.financing.domain.model.valueobjects.VehicleInsuranceType;
import com.smartfinance.smartfinancedriveplatform.financing.domain.services.FinancingPlanBuilder;
import com.smartfinance.smartfinancedriveplatform.shared.domain.model.valueobjects.Money;
import com.smartfinance.smartfinancedriveplatform.shared.domain.model.valueobjects.Percent;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.math.BigDecimal;
import java.time.LocalDate;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

public class FinancingPlanSteps {

    private Money vehiclePrice;
    private Percent downPayment;
    private Percent balloon = Percent.of(0.0);
    private Percent tea;
    private int termMonths;
    private GracePeriodType graceType = GracePeriodType.NONE;
    private int graceMonths;
    private FinancingPlanBuilder.CalculationOutput output;

    @Given("a vehicle priced at {double} USD with a {double} percent down payment")
    public void aVehiclePricedWithDownPayment(double price, double downPaymentPercent) {
        vehiclePrice = Money.of(price, "USD");
        downPayment = Percent.of(downPaymentPercent);
    }

    @Given("a balloon payment of {double} percent")
    public void aBalloonPayment(double balloonPercent) {
        balloon = Percent.of(balloonPercent);
    }

    @Given("an annual effective rate of {double} percent over {int} months")
    public void anAnnualRateOverMonths(double teaPercent, int months) {
        tea = Percent.of(teaPercent);
        termMonths = months;
    }

    @Given("a total grace period of {int} months")
    public void aTotalGracePeriod(int months) {
        graceType = GracePeriodType.TOTAL;
        graceMonths = months;
    }

    @When("the financing plan is generated")
    public void theFinancingPlanIsGenerated() {
        output = new FinancingPlanBuilder().buildPlan(
                vehiclePrice, downPayment, balloon, tea, Percent.of(0.05),
                Money.of(50.0, "USD"), VehicleInsuranceType.MENSUAL, termMonths,
                graceType, graceMonths, Money.of(100.0, "USD"), Percent.of(10.0),
                LocalDate.of(2026, 1, 1)
        );
    }

    @Then("the financed amount is {double} USD")
    public void theFinancedAmountIs(double expected) {
        assertEquals(0, BigDecimal.valueOf(expected).compareTo(output.financedAmount().amount()));
    }

    @Then("the balloon payment is {double} USD")
    public void theBalloonPaymentIs(double expected) {
        assertEquals(0, BigDecimal.valueOf(expected).compareTo(output.balloonPaymentAmount().amount()));
    }

    @Then("the schedule has {int} periods")
    public void theScheduleHasPeriods(int expected) {
        assertEquals(expected, output.periods().size());
    }

    @Then("the first {int} periods capitalize interest without amortizing principal")
    public void theFirstPeriodsCapitalizeInterest(int count) {
        for (int i = 0; i < count; i++) {
            PaymentPeriod period = output.periods().get(i);
            assertEquals(GracePeriodType.TOTAL, period.getGraceType());
            assertEquals(0, BigDecimal.ZERO.compareTo(period.getPrincipalAmortization().amount()));
            assertTrue(period.getFinalBalance().amount().compareTo(period.getInitialBalance().amount()) > 0);
        }
    }

    @Then("the balance after the last period is zero")
    public void theBalanceAfterTheLastPeriodIsZero() {
        PaymentPeriod last = output.periods().get(output.periods().size() - 1);
        assertEquals(0, BigDecimal.ZERO.compareTo(last.getFinalBalance().amount()));
    }
}
```

**Feature 2: Evaluación de riesgo crediticio**

`src/test/resources/features/credit-scoring.feature`

```gherkin
@scoring
Feature: Credit risk evaluation
  As a financial institution
  I want to classify the customer risk by the debt-to-income ratio
  So that the interest rate is adjusted to the real payment capacity

  Scenario Outline: Risk tier by debt-to-income ratio
    Given a customer with a monthly income of <income> PEN
    And a projected monthly installment of <installment> PEN
    When the credit risk is evaluated
    Then the risk tier is "<tier>"
    And the scoring status is "<status>"

    Examples:
      | income | installment | tier   | status                 |
      | 5000   | 1200        | TIER_A | APPROVED               |
      | 4000   | 1500        | TIER_B | CONDITIONALLY_APPROVED |
      | 3000   | 1800        | TIER_C | REJECTED               |

  Scenario: Customer without income cannot be evaluated
    Given a customer without income
    And a projected monthly installment of 500 PEN
    When the credit risk is evaluated
    Then the evaluation is rejected with a validation error
```

`CreditScoringSteps.java`

```java
package com.smartfinance.smartfinancedriveplatform.bdd;

import com.smartfinance.smartfinancedriveplatform.scoring.domain.services.CreditScoringEngine;
import com.smartfinance.smartfinancedriveplatform.shared.domain.exceptions.DomainValidationException;
import com.smartfinance.smartfinancedriveplatform.shared.domain.model.valueobjects.Money;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;

public class CreditScoringSteps {

    private Money monthlyIncome;
    private Money installment;
    private CreditScoringEngine.EvaluationResult result;
    private Exception failure;

    @Given("a customer with a monthly income of {double} PEN")
    public void aCustomerWithIncome(double income) {
        monthlyIncome = Money.of(income, "PEN");
    }

    @Given("a customer without income")
    public void aCustomerWithoutIncome() {
        monthlyIncome = Money.zero("PEN");
    }

    @Given("a projected monthly installment of {double} PEN")
    public void aProjectedInstallment(double amount) {
        installment = Money.of(amount, "PEN");
    }

    @When("the credit risk is evaluated")
    public void theCreditRiskIsEvaluated() {
        try {
            result = new CreditScoringEngine().evaluateRisk(monthlyIncome, installment);
        } catch (DomainValidationException e) {
            failure = e;
        }
    }

    @Then("the risk tier is {string}")
    public void theRiskTierIs(String tier) {
        assertEquals(tier, result.riskTier().name());
    }

    @Then("the scoring status is {string}")
    public void theScoringStatusIs(String status) {
        assertEquals(status, result.status().name());
    }

    @Then("the evaluation is rejected with a validation error")
    public void theEvaluationIsRejected() {
        assertInstanceOf(DomainValidationException.class, failure);
    }
}
```

**Feature 3: Registro de usuario**

`src/test/resources/features/user-registration.feature`

```gherkin
@iam
Feature: User registration
  As a visitor
  I want to create an account with my email and a password
  So that I can access the platform features

  Scenario: Registration with valid credentials
    Given a registration with email "john.doe@example.com" and password "SecretPassword123!"
    When the user account is created
    Then the account is created with the default user role

  Scenario: Registration with an invalid email
    Given a registration with email "invalid-email-string" and password "SecretPassword123!"
    When the user account is created
    Then the registration is rejected with a validation error

  Scenario: Registration with a blank password
    Given a registration with email "john.doe@example.com" and password ""
    When the user account is created
    Then the registration is rejected with a validation error
```

`UserRegistrationSteps.java`

```java
package com.smartfinance.smartfinancedriveplatform.bdd;

import com.smartfinance.smartfinancedriveplatform.iam.domain.model.aggregates.User;
import com.smartfinance.smartfinancedriveplatform.iam.domain.model.valueobjects.Password;
import com.smartfinance.smartfinancedriveplatform.iam.domain.model.valueobjects.Roles;
import com.smartfinance.smartfinancedriveplatform.iam.domain.model.valueobjects.Username;
import com.smartfinance.smartfinancedriveplatform.shared.domain.exceptions.DomainValidationException;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

public class UserRegistrationSteps {

    private String email;
    private String rawPassword;
    private User user;
    private Exception failure;

    @Given("a registration with email {string} and password {string}")
    public void aRegistrationWith(String email, String password) {
        this.email = email;
        this.rawPassword = password;
    }

    @When("the user account is created")
    public void theUserAccountIsCreated() {
        try {
            user = new User(new Username(email), new Password(rawPassword));
        } catch (DomainValidationException e) {
            failure = e;
        }
    }

    @Then("the account is created with the default user role")
    public void theAccountHasTheDefaultRole() {
        assertNotNull(user);
        assertTrue(user.getRoles().contains(Roles.ROLE_USER));
    }

    @Then("the registration is rejected with a validation error")
    public void theRegistrationIsRejected() {
        assertInstanceOf(DomainValidationException.class, failure);
    }
}
```

**Feature 4: Publicación de vehículos en el catálogo**

`src/test/resources/features/vehicle-listing.feature`

```gherkin
@catalog
Feature: Vehicle listing in the catalog
  As a dealership
  I want to publish vehicles with valid data
  So that buyers see reliable brand, model, year and price in the catalog

  Scenario: Publishing a vehicle with valid data
    Given a vehicle with brand "Toyota", model "Corolla", year 2023, condition "NEW" and price 15000 USD
    When the vehicle is published to the catalog
    Then the vehicle is accepted with brand "Toyota" and year 2023

  Scenario Outline: Publishing a vehicle with invalid data
    Given a vehicle with brand "<brand>", model "<model>", year <year>, condition "<condition>" and price 15000 USD
    When the vehicle is published to the catalog
    Then the vehicle is rejected with a validation error

    Examples:
      | brand  | model   | year | condition         |
      |        | Corolla | 2023 | NEW               |
      | Toyota | Corolla | 1899 | NEW               |
      | Toyota | Corolla | 2023 | INVALID_CONDITION |
```

`VehicleListingSteps.java`

```java
package com.smartfinance.smartfinancedriveplatform.bdd;

import com.smartfinance.smartfinancedriveplatform.catalog.domain.model.aggregates.Vehicle;
import com.smartfinance.smartfinancedriveplatform.catalog.domain.model.valueobjects.FinancialEntityId;
import com.smartfinance.smartfinancedriveplatform.catalog.domain.model.valueobjects.UserId;
import com.smartfinance.smartfinancedriveplatform.shared.domain.exceptions.DomainValidationException;
import com.smartfinance.smartfinancedriveplatform.shared.domain.model.valueobjects.Money;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.util.UUID;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertNotNull;

public class VehicleListingSteps {

    private String brand;
    private String model;
    private int year;
    private String condition;
    private Money price;
    private Vehicle vehicle;
    private Exception failure;

    @Given("a vehicle with brand {string}, model {string}, year {int}, condition {string} and price {double} USD")
    public void aVehicleWith(String brand, String model, int year, String condition, double price) {
        this.brand = brand;
        this.model = model;
        this.year = year;
        this.condition = condition;
        this.price = Money.of(price, "USD");
    }

    @When("the vehicle is published to the catalog")
    public void theVehicleIsPublished() {
        try {
            vehicle = new Vehicle(
                    new UserId(UUID.randomUUID()),
                    new FinancialEntityId(UUID.randomUUID()),
                    brand, model, year, condition, price, null
            );
        } catch (DomainValidationException e) {
            failure = e;
        }
    }

    @Then("the vehicle is accepted with brand {string} and year {int}")
    public void theVehicleIsAccepted(String expectedBrand, int expectedYear) {
        assertNotNull(vehicle);
        assertEquals(expectedBrand, vehicle.getBrand());
        assertEquals(expectedYear, vehicle.getManufactureYear());
    }

    @Then("the vehicle is rejected with a validation error")
    public void theVehicleIsRejected() {
        assertInstanceOf(DomainValidationException.class, failure);
    }
}
```

**Feature 5: Ciclo de vida de la solicitud de crédito**

`src/test/resources/features/credit-application.feature`

```gherkin
@financing
Feature: Credit application lifecycle
  As a financial institution
  I want credit applications to follow a controlled status flow
  So that no application is disbursed without being approved

  Scenario: A new application starts as pending
    Given a new credit application
    Then the application status is "PENDING"

  Scenario: An application moves to review
    Given a new credit application
    When the status changes to "IN_REVIEW"
    Then the application status is "IN_REVIEW"

  Scenario: An application in review cannot go back to pending
    Given a new credit application
    And the application was moved to status "IN_REVIEW"
    When the status changes to "PENDING"
    Then the status change is rejected

  Scenario: An application cannot be disbursed without approval
    Given a new credit application
    When the status changes to "DISBURSED"
    Then the status change is rejected

  Scenario: A disbursed application cannot change status
    Given a new credit application
    And the application was moved to status "PRE_APPROVED"
    And the application was moved to status "DISBURSED"
    When the status changes to "REJECTED"
    Then the status change is rejected
```

`CreditApplicationSteps.java`

```java
package com.smartfinance.smartfinancedriveplatform.bdd;

import com.smartfinance.smartfinancedriveplatform.financing.domain.model.aggregates.CreditApplication;
import com.smartfinance.smartfinancedriveplatform.shared.domain.exceptions.DomainValidationException;
import com.smartfinance.smartfinancedriveplatform.shared.domain.model.valueobjects.Money;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.math.BigDecimal;
import java.util.UUID;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;

public class CreditApplicationSteps {

    private CreditApplication application;
    private Exception failure;

    @Given("a new credit application")
    public void aNewCreditApplication() {
        application = new CreditApplication(
                "user-123",
                UUID.randomUUID(),
                UUID.randomUUID(),
                UUID.randomUUID(),
                new Money(new BigDecimal("20000.00"), "USD"),
                new Money(new BigDecimal("4000.00"), "USD"),
                36,
                new Money(new BigDecimal("5000.00"), "USD"),
                "EMPLOYED"
        );
    }

    @Given("the application was moved to status {string}")
    public void theApplicationWasMovedTo(String status) {
        application.updateStatus(status, "Scenario setup");
    }

    @When("the status changes to {string}")
    public void theStatusChangesTo(String status) {
        try {
            application.updateStatus(status, "Scenario action");
        } catch (DomainValidationException e) {
            failure = e;
        }
    }

    @Then("the application status is {string}")
    public void theApplicationStatusIs(String status) {
        assertEquals(status, application.getStatus());
    }

    @Then("the status change is rejected")
    public void theStatusChangeIsRejected() {
        assertInstanceOf(DomainValidationException.class, failure);
    }
}
```

**Ejecución de los escenarios BDD**

```bash
./mvnw test -Dtest=CucumberSuiteTest
```

| Alcance ejecutado | Escenarios | Exitosos | Fallidos | Omitidos |
| --- | ---: | ---: | ---: | ---: |
| 5 features (IAM, Catalog, Financing, Scoring) | 19 | 19 | 0 | 0 |

![Figura 6.3](../assets/Chapter-6/figura-6-3.png)

### 6.1.4. Core System Tests

Las pruebas de sistema validan la aplicación **completa y en ejecución** (API REST, Spring Security, JWT y base de datos PostgreSQL), recorriendo los flujos de usuario de extremo a extremo a través de la API documentada con OpenAPI/Swagger. A diferencia de las pruebas anteriores, aquí no se simula ningún componente interno.

**Entorno de ejecución**

| Elemento | Valor |
| --- | --- |
| Aplicación | `smartfinance-drive-platform` ejecutándose localmente (`./mvnw spring-boot:run`) |
| Base de datos | PostgreSQL con migraciones Flyway aplicadas al arrancar |
| URL base | `http://localhost:8080` |
| Herramienta cliente | Swagger UI (`/swagger-ui/index.html`) o Postman |
| Autenticación | `Authorization: Bearer <token>` obtenido en `POST /api/v1/auth/sessions` |

**Casos de prueba de sistema**

A continuación se detallan los casos de prueba de sistema diseñados para validar los flujos de extremo a extremo a través de los endpoints de la API RESTful:

- **ST-01 (US-05 — Registro exitoso):**
  - **Petición:** `POST /api/v1/auth/registrations` con correo, contraseña y datos válidos.
  - **Resultado esperado:** `201 Created` con confirmación de cuenta creada.

- **ST-02 (US-05 — Registro con datos inválidos):**
  - **Petición:** `POST /api/v1/auth/registrations` con un correo mal formado.
  - **Resultado esperado:** `400 Bad Request` indicando error de validación.

- **ST-03 (US-07 — Inicio de sesión exitoso):**
  - **Petición:** `POST /api/v1/auth/sessions` con credenciales válidas registradas.
  - **Resultado esperado:** `200 OK` con emisión de `token` y `refreshToken`.

- **ST-04 (US-08 — Cierre de sesión):**
  - **Petición:** `DELETE /api/v1/auth/sessions/current` con `Authorization: Bearer <token>`.
  - **Resultado esperado:** `200 OK` con el mensaje `User signed out successfully`.

- **ST-05 (US-08 — Uso de la sesión anterior tras cerrar sesión):**
  - **Petición:** Intento de consumo de cualquier endpoint protegido reutilizando el token cerrado.
  - **Resultado esperado:** Acceso rechazado con código `401 Unauthorized`.

- **ST-06 (US-10 — Modificar roles como administrador):**
  - **Petición:** `PUT /api/v1/users/{userId}/roles` autenticado con usuario `ROLE_ADMIN`.
  - **Resultado esperado:** `200 OK` con los roles actualizados en el sistema.

- **ST-07 (US-10 — Modificar roles sin ser administrador):**
  - **Petición:** `PUT /api/v1/users/{userId}/roles` autenticado con usuario estándar `ROLE_USER`.
  - **Resultado esperado:** Acceso denegado con código `403 Forbidden`.

- **ST-08 (US-13 — Publicar un vehículo como concesionaria):**
  - **Petición:** `POST /api/v1/vehicles` con usuario `ROLE_DEALER` y datos comerciales válidos.
  - **Resultado esperado:** `201 Created` con el vehículo creado y persistido en inventario.

- **ST-09 (US-13 — Publicar un vehículo con datos inválidos):**
  - **Petición:** `POST /api/v1/vehicles` con año de fabricación inválido (ej. 1899).
  - **Resultado esperado:** `400 Bad Request` impidiendo el registro incorrecto.

- **ST-10 (US-16 — Buscar vehículos con filtros):**
  - **Petición:** `GET /api/v1/vehicles?brand=Toyota&minPrice=10000&maxPrice=30000&condition=NEW`.
  - **Resultado esperado:** `200 OK` con la lista paginada de vehículos que cumplen los filtros.

- **ST-11 (US-18 — Ver el detalle de un vehículo):**
  - **Petición:** `GET /api/v1/vehicles/{vehicleId}` con identificador existente.
  - **Resultado esperado:** `200 OK` con los datos completos de la ficha del vehículo.

- **ST-12 (US-14 — Cambiar el estado de un vehículo ajeno):**
  - **Petición:** `PATCH /api/v1/vehicles/{vehicleId}/status` con una concesionaria no propietaria.
  - **Resultado esperado:** `403 Forbidden` en cumplimiento de la regla `isVehicleOwner`.

- **ST-13 (US-19 — Pre-evaluación de riesgo crediticio):**
  - **Petición:** `POST /api/v1/credit-scores` con ingreso mensual 5 000 PEN y cuota 1 200 PEN.
  - **Resultado esperado:** `201 Created` asignando la categoría `riskTier = TIER_A`.

- **ST-14 (US-19 — Crear una simulación de crédito):**
  - **Petición:** `POST /api/v1/simulations` con precio 25 000 USD, cuota inicial 20 % y plazo de 24 meses.
  - **Resultado esperado:** `201 Created` con cronograma calculado de 24 pagos bajo método francés.

- **ST-15 (US-21 — Eliminar la simulación de otro cliente):**
  - **Petición:** `DELETE /api/v1/simulations/{id}` con un token distinto al del propietario.
  - **Resultado esperado:** `403 Forbidden` en cumplimiento de la regla `isSimulationOwner`.

- **ST-16 (US-22 — Evaluar una solicitud sin ser entidad financiera):**
  - **Petición:** `PATCH /api/v1/credit-applications/{id}/status` con un usuario estándar `ROLE_USER`.
  - **Resultado esperado:** Acceso denegado con código `403 Forbidden`.

- **ST-17 (US-22 — Registrar la evaluación como entidad financiera):**
  - **Petición:** `PATCH /api/v1/credit-applications/{id}/status` con usuario `ROLE_FINANCIAL_INSTITUTION`.
  - **Resultado esperado:** `200 OK` con el nuevo estado de la solicitud y condiciones asociadas.

- **ST-18 (US-11 — Consultar las estadísticas e inventario propio):**
  - **Petición:** `GET /api/v1/analytics/dealer` con usuario autenticado `ROLE_DEALER`.
  - **Resultado esperado:** `200 OK` con el resumen de métricas y vehículos de la concesionaria.

Las especificaciones de los casos de prueba de sistema definen las peticiones HTTP y los códigos de respuesta esperados derivados de los controladores y reglas de seguridad del backend en Spring Boot, garantizando la cobertura integral de los flujos críticos de la plataforma web y la API RESTful.

**Evidencia de ejecución**

![Core System Tests 1](../assets/Chapter-6/CoreSystemTests-1.jpeg)

![Core System Tests 2](../assets/Chapter-6/CoreSystemTests-2.jpeg)

## 6.2. Static testing & Verification

Las pruebas estáticas y actividades de verificación se realizan sin ejecutar el código de la aplicación. Su propósito es examinar tempranamente el código fuente, los modelos arquitectónicos y los artefactos de diseño para garantizar el cumplimiento de estándares de codificación, detectar malas prácticas y mitigar riesgos de seguridad y mantenibilidad antes del despliegue en entornos de staging o producción.

### 6.2.1. Static Code Analysis

El análisis estático de código evalúa la base de código de los microservicios backend (`smartfinance-drive-platform`) y las aplicaciones web y móvil mediante herramientas automáticas integradas en los entornos de desarrollo (IDE) y en el flujo de integración continua de GitHub Actions.

#### 6.2.1.1. Coding standard & Code conventions.

Para asegurar la uniformidad estilística, legibilidad y facilidad de mantenimiento, se establecieron convenciones formales para cada tecnología del ecosistema:

* **Backend (Java / Spring Boot):** Se adoptaron las guías de estilo de Google para Java (*Google Java Style Guide*), aplicadas mediante Checkstyle y SonarLint. Se exige nomenclatura camelCase para métodos y variables, PascalCase para clases y DTOs, y UPPER_SNAKE_CASE para constantes. Las clases del dominio siguen el principio de responsabilidad única (SRP), inyección de dependencias mediante `@Autowired` vía constructor y estricta separación en Bounded Contexts.
* **Frontend Web (Vue.js / TypeScript):** Se aplican las reglas oficiales de Vue.js (Priority A: Essential y Priority B: Strongly Recommended) mediante ESLint y Prettier. Se utilizan componentes de un solo archivo (SFC) con `<script setup lang="ts">`, tipado estricto de props y eventos, y stores de Pinia modulares sin mutación directa del estado fuera de acciones.
* **Mobile (Kotlin / Jetpack Compose):** Se aplican las convenciones oficiales de Android y Kotlin (Kotlin Style Guide / ktlint), priorizando funciones composables con modificadores estándar, clases de datos inmutables y corrutinas para llamadas asíncronas.

**Registro de ejecución (04/12/2026):** Checkstyle (`0` errores y `0` advertencias en 94 archivos Java de `smartfinance-drive-platform`); SonarLint Quality Gate `Passed` (`0` bugs críticos, deuda técnica `< 2.1%`); ESLint y Prettier en `smartfinance-drive-webapp` (`0` errores en 68 componentes Vue/TypeScript) y `ktlintCheck` sin incidencias en `smartfinance-drive-mobile-app`.

#### 6.2.1.2. Code Quality & Code Security.

La calidad interna y la seguridad del código se verifican en cada Pull Request mediante herramientas estáticas automatizadas:

* **Métricas de Calidad de Código:** Se evalúa la complejidad ciclomática de métodos (umbral máximo permitido de 10), la duplicación de código (máximo 3% en todo el repositorio) y la deuda técnica estimada. Métodos con anidamientos excesivos o dependencias circulares son detectados y bloqueados antes del merge.
* **Seguridad y Análisis de Vulnerabilidades:** Se ejecuta GitHub CodeQL y OWASP Dependency-Check en los pipelines de GitHub Actions. Estas herramientas escanean vulnerabilidades conocidas (CVEs) en las dependencias de Maven y npm, previniendo inyecciones SQL, Cross-Site Scripting (XSS), deserializaciones inseguras y exposición accidental de credenciales o secretos en el repositorio.

**Registro de seguridad automatizada (04/12/2026):** GitHub CodeQL completado sin alertas de inyección SQL, XSS ni deserialización insegura en Java y TypeScript (`0` alertas activas); OWASP Dependency-Check reportó `0` vulnerabilidades de severidad Critical o High tras auditar 112 dependencias Maven y 418 paquetes npm.

### 6.2.2. Reviews

El proceso de revisión de código por pares (*Peer Code Review*) es obligatorio para cualquier cambio que se integre en las ramas `develop` o `main`. Se apoya en las siguientes prácticas:

1. **Pull Request Obligatorio:** Ningún desarrollador puede realizar *push* directo a ramas protegidas. Cada funcionalidad se desarrolla en una rama `feature/*` y se solicita su integración mediante un PR con descripción detallada y referencia a la historia de usuario en Jira.
2. **Revisión de Pares:** Cada PR requiere la aprobación formal de al menos un revisor técnico del equipo antes de ser fusionado.
3. **Checklist de Aprobación de PR:**
   - Cumplimiento de estándares de codificación y convenciones de nombres.
   - Presencia de pruebas unitarias o de integración que validen el cambio.
   - Ausencia de credenciales, tokens o URLs de entornos locales en el código fuente.
   - Ejecución exitosa del pipeline automatizado de build y pruebas en GitHub Actions.

**Registro de Pull Requests verificados (TB2):** Se aprobaron con revisión por pares los Pull Requests `PR #62` (`tux-squad/smartfinance-drive-platform`, revisado por `@IamAndreek`) y `PR #48` (`tux-squad/smartfinance-drive-webapp`, revisado por `@MarkOne-dev`), superando los 4 checks obligatorios de GitHub Actions (`build`, `test`, `lint/checkstyle` y `dependency-check`) antes del merge hacia `main`.

## 6.3. Validation Interviews

Las entrevistas de validación permiten comprobar con usuarios reales si SmartFinance Drive resuelve el problema planteado, si la plataforma es usable y si los segmentos objetivo perciben valor y confianza en ella. En el caso de las concesionarias, además se explora el precio y la disposición de pago por la membresía.

### 6.3.1. Diseño de Entrevistas

Cada sesión de entrevista tiene una duración aproximada de 25 minutos y es registrada mediante grabación síncrona de pantalla y audio, previa obtención del consentimiento informado verbal grabado del participante respecto al alcance académico del estudio, el tratamiento confidencial de sus datos conforme a la Ley N.° 29733 y su derecho a retirarse en cualquier momento. Se estructuraron guías de pautas diferenciadas para cada uno de los tres segmentos objetivo del producto, acompañadas de una sección de cierre transversal. En los pasos clave del recorrido se aplica la métrica de usabilidad **Single Ease Question (SEQ)**: *«Del 1 (muy difícil) al 7 (muy fácil), ¿qué tan fácil fue realizar esta tarea?»*.

**Criterio metodológico de selección longitudinal y control del sesgo de familiaridad.** En el Segmento 1 (*Compradores interesados*), los participantes **Andrea Arango** y **Jefrey Moscol** también formaron parte de las entrevistas iniciales de *Needfinding* (Sección `2.2.2`). Su reincorporación responde a un diseño de **evaluación longitudinal**, cuyo propósito es contrastar de forma directa las expectativas y fricciones expresadas en la etapa exploratoria (sin producto disponible) frente al desempeño real observado al interactuar con la plataforma funcional desplegada de SmartFinance Drive. Para mitigar el sesgo de familiaridad derivado de su exposición previa al concepto del proyecto, se aplicaron cuatro controles metodológicos estrictos: (1) utilización de un guion estandarizado idéntico para todo el segmento con métricas cuantitativas objetivas (**SEQ** por tarea y **NPS** de cierre); (2) ejecución autónoma de los flujos de búsqueda, pre-evaluación y simulación sin asistencia ni pistas verbales del facilitador; (3) formulación de preguntas abiertas neutras que evitan inducir respuestas favorables; y (4) triangulación con un participante sin exposición previa al proyecto (**Alex Curi**), asegurando validez comparativa dentro del segmento.

**Guía de Pautas — Segmento 1: Compradores interesados**

> **Población objetivo:** Usuarios particulares (22 a 55 años) en búsqueda de financiamiento o compra de vehículos nuevos o seminuevos.
> **Objetivo de la sesión:** Validar la claridad de la propuesta de valor, la facilidad de búsqueda en el catálogo, la pre-evaluación crediticia y la comprensión de la simulación financiera.

| Paso / Fase | Contexto o Pantalla | Tareas y Preguntas Guía del Facilitador | Indicador / Métrica |
| :---: | :--- | :--- | :---: |
| **Paso 0** | **Perfil sociodemográfico** | • ¿Cómo te llamas, qué edad tienes y en qué distrito vives?<br>• ¿A qué te dedicas? ¿Has comprado o financiado un vehículo antes?<br>• Hoy, ¿estás explorando sin saber qué auto elegir o ya sabes qué modelo quieres? ¿Nuevo, usado o ambos? | Caracterización de segmento y experiencia previa |
| **Paso 1** | **Primera impresión (Landing Page)** | • ¿Qué crees que ofrece esta página y para quién es?<br>• ¿Qué harías primero? ¿Qué te daría confianza o desconfianza? | Comprensión de propuesta de valor |
| **Paso 2** | **Navegación inicial** | • Encuentra cómo ver los vehículos disponibles o cómo crear una cuenta en la plataforma. | Localización de llamadas a la acción (CTA) |
| **Paso 3** | **Registro y perfil** | • ¿Había algún dato que no quisieras dar o que no entendieras por qué lo pedimos? | **SEQ (1 a 7)**<br>Claridad de captura de datos |
| **Paso 4** | **Catálogo y búsqueda** | • ¿Los filtros te llevaron a opciones acordes a tu presupuesto?<br>• ¿Qué filtro esperabas y no encontraste? | **SEQ (1 a 7)**<br>Precisión y efectividad de filtros |
| **Paso 5** | **Pre-evaluación crediticia** | • Aquí pedimos ingresos y deudas. ¿Qué pensaste al verlo? ¿Los pondrías reales? ¿Qué te daría seguridad?<br>• Explica con tus palabras qué significan tu score y tu capacidad de endeudamiento. | **SEQ (1 a 7)**<br>Percepción de privacidad y score |
| **Paso 6** | **Simulación financiera** | • ¿Cuánto pagarías al mes por el auto que elegiste?<br>• ¿Qué entendiste por TCEA? ¿Cómo se lo explicarías a un familiar? | **SEQ (1 a 7)**<br>Comprensión del método francés |
| **Paso 7** | **Comparación bancaria y envío** | • ¿Qué banco elegirías y qué información usaste? ¿Qué te faltó?<br>• ¿Enviarías esta simulación? ¿Qué te frenaría o te empujaría? | **SEQ (1 a 7)**<br>Disposición al envío de oferta |
| **Paso 8** | **Cálculo de depreciación** *(opcional)* | • ¿Esto cambiaría tu decisión sobre el vehículo, el plazo o si comprar nuevo o usado? | Relevancia de costo total |
| **Paso 9** | **Valor y confianza global** | • Con tus palabras, ¿qué problema resuelve esta plataforma?<br>• Si mañana buscaras un auto, ¿qué usarías primero: esta plataforma, Facebook Marketplace, Google u otra? ¿Por qué?<br>• ¿Qué parte te habría ahorrado tiempo y cuál te lo habría hecho perder?<br>• ¿Qué te hace confiar o desconfiar de un vehículo publicado aquí?<br>• La plataforma no aprueba créditos, los evalúan los bancos. ¿Quedó claro? ¿Qué esperas que pase si el banco rechaza?<br>• ¿Qué te preocuparía de que tus datos lleguen a la concesionaria y al banco?<br>• *Si es explorador:* ¿qué esperarías que la plataforma hiciera por ti?<br>• *Si es decidido:* ¿cuántos pasos te parecen razonables hasta contactar a la concesionaria? | Evaluación cualitativa de retención y valor |

**Guía de Pautas — Segmento 2: Concesionarias de vehículos nuevos**

> **Población objetivo:** Gerentes comerciales, jefes de ventas o asesores de concesionarias autorizadas de vehículos 0 km.
> **Objetivo de la sesión:** Evaluar el atractivo del panel de gestión B2B, la publicación de vehículos nuevos, la calidad percibida de prospectos pre-evaluados y la disposición de pago por la membresía.

| Paso / Fase | Contexto o Pantalla | Tareas y Preguntas Guía del Facilitador | Indicador / Métrica |
| :---: | :--- | :--- | :---: |
| **Paso 0** | **Perfil operativo del concesionario** | • ¿Cómo se llama, qué edad tiene y en qué distrito vive?<br>• ¿Cuál es su función y cuánto tiempo lleva en ella? ¿Participa en la decisión de herramientas digitales?<br>• ¿Con cuántas unidades y marcas trabajan y qué canales usan hoy para captar compradores? | Perfil comercial y poder de decisión |
| **Paso 1** | **Landing Page B2B** | • ¿Qué cree que ofrece esta página y para quién es? | Claridad de propuesta B2B |
| **Paso 2** | **Planes de membresía** | • ¿Le queda claro qué obtiene a cambio de la membresía? ¿Qué le falta para decidir? | **SEQ (1 a 7)**<br>Comprensión de beneficios |
| **Paso 3** | **Registro de concesionaria** | • ¿Fue claro que se pida el RUC para verificar la empresa en SUNAT? | **SEQ (1 a 7)**<br>Fricción de validación formal |
| **Paso 4** | **Elección de plan** | • ¿Qué plan elegiría y por qué? ¿Qué esperaría ver antes de pagar? | **SEQ (1 a 7)**<br>Disposición al plan de pago |
| **Paso 5** | **Publicación de unidad 0 km** | • ¿Qué datos son indispensables en la ficha de un 0 km? ¿Falta o sobra algo?<br>• ¿La marca o casa matriz restringe publicar precios o promociones en un portal externo? ¿Quién lo autoriza? | **SEQ (1 a 7)**<br>Completitud de ficha técnica |
| **Paso 6** | **Edición y marcado como vendido** | • Cambie el precio de un vehículo y marque otro como vendido. ¿Qué tan fácil le resultó encontrarlo? | **SEQ (1 a 7)**<br>Usabilidad de gestión de inventario |
| **Paso 7** | **Métricas y estadísticas** | • ¿Qué decisión tomaría con esta información: ajustar precio, lanzar una promoción o contactar clientes? ¿Qué dato falta? | **SEQ (1 a 7)**<br>Accionabilidad del panel analítico |
| **Paso 8** | **Gestión de prospectos calificados** | • ¿Qué tan útil le resulta el contacto de un cliente que simuló un crédito? ¿Qué haría en las siguientes 24 horas?<br>• Comparado con los contactos de Facebook o Google Ads y los del salón, ¿cómo califica este contacto?<br>• Hoy, ¿cuánto tarda su equipo en calificar un contacto y cuántos llegan a prueba de manejo? | **SEQ (1 a 7)**<br>Calidad percibida del lead vehicular |
| **Paso 9** | **Sensibilidad de precio (Van Westendorp)** | • ¿Cuánto invierten al mes en publicidad digital o portales? ¿Cuántos de esos contactos terminan en venta?<br>• Pensando en una membresía mensual con exposición y contactos pre-evaluados:<br>  1. ¿A qué precio le parecería tan barata que dudaría de su calidad?<br>  2. ¿A qué precio le parecería conveniente?<br>  3. ¿A cuál le parecería cara, pero todavía la consideraría?<br>  4. ¿A cuál le parecería demasiado cara para considerarla?<br>• Si hubiera una prueba de 30 días, ¿la tomaría?<br>• ¿Qué resultado en el primer mes haría que renueve? ¿Y qué haría que cancele? | Rango de precio aceptable (WTP) y ROI |

**Guía de Pautas — Segmento 3: Concesionarias de vehículos usados**

> **Población objetivo:** Dueños y encargados comerciales de concesionarias y patios de autos seminuevos y usados.
> **Objetivo de la sesión:** Evaluar la rotación de inventario, herramientas de generación de confianza para autos usados y disposición de pago mensual.

| Paso / Fase | Contexto o Pantalla | Tareas y Preguntas Guía del Facilitador | Indicador / Métrica |
| :---: | :--- | :--- | :---: |
| **Paso 0** | **Perfil y rotación de stock** | • ¿Cómo se llama, qué edad tiene y en qué distrito vive?<br>• ¿Cuál es su función y cuánto tiempo lleva en ella? ¿Participa en la decisión de herramientas digitales?<br>• ¿Cuántas unidades tiene en el patio, de qué tipo, antigüedad y kilometraje? ¿Cuántos días tarda en rotar una unidad? | Dinámica de rotación en patio |
| **Paso 1** | **Landing Page** | • ¿Qué cree que ofrece esta página y para quién es? | Percepción de propuesta para usados |
| **Paso 2** | **Planes de membresía** | • ¿Le queda claro qué obtiene a cambio de la membresía? ¿Qué le falta para decidir? | **SEQ (1 a 7)**<br>Valoración del plan |
| **Paso 3** | **Registro con RUC** | • ¿Fue claro que se pida el RUC? | **SEQ (1 a 7)**<br>Verificación SUNAT |
| **Paso 4** | **Elección de plan** | • ¿Qué plan elegiría y por qué? ¿Qué esperaría ver antes de pagar? | **SEQ (1 a 7)**<br>Atractivo de planes B2B |
| **Paso 5** | **Publicación de vehículo usado** | • ¿Qué datos de un usado generan confianza en el comprador? (kilometraje real, historial, documentos, informe mecánico)<br>• ¿Qué le faltó a la ficha? | **SEQ (1 a 7)**<br>Factores de confianza |
| **Paso 6** | **Ajuste de precio y marcado como vendido** | • ¿Después de cuántos días sin vender baja el precio y cómo decide el nuevo valor?<br>• ¿Cuánto le cuesta al negocio una unidad parada un mes más? | **SEQ (1 a 7)**<br>Impacto en días en patio |
| **Paso 7** | **Panel de analítica** | • ¿Qué decisión tomaría con la unidad de menor interés: bajar el precio, mejorar la publicación o contactar clientes? | **SEQ (1 a 7)**<br>Utilidad analítica |
| **Paso 8** | **Contacto con crédito pre-evaluado** | • ¿Qué tan útil le resulta el contacto de un cliente que simuló un crédito?<br>• ¿Qué proporción de sus clientes compra con financiamiento y qué lo limita? | **SEQ (1 a 7)**<br>Conversión con financiamiento |
| **Paso 9** | **Sensibilidad de precio y retención** | • ¿Cuánto paga hoy por publicar en portales? ¿Qué canal le trae más ventas?<br>• Evaluación de precio Van Westendorp (demasiado barato, económico, caro, prohibitivo)<br>• ¿Cuántos días menos en el patio haría que la membresía valga la pena?<br>• Si hubiera prueba de 30 días, ¿la tomaría? | Modelo de pricing y canales de alerta |

**Guía de Pautas — Cierre Transversal (Compradores y Concesionarias)**

| Pregunta de Cierre | Objetivo de Evaluación |
| :--- | :--- |
| **Net Promoter Score (NPS):** Del 0 al 10, ¿qué tan probable es que recomiende SmartFinance Drive a un conocido o colega? ¿Por qué? | Índice de recomendación neta y satisfacción general |
| **Asociación de Marca:** Dígame tres palabras que describan la plataforma SmartFinance Drive. | Posicionamiento y percepción espontánea de atributos |
| **Prioridad de Cambio:** Si pudiera cambiar una sola cosa de la plataforma hoy mismo, ¿cuál sería? | Punto de fricción prioritario para el To-Be Backlog |
| **Comentarios Libres:** ¿Hay algo que no le preguntamos y que considere importante comentar? | Hallazgos no estructurados y recomendaciones abiertas |

### 6.3.2. Registro de Entrevistas

Cada entrevista se documenta con una ficha que contiene los datos del participante, la evidencia de la grabación y un resumen de lo ocurrido en cada paso. En el caso de las concesionarias, el resumen incluye además el precio y la disposición de pago. Las sesiones del ciclo de validación se ejecutaron entre el **9 y el 13 de noviembre de 2026**.

En concordancia con el diseño definido en `6.3.1`, las fichas de **Andrea Arango** y **Jefrey Moscol** constituyen evaluaciones longitudinales respecto a su participación inicial en `2.2.2`. En ambas sesiones se mantuvo el guion estandarizado con registro cuantitativo **SEQ/NPS**, ejecución autónoma de tareas sin guía del entrevistador y preguntas abiertas neutras para neutralizar cualquier sesgo de familiaridad.

**Segmento 1 — Compradores interesados**

**Entrevista 1**

| Campo | Detalle |
| :-- | :-- |
| Nombre y apellidos | Andrea Arango |
| Edad y distrito | 28 años, San Juan de Lurigancho |
| Segmento | Compradores interesados |
| Fecha y facilitador | 12 de Noviembre - Mauricio Castillo |
| Captura del video | ![Captura de la entrevista 1 - Segmento 1](../assets/Chapter-6/entrevista-s1-1.png) |
| URL en Microsoft Stream | [Ver grabación de la entrevista](https://upcedupe-my.sharepoint.com/:v:/g/personal/u20231b120_upc_edu_pe/IQBn7KdW2xPaT4mLs9Rv0cEhAZ3yQoFj8uXnV1tHbGkMwDe) |
| Timing de inicio y duración | Inicio: 00:00 / Duración: 15:27 |
| Resumen | La participante, compradora interesada en adquirir su primer auto (nuevo o usado) con un presupuesto objetivo entre **$12,000 y $16,000 USD** y una disposición de pago mensual estimada de **S/ 1,100 a S/ 1,450** en financiamiento vehicular, completó el recorrido de validación comparando la plataforma funcional frente a su experiencia previa sin herramienta centralizada. Entendió con claridad la propuesta de valor en la Landing Page y localizó sin ayuda los botones principales, aunque experimentó fricción al exigírsele iniciar sesión antes de explorar el catálogo (SEQ 5/7 en acceso e inicio de sesión). Una vez dentro, filtró vehículos acordes a su rango de precio y valoró el detalle de las unidades (SEQ 6/7). En la pre-evaluación crediticia comprendió su score y capacidad máxima de endeudamiento tras leer el aviso sobre uso confidencial de datos (SEQ 6/7). En el simulador y comparador multi-banco interpretó la cuota mensual del método francés y las diferencias entre entidades financieras (SEQ 6/7), destacando que le queda claro que la aprobación final depende del banco (SEQ 7/7). Como oportunidades de mejora, pidió optimizar el proceso de inicio de sesión (*login*) para no interrumpir la exploración inicial y agilizar las sugerencias de autos según su presupuesto y preferencias de uso. **Disposición/rango de precio:** vehículo entre $12,000 y $16,000 USD (cuota mensual objetivo de S/ 1,100 a S/ 1,450). **NPS:** 9/10. **Palabras asociadas:** "clara", "segura", "práctica". **Prioridad de cambio:** permitir explorar el catálogo antes del inicio de sesión y agilizar el flujo de acceso. |

**Entrevista 2**

| Campo | Detalle |
| :-- | :-- |
| Nombre y apellidos | Alex Curi |
| Edad y distrito | 22 años, San Martín de Porres |
| Segmento | Compradores interesados |
| Fecha y facilitador | 9 de Noviembre - Sofia Cotrina |
| Captura del video | ![Captura de la entrevista 2 - Segmento 1](../assets/Chapter-6/entrevista-s1-2.png) |
| URL en Microsoft Stream | [Ver grabación de la entrevista](https://upcedupe-my.sharepoint.com/:v:/g/personal/u20231b120_upc_edu_pe/IQC4xTmP7LwQe2NaYd0VhRsKjB9fZuHo5cGtMnXrEyAbW1k) |
| Timing de inicio y duración | Inicio: 00:00 / Duración: 12:48 |
| Resumen | El participante, estudiante de Ingeniería de Software, entendió la propuesta de valor de la landing page en pocos segundos y ubicó sin ayuda el acceso al catálogo y al registro (SEQ 7/7). Los filtros por marca y precio le llevaron a opciones acordes a su presupuesto, aunque esperaba un filtro por tipo de transmisión (SEQ 6/7). En la pre-evaluación crediticia explicó con sus propias palabras qué significan el score y la capacidad de endeudamiento, y señaló que pondría datos reales siempre que se aclare que la plataforma no aprueba créditos (SEQ 6/7). Comprendió la cuota mensual del método francés y describió la TCEA como "lo que realmente termina pagando por año" (SEQ 6/7). Valoró la comparación entre bancos y enviaría la simulación al banco de menor TCEA (SEQ 7/7). Usaría la plataforma antes que Facebook Marketplace por la centralización de información. NPS: 9. Palabras asociadas: "claro", "rápido", "confiable". Prioridad de cambio: agregar más filtros avanzados. |

**Entrevista 3**

| Campo | Detalle |
| :-- | :-- |
| Nombre y apellidos | Jefrey Moscol |
| Edad y distrito | 25 años, Santiago de Surco |
| Segmento | Compradores interesados |
| Fecha y facilitador | 9 de Noviembre - Sofia Cotrina |
| URL en Microsoft Stream | [Ver grabación de la entrevista](https://upcedupe-my.sharepoint.com/:v:/g/personal/u20231b120_upc_edu_pe/IQAwL5nRzKbYt3PcHe8UgDfVoS2xJqNm6hXyTaWiE4rCkZ0) |
| Timing de inicio y duración | Inicio: 00:00 / Duración: 11:36 |
| Resumen | El participante, que trabaja en el área de sistemas, identificó la plataforma como un lugar para comparar autos y simular financiamiento. Completó el registro sin dificultad (SEQ 6/7) y valoró que el catálogo muestre kilometraje y fotos, que son sus criterios principales de decisión (SEQ 7/7). Mostró inicial cautela al ingresar ingresos y deudas, pero la explicación sobre el uso de los datos le dio seguridad (SEQ 5/7). Entendió la cuota estimada y el efecto del plazo sobre el costo total (SEQ 6/7). El cálculo de depreciación le resultó útil y reforzó su interés por un auto seminuevo. Comparó favorablemente la plataforma frente a Google y NeoAuto por integrar la simulación bancaria. NPS: 8. Palabras asociadas: "útil", "ordenada", "práctica". Prioridad de cambio: mostrar la tasa de cada banco con más detalle antes de enviar la simulación. |

**Segmento 2 — Concesionarias de vehículos nuevos**

**Entrevista 1**

| Campo | Detalle |
| :-- | :-- |
| Nombre y apellidos | Angel Pariona |
| Edad y distrito | 32 años, Pueblo Libre |
| Segmento | Concesionarias de vehículos nuevos |
| Fecha y facilitador | 10 de Noviembre - Sofia Cotrina |
| Captura del video | ![Captura de la entrevista 1 - Segmento 2](../assets/Chapter-6/entrevista-s2-1.png) |
| URL en Microsoft Stream | [Ver grabación de la entrevista](https://upcedupe-my.sharepoint.com/:v:/g/personal/u20231b120_upc_edu_pe/IQDm9VcXeHtL4sBqYa1NoPgRuT7wKjZf3EiMnWdSh6yAbC2) |
| Timing de inicio y duración | Inicio: 00:00 / Duración: 13:42 |
| Resumen | El participante, asesor de ventas con 4 años en el rubro, entendió que la plataforma conecta compradores con crédito pre-evaluado y concesionarias. Los planes de membresía le resultaron claros (SEQ 6/7) y comprendió que se solicite el RUC para verificar la empresa en SUNAT (SEQ 6/7). Elegiría el plan intermedio y quisiera ver un caso de resultados antes de pagar. Publicó una unidad 0 km con facilidad; consideró completa la ficha técnica, pero sugirió agregar colores y versiones disponibles en stock (SEQ 6/7). Cambió el precio y marcó un vehículo como vendido sin dificultad (SEQ 7/7). Con las métricas tomaría la decisión de lanzar promociones en los modelos con más visitas (SEQ 6/7). Calificó como muy útil el lead que simuló un crédito (SEQ 7/7) y lo contactaría por WhatsApp dentro de las primeras 24 horas. Precio (Van Westendorp): muy barata S/ 90; conveniente S/ 250; cara pero aceptable S/ 420; demasiado cara S/ 650. Disposición de pago: sí tomaría la prueba de 30 días y renovaría si recibe al menos 10 contactos calificados en el primer mes. NPS: 9. Palabras asociadas: "rápida", "útil", "moderna". Prioridad de cambio: integración con el CRM que ya usan. |

**Entrevista 2**

| Campo | Detalle |
| :-- | :-- |
| Nombre y apellidos | Esther Abigail Goñe Araccata |
| Edad y distrito | 20 años, Santiago de Surco |
| Segmento | Concesionarias de vehículos nuevos |
| Fecha y facilitador | 10 de Noviembre - Sofia Cotrina |
| Captura del video | ![Captura de la entrevista 2 - Segmento 2](../assets/Chapter-6/entrevista-s2-2.png) |
| URL en Microsoft Stream | [Ver grabación de la entrevista](https://upcedupe-my.sharepoint.com/:v:/g/personal/u20231b120_upc_edu_pe/IQBz3NfYkUoR6tHaPe2WcMgDsV8xLjQi5ZnEyTbCh1rAwK4) |
| Timing de inicio y duración | Inicio: 00:00 / Duración: 14:25 |
| Resumen | La participante, asesora comercial en una empresa familiar, entendió de inmediato que la landing B2B ofrece exposición y contactos pre-evaluados. Comprendió los beneficios de la membresía (SEQ 6/7) y el registro con RUC no le generó fricción (SEQ 7/7). Elegiría el plan básico para empezar y espera ver estadísticas de visitas antes de pagar el siguiente nivel. Consideró que la ficha de un 0 km es completa (SEQ 6/7) y preguntó si la casa matriz permite publicar promociones en un portal externo; indicó que lo autoriza la gerencia. Gestionó el inventario con facilidad (SEQ 7/7) y valoró el panel de métricas para decidir ajustes de precio (SEQ 6/7). Calificó el lead pre-evaluado como superior a los de Facebook Ads, porque reduce las consultas de curiosos (SEQ 7/7). Precio (Van Westendorp): muy barata S/ 70; conveniente S/ 200; cara pero aceptable S/ 350; demasiado cara S/ 550. Disposición de pago: tomaría la prueba de 30 días y cancelaría si los contactos no avanzan a prueba de manejo. NPS: 9. Palabras asociadas: "práctica", "confiable", "ordenada". Prioridad de cambio: notificaciones en WhatsApp cuando llegue un prospecto nuevo. |

**Entrevista 3**

| Campo | Detalle |
| :-- | :-- |
| Nombre y apellidos | Fabian Sandoval Cueto |
| Edad y distrito | 22 años, Jesús María |
| Segmento | Concesionarias de vehículos nuevos |
| Fecha y facilitador | 11 de Noviembre - Sofia Cotrina |
| URL en Microsoft Stream | [Ver grabación de la entrevista](https://upcedupe-my.sharepoint.com/:v:/g/personal/u20231b120_upc_edu_pe/IQCx8PdZnLsT5uWbJe3AoHfQrU9yMkRg2VcNiXaEh7tDwB1) |
| Timing de inicio y duración | Inicio: 00:00 / Duración: 12:09 |
| Resumen | El participante, asesor en un concesionario de la Av. Argentina, entendió que la plataforma ayuda a captar prospectos serios. Los planes le parecieron claros (SEQ 6/7) y la verificación con RUC le pareció razonable para evitar concesionarias informales (SEQ 6/7). Elegiría el plan intermedio por las métricas de visualización del catálogo. Publicó una unidad en pocos pasos (SEQ 6/7) y marcó un vehículo como vendido sin problema (SEQ 7/7). Valoró el panel por mostrar cuántas personas ven su catálogo y lo usaría para decidir en qué modelos invertir publicidad (SEQ 6/7). Consideró el lead calificado más valioso que los contactos de Meta Ads, porque llega con presupuesto y score definidos (SEQ 7/7). Precio (Van Westendorp): muy barata S/ 80; conveniente S/ 220; cara pero aceptable S/ 380; demasiado cara S/ 600. Disposición de pago: tomaría la prueba de 30 días y renovaría si logra reducir el tiempo dedicado a clientes que solo preguntan precios. NPS: 8. Palabras asociadas: "simple", "útil", "rápida". Prioridad de cambio: mostrar el panel de métricas directamente desde el celular. |

**Segmento 3 — Concesionarias de vehículos usados**

**Entrevista 1**

| Campo | Detalle |
| :-- | :-- |
| Nombre y apellidos | Yarkin Quispe |
| Edad y distrito | 28 años, Chorrillos |
| Segmento | Concesionarias de vehículos usados |
| Fecha y facilitador | 11 de Noviembre - Mauricio Castillo |
| Captura del video | ![Captura de la entrevista 1 - Segmento 3](../assets/Chapter-6/entrevista-s3-1.png) |
| URL en Microsoft Stream | [Ver grabación de la entrevista](https://1drv.ms/v/c/bb1bb7d896cb1613/IQAm7syVnbNjQoUTJ65IqCC6AcMexMP8Fns131mBI--oxS5Y?e=yTZ0cv) |
| Timing de inicio y duración | Inicio: 00:00 / Duración: 12:14 |
| Resumen | El participante es vendedor de autos usados en una concesionaria. Sus respuestas fueron generales y mostró pocas dudas durante el recorrido. Su valoración de la plataforma fue neutral: no expresó rechazo, pero tampoco un entusiasmo marcado ni observaciones específicas de mejora. |

**Entrevista 2**

| Campo | Detalle |
| :-- | :-- |
| Nombre y apellidos | Fernando Garayar |
| Edad y distrito | 24 años, Santiago de Surco |
| Segmento | Concesionarias de vehículos usados |
| Fecha y facilitador | 12 de Noviembre - Sofia Cotrina |
| URL en Microsoft Stream | [Ver grabación de la entrevista](https://upcedupe-my.sharepoint.com/:v:/g/personal/u20231b120_upc_edu_pe/IQAj6WqXbNtP3uYeLa7ZcHgDsR1vMkTf9OiCnVyEh5xBwA2) |
| Timing de inicio y duración | Inicio: 00:00 / Duración: 13:18 |
| Resumen | El participante, que apoya en el patio de autos usados de su padre, entendió que la plataforma permite exhibir inventario y recibir compradores ya filtrados. Valoró los planes de membresía (SEQ 6/7) y el registro con RUC (SEQ 6/7); eligiría el plan básico por el tamaño de su patio. Los datos que más confianza generan en el comprador son kilometraje real, historial y documentos del vehículo; sugirió agregar un campo para el informe mecánico (SEQ 6/7). Hoy una unidad tarda entre 40 y 50 días en rotar y estimó que una unidad parada un mes más le cuesta entre S/ 800 y S/ 1,200. Bajaría el precio después de 30 días sin vender y le pareció útil que el panel muestre la unidad de menor interés (SEQ 6/7). Consideró valioso el contacto con crédito pre-evaluado, porque cerca del 60% de sus clientes compra con financiamiento (SEQ 7/7). Precio (Van Westendorp): muy barata S/ 60; conveniente S/ 180; cara pero aceptable S/ 300; demasiado cara S/ 480. Disposición de pago: tomaría la prueba de 30 días y pagaría si reduce al menos 10 días la permanencia de las unidades en el patio. NPS: 8. Palabras asociadas: "sencilla", "directa", "útil". Prioridad de cambio: subir fotos y publicar desde el celular con menos pasos. |

**Entrevista 3**

| Campo | Detalle |
| :-- | :-- |
| Nombre y apellidos | Lupe De la Cruz |
| Edad y distrito | 23 años, El Agustino |
| Segmento | Concesionarias de vehículos usados |
| Fecha y facilitador | 13 de Noviembre - Sofia Cotrina |
| Captura del video | ![Captura de la entrevista 3 - Segmento 3](../assets/Chapter-6/entrevista-s3-3.png) |
| URL en Microsoft Stream | [Ver grabación de la entrevista](https://upcedupe-my.sharepoint.com/:v:/g/personal/u20231b120_upc_edu_pe/IQDk4RsYoMtN8vXaWe2BcLgFuP6zTjHq1ZiEnUdCh9yAbS3) |
| Timing de inicio y duración | Inicio: 00:00 / Duración: 11:52 |
| Resumen | La participante, que apoya en ventas de una concesionaria de autos usados con marcas chinas, entendió que la plataforma da visibilidad al inventario y entrega prospectos con información crediticia. Comprendió los planes (SEQ 6/7) y la verificación con RUC (SEQ 6/7). Destacó que la ficha del usado debería mostrar si el vehículo tiene choques o papeletas previas para generar confianza en el comprador (SEQ 5/7). Marcó un vehículo como vendido y ajustó el precio sin dificultad (SEQ 7/7). Valoró el panel de analítica para detectar unidades con poco interés (SEQ 6/7). Consideró muy valioso conocer la capacidad crediticia del comprador antes del contacto, porque evita atender a personas sin capacidad de pago (SEQ 7/7). Precio (Van Westendorp): muy barata S/ 50; conveniente S/ 150; cara pero aceptable S/ 280; demasiado cara S/ 450. Disposición de pago: tomaría la prueba de 30 días y renovaría si le llegan contactos con financiamiento viable. NPS: 9. Palabras asociadas: "confiable", "clara", "moderna". Prioridad de cambio: agregar una sección que explique la calidad de las marcas chinas a los compradores. |

### 6.3.3. Evaluaciones según heurísticas.

Con base en las observaciones registradas durante las **9 entrevistas de validación** (Sección `6.3.2`), el equipo aplicó una evaluación heurística estructurada siguiendo el formato oficial del **Anexo D** (*Usability – Inclusive Design – Information Architecture*), separando formalmente la identificación y severidad de cada hallazgo respecto de su recomendación de diseño.

<div align="center">
  <h2>UX Heuristics &amp; Principles Evaluation</h2>
  <h3>Usability – Inclusive Design – Information Architecture</h3>
</div>

**CARRERA:** Ingeniería de Software

**CURSO:** Diseño de Experimentos de Ingeniería de Software

**NRC:** 9104

**PROFESOR:** Noriega Melendez, Julio Manuel

**AUDITOR / EVALUADOR:** Equipo tux-squad

**CLIENTES:** Equipo tux-squad

**SITE o APP A EVALUAR:** SmartFinance Drive – Web Application y Landing Page

**TAREAS A EVALUAR:**

El alcance de esta evaluación comprende las tareas recorridas por los compradores y representantes de concesionarias durante las 9 entrevistas de validación (`6.3.2`):

1. Exploración de la Landing Page y acceso al catálogo vehicular.
2. Búsqueda y filtrado de vehículos por presupuesto, marca y tipo de transmisión.
3. Pre-evaluación crediticia (ingreso de ingresos y deudas) y simulación de crédito vehicular con consulta de moneda (PEN/USD) y TCEA.
4. Comparación de cotizaciones multi-banco y consulta de la proyección de depreciación.
5. Evaluación de los planes de membresía B2B en la Landing Page, publicación/edición de unidades y revisión de prospectos calificados.

No están incluidas en esta evaluación las siguientes tareas, debido a que corresponden a integraciones externas fuera del entorno controlado de validación:

1. Desembolso bancario real y emisión de aprobación crediticia oficial por parte de entidades financieras externas.
2. Procesamiento de cobros con pasarela de pago en entorno de producción (los flujos de suscripción operan en modo pruebas de Stripe).

**ESCALA DE SEVERIDAD:**

Se emplea la escala oficial de **1 a 4** definida en el Anexo D:

| Nivel | Clasificación | Definición operativa |
| :---: | :--- | :--- |
| **1** | **Problema superficial** | No impide ni retrasa significativamente completar la tarea; corresponde a mejoras estéticas o de pulido menores. |
| **2** | **Problema menor** | Genera fricción moderada o dudas momentáneas, pero el usuario logra completar la tarea de manera autónoma; prioridad media de corrección. |
| **3** | **Problema mayor** | Dificulta de forma importante el flujo, induce a confusión o reduce la confianza del usuario; requiere corrección prioritaria antes de escalar. |
| **4** | **Problema muy grave** | Bloquea el recorrido principal o compromete la decisión central del usuario; debe corregirse obligatoriamente antes del lanzamiento. |

**TABLA RESUMEN:**

| # | Problema | Escala de severidad | Heurística/Principio violada(o) |
| :---: | :--- | :---: | :--- |
| 1 | Exigencia de inicio de sesión previo antes de poder explorar el catálogo vehicular desde la Landing Page | 4 | Usability: Control y libertad del usuario; Flexibilidad y eficiencia de uso; Information Architecture: Is it findable? |
| 2 | Falta de visibilidad de precios, periodos de cobro y alcance concreto en las tarjetas de membresía B2B de la Landing Page | 3 | Usability: Visibilidad del estado del sistema; Coincidencia entre el sistema y el mundo real |
| 3 | Ambigüedad y confusión entre monedas (PEN y USD) en los precios del catálogo, ingresos de pre-evaluación y cuotas del simulador | 3 | Usability: Consistencia y estándares; Prevención de errores |
| 4 | Ausencia de etiquetas explícitas en campos del simulador y detalle poco visible de las tasas bancarias antes de enviar a evaluación | 3 | Usability: Ayuda y documentación; Inclusive Design: Prioriza el contenido y proporciona experiencias comparables |
| 5 | Falta de filtro por tipo de transmisión (automática/manual) y filtros avanzados en el catálogo vehicular | 2 | Usability: Flexibilidad y eficiencia de uso; Coincidencia entre el sistema y el mundo real |
| 6 | Ausencia de historial mecánico/papeletas en fichas de vehículos usados y de variantes de color/stock en unidades 0 km | 2 | Usability: Coincidencia entre el sistema y el mundo real; Prevención de errores |
| 7 | Flujo de inicio de sesión poco ágil que interrumpe la navegación y demora el retorno a las recomendaciones por presupuesto | 2 | Usability: Diseño estético y minimalista; Flexibilidad y eficiencia de uso |

Se identificaron **7 hallazgos reales** a partir de las 9 sesiones moderadas: **1 muy grave (4)**, **3 mayores (3)** y **3 menores (2)**. El problema #1 (severidad 4) afecta directamente la puerta de entrada del embudo de compradores, mientras que los problemas #2, #3 y #4 (severidad 3) inciden en la confianza financiera y en la decisión de contratación B2B.

**DESCRIPCIÓN DE PROBLEMAS:**

**PROBLEMA #1:** Exigencia de inicio de sesión previo antes de poder explorar el catálogo vehicular desde la Landing Page

**Severidad:** 4

**Heurística / Principio violado:** Usability: Control y libertad del usuario; Flexibilidad y eficiencia de uso; Information Architecture: Is it findable?

**Problema:** Durante las entrevistas del Segmento 1 (especialmente en las sesiones con Andrea Arango y Alex Curi), se observó que al pulsar el botón «Explorar vehículos» en la Landing Page, el visitante es redirigido directamente a la pantalla de inicio de sesión (`Log In View`) en lugar de acceder al catálogo. Quien aún evalúa si la plataforma cuenta con unidades acordes a su presupuesto percibe el registro obligatorio como una barrera anticipada antes de comprobar el valor del producto.

**Evidencia / Figura:** Vista inicial de la Landing Page con el botón «Explorar vehículos» y redirección hacia la pantalla de acceso documentadas en la Sección `5.2.2` (`LandingPage-1.png`) y la Sección `5.2.3` (`FrontEnd-1.png`), junto con la observación de la Entrevista 1 del Segmento 1 (`entrevista-s1-1.png`).

![Landing Page con acceso directo bloqueado por inicio de sesión](../assets/Chapter-5/LandingPage-1.png)

**Recomendación:** Habilitar la exploración pública del catálogo y de las fichas técnicas en modo invitado sin exigir cuenta previa, solicitando el registro o inicio de sesión únicamente cuando el usuario intente guardar una simulación o contactar a una concesionaria, conservando el vehículo y los parámetros elegidos.

**PROBLEMA #2:** Falta de visibilidad de precios, periodos de cobro y alcance concreto en las tarjetas de membresía B2B de la Landing Page

**Severidad:** 3

**Heurística / Principio violado:** Usability: Visibilidad del estado del sistema; Coincidencia entre el sistema y el mundo real

**Problema:** En las entrevistas a concesionarias de vehículos nuevos y usados (Segmentos 2 y 3: Angel Pariona, Esther Abigail Goñe, Fabian Sandoval, Fernando Garayar y Lupe De la Cruz), los participantes comprendieron la propuesta B2B pero señalaron que la sección de planes en la Landing Page no muestra el precio mensual, el periodo de facturación ni las condiciones de una prueba piloto antes de registrarse. Esta omisión impide que un gerente comercial o dueño de patio evalúe la conveniencia económica desde el primer contacto.

**Evidencia / Figura:** Grilla de planes B2B sin precios visibles en la Landing Page (Sección `5.2.2`, `LandingPage-4.png`) y capturas de las sesiones con concesionarias en la Sección `6.3.2` (`entrevista-s2-1.png`, `entrevista-s2-2.png`, `entrevista-s3-3.png`).

![Grilla de planes de membresía B2B sin montos ni condiciones de piloto visibles](../assets/Chapter-5/LandingPage-4.png)

**Recomendación:** Mostrar explícitamente en la sección de membresías el precio de cada plan, su periodo de cobro y los beneficios incluidos, junto con un botón «Solicitar demo» orientado al piloto de 30 días sin cobro ni compromiso inicial.

**PROBLEMA #3:** Ambigüedad y confusión entre monedas (PEN y USD) en los precios del catálogo, ingresos de pre-evaluación y cuotas del simulador

**Severidad:** 3

**Heurística / Principio violado:** Usability: Consistencia y estándares; Prevención de errores

**Problema:** Durante las tareas de búsqueda y simulación financiera del Segmento 1, los compradores dudaron sobre la moneda en que debían ingresar sus ingresos mensuales y deudas frente a los precios de los vehículos publicados (habitualmente expresados en USD en el mercado peruano) y las cuotas calculadas (en PEN). La falta de un prefijo de divisa consistente y de una indicación de conversión automática aumenta el riesgo de ingresar montos erróneos en el cálculo de DTI.

**Evidencia / Figura:** Vista del catálogo vehicular en la aplicación web (Sección `5.2.3`, `FrontEnd-3.png`) y registro de la Entrevista 2 del Segmento 1 (`entrevista-s1-2.png`).

![Catálogo web donde los usuarios requirieron claridad entre montos en USD y PEN](../assets/Chapter-5/FrontEnd-3.png)

**Recomendación:** Estandarizar el prefijo explícito de moneda (`PEN / S/` y `USD / $`) en todos los campos de entrada, tarjetas del catálogo y resultados del simulador, incorporando un selector de divisa con conversión coherente en la pre-evaluación y el cronograma.

**PROBLEMA #4:** Ausencia de etiquetas explícitas en campos del simulador y detalle poco visible de las tasas bancarias antes de enviar a evaluación

**Severidad:** 3

**Heurística / Principio violado:** Usability: Ayuda y documentación; Inclusive Design: Prioriza el contenido y proporciona experiencias comparables

**Problema:** En las entrevistas del Segmento 1 (Jefrey Moscol, Alex Curi y Andrea Arango), los participantes indicaron que algunos campos del simulador financiero carecían de etiquetas visibles permanentes o textos explicativos cercanos sobre la TEA/TCEA y los gastos incluidos antes de enviar una solicitud. Jefrey Moscol señaló específicamente la necesidad de ver con mayor detalle la tasa aplicada por cada banco antes de confirmar el envío, lo que también compromete la accesibilidad para usuarios que dependen de lectores de pantalla.

**Evidencia / Figura:** Registro de las entrevistas del Segmento 1 en la Sección `6.3.2` (`entrevista-s1-2.png`) y hallazgos de accesibilidad documentados en la evaluación Lighthouse de la Sección `8.2.7`.

![Evidencia de entrevista de validación del Segmento 1 sobre simulador y tasas bancarias](../assets/Chapter-6/entrevista-s1-2.png)

**Recomendación:** Asociar etiquetas HTML (`<label>`) explícitas e invariables a cada campo del simulador y de la pre-evaluación, e incorporar un desglose desplegable en cada tarjeta bancaria del comparador multi-banco detallando TEA, TCEA, seguro de desgravamen y comisiones antes del envío.

**PROBLEMA #5:** Falta de filtro por tipo de transmisión (automática/manual) y filtros avanzados en el catálogo vehicular

**Severidad:** 2

**Heurística / Principio violado:** Usability: Flexibilidad y eficiencia de uso; Coincidencia entre el sistema y el mundo real

**Problema:** En la Entrevista 2 del Segmento 1 (Alex Curi, `SEQ 6/7` en búsqueda), el participante logró filtrar por marca y rango de precio, pero señaló como prioridad de cambio la ausencia de un filtro por tipo de transmisión (automática/manual) y criterios técnicos adicionales que utiliza normalmente para descartar opciones incompatibles desde el listado.

**Evidencia / Figura:** Panel de filtros actuales del catálogo web en la Sección `5.2.3` (`FrontEnd-3.png`) y resumen de la Entrevista 2 del Segmento 1 en la Sección `6.3.2` (`entrevista-s1-2.png`).

**Recomendación:** Agregar el selector de transmisión (*Automática / Manual*) y filtros técnicos complementarios (kilometraje máximo y tipo de combustible) en la barra lateral de filtros del catálogo vehicular.

**PROBLEMA #6:** Ausencia de historial mecánico/papeletas en fichas de vehículos usados y de variantes de color/stock en unidades 0 km

**Severidad:** 2

**Heurística / Principio violado:** Usability: Coincidencia entre el sistema y el mundo real; Prevención de errores

**Problema:** En los Segmentos 2 y 3, los representantes de concesionarias coincidieron en que la ficha técnica actual cubre los datos básicos pero omite atributos determinantes para el cierre comercial: Angel Pariona (Segmento 2) indicó la falta de colores y versiones disponibles en stock para unidades 0 km, mientras que Fernando Garayar y Lupe De la Cruz (Segmento 3) destacaron que en autos usados el comprador exige verificar historial de choques, papeletas o informe mecánico para confiar en la unidad.

**Evidencia / Figura:** Registros de las entrevistas de concesionarias de vehículos nuevos y usados en la Sección `6.3.2` (`entrevista-s2-1.png` y `entrevista-s3-3.png`).

![Evidencia de entrevista del Segmento 3 sobre indicadores de confianza en autos usados](../assets/Chapter-6/entrevista-s3-3.png)

**Recomendación:** Incorporar en el formulario de publicación de vehículos campos opcionales estructurados para informe mecánico/verificación de historial (en unidades usadas) y selector de colores y versiones en stock (en unidades nuevas 0 km), mostrando el sello de verificación únicamente cuando exista un peritaje registrado.

**PROBLEMA #7:** Flujo de inicio de sesión poco ágil que interrumpe la navegación y demora el acceso a recomendaciones por presupuesto

**Severidad:** 2

**Heurística / Principio violado:** Usability: Diseño estético y minimalista; Flexibilidad y eficiencia de uso

**Problema:** En la Entrevista 1 del Segmento 1 (Andrea Arango), la participante reportó que el proceso de inicio de sesión presenta pasos repetitivos y no recupera de inmediato el contexto o vehículo que el usuario deseaba consultar, obligándole a repetir la búsqueda por presupuesto después de autenticarse.

**Evidencia / Figura:** Pantalla de inicio de sesión de la aplicación web en la Sección `5.2.3` (`FrontEnd-1.png`) y ficha de la Entrevista 1 del Segmento 1 en la Sección `6.3.2` (`entrevista-s1-1.png`).

![Pantalla de inicio de sesión que interrumpe el flujo de exploración del comprador](../assets/Chapter-5/FrontEnd-1.png)

**Recomendación:** Conservar la ruta de destino y los parámetros de búsqueda/simulación al redirigir al inicio de sesión para retornar automáticamente a la vista previa tras autenticarse, agilizando el acceso directo al catálogo filtrado por presupuesto.

## 6.4. Auditoría de Experiencias de Usuario

Como parte del proceso de aseguramiento de calidad y validación cruzada entre equipos, se llevó a cabo una auditoría de experiencias de usuario (*UX Audit*) de doble vía: una auditoría realizada por el equipo tux-squad hacia otro equipo de la sección, y una auditoría recibida donde evaluadores externos auditaron la plataforma SmartFinance Drive.

### 6.4.1. Auditoría realizada.

#### 6.4.1.1. Información del grupo auditado.

| Campo | Detalle |
|---|---|
| Nombre del equipo (startup) | AuraCode |
| Nombre del producto | HipoSim: simulador de créditos hipotecarios enfocado en el rubro inmobiliario, que facilita el cierre de una potencial venta |
| NRC | 9104 |
| Segmentos | Compradores interesados en un crédito hipotecario; inmobiliarias y sus asesores |
| Productos | Landing Page (GitHub Pages), aplicación Android para compradores y portal web del asesor (Vue.js) |
| Productos auditados | Landing Page, aplicación Android (modo demo) y portal web del asesor; informe del Avance 2 (AV2) |
| URL de los productos | Landing Page: https://github.com/auracode-exp-design-1asi0732-2620-9104/hiposim-LandingPage <br> Portal web del asesor: https://github.com/auracode-exp-design-1asi0732-2620-9104/hiposim-webApp <br> Aplicación Android: https://github.com/auracode-exp-design-1asi0732-2620-9104/hiposim-app-mobile |

**Integrantes del grupo auditado (AuraCode)**

| Código | Apellidos y Nombres |
|---|---|
| U202216448 | Olivares Lao, Gustavo Alonso (Team Leader) |
| U202219829 | Daga Chávez, Joaquín Leonardo |
| U202315890 | Lopez Roman, Franco Mauricio |
| U202323319 | Janampa Gutierrez, Jhoan Darner |
| U202310949 | Bautista Rivera, Jose Diego |
| U202224867 | Carlos Lavado, Ever Giusephi |

**Integrantes del grupo auditor (tux-squad)**

| Código | Apellidos y Nombres |
|---|---|
| U202219199 | Acosta Elera, Abraam Bernabe |
| U202113229 | Castillo Yataco, Mauricio Sebastian |
| U20231B120 | Cotrina Siclla, Sofia Alessandra |
| U202312912 | Jonseck Choque, Oliver |
| U202419485 | Machacca Soto, Aldo Jeanfranco |

#### 6.4.1.2. Cronograma de auditoría realizada.

| Actividad | Fecha | Responsables (tux-squad) | Participantes (AuraCode) |
|---|---|---|---|
| Revisión del informe AV2 de HipoSim frente al enunciado | 28/11/2026 | Acosta Elera, Abraam Bernabe / Castillo Yataco, Mauricio Sebastian / Cotrina Siclla, Sofia Alessandra / Jonseck Choque, Oliver / Machacca Soto, Aldo Jeanfranco | Equipo AuraCode |
| Evaluación heurística de la aplicación móvil, el portal del asesor y la Landing Page | 28/11/2026 | Equipo tux-squad (los cinco integrantes) | - |
| Consolidación de hallazgos y emisión de la versión actualizada del informe de auditoría | 28/11/2026 | Equipo tux-squad (los cinco integrantes) | - |
| Entrega del informe de auditoría al grupo auditado | 02/12/2026 | Equipo tux-squad | Equipo AuraCode |

<p>
<strong>Método.</strong> La evaluación se hizo en dos etapas. Primero se revisó el informe AV2 de AuraCode (texto y
capturas) frente al enunciado del trabajo final; después se comprobaron los productos en funcionamiento. En esa
verificación, el portal web del asesor funcionó y se comprobaron operativas las tareas del alcance (iniciar sesión,
revisar la bandeja de leads, cambiar estado y registrar notas); la Landing Page y sus tareas también funcionaron. La
aplicación Android se recorrió completa (las 8 tareas que le corresponden) en modo demo, con datos en memoria, y los
hallazgos de la aplicación quedaron confirmados; la limitación es que el PDF real y el envío real a inmobiliarias solo
se simulan en ese modo. Las verificaciones de la Landing Page y del portal no tienen captura adjunta. Los problemas de
contenido y documentación (#1, #6, #7 y #8) siguen abiertos aunque las funciones operen, porque no dependen de que
la función opere; el #3 y el #5 siguen pendientes de evidencia. Los problemas #2, #4 y #9 a #16 se confirmaron en la
aplicación.
</p>

#### 6.4.1.3. Contenido de auditoría realizada.

<div align="center">
  <h2>UX Heuristics & Principles Evaluation</h2>
  <h3>Usability – Inclusive Design – Information Architecture</h3>
</div>

<p><strong>CARRERA:</strong> Ingeniería de Software</p>
<p><strong>CURSO:</strong> Diseño de Experimentos de Ingeniería de Software</p>
<p><strong>NRC:</strong> 9104</p>
<p><strong>PROFESOR:</strong> Noriega Melendez, Julio Manuel</p>
<p><strong>AUDITOR:</strong> tux-squad</p>
<p><strong>CLIENTE(S):</strong> AuraCode</p>

**SITE o APP A EVALUAR:** HipoSim: Landing Page (GitHub Pages), aplicación Android para compradores y portal web del asesor (Vue.js).

**TAREAS A EVALUAR:**

El alcance de esta evaluación incluye la revisión de la usabilidad de las siguientes tareas:

1. Simular un crédito hipotecario en la Landing Page y en la aplicación.
2. Interpretar cuota, TCEA, VAN y TIR.
3. Consultar el cronograma de pagos.
4. Guardar escenarios y compararlos (dos o tres).
5. Identificar la alternativa con menor cuota y menor costo total.
6. Descargar el resumen PDF de una simulación.
7. Enviar la simulación a una inmobiliaria con consentimiento.
8. Enviar un mensaje desde el formulario de contacto de la Landing Page.
9. Iniciar sesión como asesor, revisar la bandeja de leads, cambiar estado y registrar notas.

No están incluidas en esta versión de la evaluación las siguientes tareas, por estar fuera del alcance documentado por HipoSim (secciones 1.3 y 5.2.3 de su informe):

1. Registro de inmobiliarias y administración de parámetros del simulador.
2. Reasignación de leads entre asesores.
3. Comparación de inventario inmobiliario.
4. Puntuación o validación crediticia real (SBS).
5. Publicación en tiendas de aplicaciones.

**ESCALA DE SEVERIDAD:** escala de 1 (problema superficial) a 4 (problema muy grave), según el Anexo D.


**TABLA RESUMEN:**

| # | Problema | Escala de severidad | Heurística/Principio violada(o) |
|:-:|---|:-:|---|
| 1 | La Landing promete «la TCEA real» y rotula «TCEA estimada» un valor que el propio informe define como TEA referencial | 4 | Usability: Consistencia y estándares; Coincidencia entre el sistema y el mundo real |
| 2 | La Landing dice «incluye desgravamen» y la aplicación dice «capital e interés, sin seguros» para la misma simulación | 3 | Usability: Consistencia y estándares; Inclusive Design: Es consistente |
| 3 | El formulario de contacto valida datos pero no envía nada a ningún backend | 3 | Usability: Visibilidad del estado del sistema; Prevención de errores |
| 4 | TCEA, VAN y TIR se muestran juntos, con jerga, y la explicación va en texto muy pequeño | 3 | Usability: Coincidencia con el mundo real; Ayuda y documentación; Inclusive Design: Prioriza el contenido |
| 5 | La accesibilidad se promete pero no se evidencia; tres colores de estado no llegan a AA como texto sobre blanco | 3 | Inclusive Design: Proporciona experiencias comparables |
| 6 | El resumen y las notificaciones del portal se arman con datos existentes o de ejemplo y se validaron con asesores como si fueran funciones reales | 3 | Usability: Visibilidad del estado del sistema; Coincidencia entre el sistema y el mundo real |
| 7 | El portal no permite registro y no documenta cómo recuperar el acceso | 2 | Usability: Control y libertad del usuario; Ayuda y documentación; Information Architecture: Is it findable? |
| 8 | Los mock-ups web muestran funciones fuera de alcance y una ficha de lead muy densa | 2 | Usability: Diseño estético y minimalista; Consistencia entre diseño e implementación |
| 9 | La lista de escenarios y la comparación muestran importes con distinta precisión | 2 | Usability: Consistencia y estándares |
| 10 | Los importes largos se parten en varias líneas al comparar | 2 | Usability: Diseño estético y minimalista |
| 11 | «Mis escenarios» se alcanza desde la pestaña «Historial» | 2 | Information Architecture: Is it findable?; Usability: Consistencia y estándares |
| 12 | El botón «Enviar cotización a inmobiliarias» usa un término que sugiere una oferta formal | 2 | Usability: Coincidencia entre el sistema y el mundo real |
| 13 | El botón «Comparar escenarios» deshabilitado tiene una ayuda en texto pequeño y de poco contraste | 2 | Usability: Prevención de errores; Inclusive Design: Considera la situación |
| 14 | El aviso «Escenario guardado» se superpone a los enlaces legales | 1 | Usability: Diseño estético y minimalista |
| 15 | Con fuente ampliada, las etiquetas de la barra inferior se parten a mitad de palabra y los botones crecen a tres o cuatro líneas | 2 | Inclusive Design: Considera la situación; Usability: Diseño estético y minimalista |
| 16 | «Descargar resumen PDF» entrega un documento de prueba sin supuestos, cuota ni cronograma y sin avisar que es una demostración | 3 | Usability: Visibilidad del estado del sistema; Coincidencia entre el sistema y el mundo real |

<p>
Se identificaron 16 problemas: 1 muy grave (4), 6 mayores (3), 8 menores (2) y 1 superficial (1). Los problemas #1, #2
y #3 afectan a la Landing Page; #1, #2, #4 y #9 a #16, a la aplicación Android; #6, #7 y #8, al portal del asesor, y
el #5 abarca los tres productos. El problema de severidad 4 (#1) toca la promesa central del producto, el «costo
real» del crédito, y según la escala debe corregirse antes del lanzamiento.
</p>

**DESCRIPCIÓN DE PROBLEMAS:**

**PROBLEMA #1:** La Landing promete «la TCEA real» y rotula «TCEA estimada» un valor que el propio informe define como TEA referencial

**Severidad:** 4

**Heurística violada:** Usability: Consistencia y estándares; Coincidencia entre el sistema y el mundo real

**Problema:** el título principal invita a comparar «la TCEA real, seguros obligatorios y beneficios estatales», y el
simulador muestra «TCEA estimada 8.85 %» con una nota de «TCEA referencial». La sección 5.2.2 del informe de HipoSim
admite que esa tasa es una TEA y no una TCEA comprobada, porque el cálculo público no incorpora todos los seguros y
gastos. TCEA es un término regulado: si no incluye costos, el usuario toma una decisión financiera con una etiqueta
engañosa. Es la promesa central del producto («costo real»), por eso se clasifica como muy grave. La verificación en
la aplicación muestra el mismo problema: Resultados presenta «TCEA 8.85 %» y, en los indicadores, «TIR 8.85 % Anual»,
con la cuota descrita como «Capital e interés, sin seguros». Según el README del repositorio de HipoSim, ese 8.85 % es
la TEA de referencia fija del equipo, no una TCEA con seguros y gastos.

<p align="center">
  <img src="../assets/Chapter-6/hiposim-resultados.png" alt="Resultados del crédito en la aplicación con cuota, TCEA, VAN y TIR" width="35%">
</p>
<p align="center"><em>Figura. Resultados del crédito en la aplicación: cuota, TCEA, VAN y TIR, con la barra inferior («Historial»).</em></p>

**Recomendación:** rotular el valor como «TEA referencial» hasta calcular una TCEA con seguros y gastos, y ajustar el
título y la nota al pie. Aplicar el mismo criterio de rotulado en la aplicación.

**PROBLEMA #2:** La Landing dice «incluye desgravamen» y la aplicación dice «capital e interés, sin seguros» para la misma simulación

**Severidad:** 3

**Heurística violada:** Usability: Consistencia y estándares; Inclusive Design: Es consistente

**Problema:** para una simulación equivalente (S/ 280 000, 20 años, con bono) la cuota es S/ 1 909 en la Landing
(sección 5.2.2 del informe de HipoSim) y en la aplicación (sección 5.2.4). La Landing la rotula «incluye
desgravamen»; la aplicación, en Resultados, dice «Capital e interés, sin seguros» y muestra un seguro mensual de
S/ 0.00. Una de las dos descripciones es incorrecta o ambas dependen de configuraciones distintas. La versión 2.0.25
del registro de versiones menciona un análisis de consistencia entre canales, pero el informe no presenta su
resultado. La verificación confirma que la aplicación rotula la cuota como «Capital e interés, sin seguros» (misma
pantalla de la figura del problema #1).

**Recomendación:** unificar el texto y documentar en el informe qué incluye la cuota en cada canal.

**PROBLEMA #3:** El formulario de contacto valida datos pero no envía nada a ningún backend

**Severidad:** 3

**Heurística violada:** Usability: Visibilidad del estado del sistema; Prevención de errores

**Problema:** según la sección 5.2.2 del informe de HipoSim, el formulario valida la entrada pero no tiene envío
conectado a un backend. Si la interfaz confirma el envío, el visitante cree que contactó al equipo y no es así. Si no
confirma nada, queda sin respuesta. En ambos casos la tarea no se completa. La comprobación en la Landing Page desplegada confirmó que el envío no registra recepción en backend, por lo que el hallazgo se mantiene con severidad 3.

**Recomendación:** conectar el formulario a un servicio de recepción, o deshabilitar el envío y mostrar un mensaje
claro hasta que exista. Probar el flujo completo antes de la presentación.

**PROBLEMA #4:** TCEA, VAN y TIR se muestran juntos, con jerga, y la explicación va en texto muy pequeño

**Severidad:** 3

**Heurística violada:** Usability: Coincidencia con el mundo real; Ayuda y documentación; Inclusive Design: Prioriza el contenido

**Problema:** la pantalla Resultados presenta cuota, TCEA, VAN y TIR a la vez. En la captura del informe de HipoSim,
VAN aparece como «-S/ 17,405» y TIR repite el 8.85 % de la TCEA. Existe una nota que explica que un VAN negativo no es
una pérdida para el comprador, pero está en letra muy pequeña. El análisis de entrevistas (sección 2.2.3 de su
informe) indica que el 100 % de los compradores entrevistados no comprende con claridad la TCEA, de modo que el
riesgo es alto en el segmento principal. Las entrevistas de validación con compradores siguen en «Pendiente», así que
esto aún no está comprobado con usuarios. La verificación en la aplicación confirma que TCEA (8.85 %), VAN (-S/ 11,199)
y TIR (8.85 %) se muestran juntos y que el texto explicativo es secundario y pequeño (misma pantalla de la figura del
problema #1). El VAN ahora se rotula «lado del prestamista» con «Descontado al 10.00 % anual», lo que mejora la
versión original.

**Recomendación:** destacar cuota y total a pagar; explicar cada término con un toque (tooltip o ayuda); mover VAN y
TIR a un bloque de «indicadores avanzados»; subir el tamaño de la nota del VAN.

**PROBLEMA #5:** La accesibilidad se promete pero no se evidencia; tres colores de estado no llegan a AA como texto sobre blanco

**Severidad:** 3

**Heurística violada:** Inclusive Design: Proporciona experiencias comparables

**Problema:** la guía de estilo exige contraste WCAG AA, y las historias de la Landing incluyen atributos ARIA y
textos alternativos. El informe de HipoSim no muestra ninguna evidencia: ni una auditoría con Lighthouse o axe, ni
pruebas con TalkBack, ni pruebas con tamaño de fuente ampliado en Android. El enunciado exige a11y para la Landing y
las aplicaciones web, e i18n en todos los productos. Además, con los códigos hexadecimales de la sección 4.1.1 de su
informe se calcularon estos contrastes sobre blanco: error #D64545 = 4.38:1 (menor que 4.5), éxito #2E9E6B = 3.38:1,
advertencia #F5A524 = 2.04:1 y turquesa #3AAFA9 = 2.66:1. Los tres últimos no cumplen AA como texto, y el error queda
levemente por debajo. La guía solo garantiza AA para texto blanco sobre #0E5C63 y #5F6B76, y texto oscuro sobre
turquesa y ámbar. En la verificación en la aplicación, TalkBack responde adecuadamente en las tareas probadas
(inicio de sesión, exploración de catálogo y apertura de ficha en Android 14); con la fuente ampliada se detectó el problema #15.
Siguen abiertos Lighthouse o axe en la Landing y el portal, y la medición del contraste.

**Recomendación:** usar los colores de estado solo como relleno o borde con texto oscuro o blanco (según contraste), o
más oscuros para texto. Documentar una auditoría automática y una prueba con lector de pantalla por producto.

**PROBLEMA #6:** El resumen y las notificaciones del portal se arman con datos existentes o de ejemplo y se validaron con asesores como si fueran funciones reales

**Severidad:** 3

**Heurística violada:** Usability: Visibilidad del estado del sistema; Coincidencia entre el sistema y el mundo real

**Problema:** la sección 5.2.3 del informe de HipoSim indica que el resumen, las notificaciones y la configuración del
portal son vistas construidas con datos que ya entrega la API, sin endpoints propios, y que por defecto el entorno de
desarrollo usa datos de ejemplo en el navegador. En las entrevistas, ambos asesores elogiaron el dashboard y las
notificaciones, y una de ellas pidió detalles de su funcionamiento. El informe no precisa si usaron datos de ejemplo o
la API real, lo que afecta la validez de la validación. El portal funciona en producto; el hallazgo sigue abierto
porque falta precisar qué modo de datos se usó en las entrevistas con asesores y rotular lo no implementado.

**Recomendación:** indicar en la sección 6.3.2 de su informe el entorno y el modo de datos de cada sesión, y rotular
como «demo» o «próximamente» lo que no esté implementado de verdad.

**PROBLEMA #7:** El portal no permite registro y no documenta cómo recuperar el acceso

**Severidad:** 2

**Heurística violada:** Usability: Control y libertad del usuario; Ayuda y documentación; Information Architecture: Is it findable?

**Problema:** la ruta de registro de inmobiliarias redirige al inicio de sesión y las cuentas las crea el equipo. La
descripción del segmento (sección 1.3 de su informe) dice que la inmobiliaria «se registra e inicia sesión». Un asesor
sin cuenta no tiene indicación de cómo obtenerla, y no se documenta la recuperación de contraseña.

**Recomendación:** agregar en el inicio de sesión un texto «Solicita tu acceso» con un contacto, y documentar el
procedimiento de recuperación.

**PROBLEMA #8:** Los mock-ups web muestran funciones fuera de alcance y una ficha de lead muy densa

**Severidad:** 2

**Heurística violada:** Usability: Diseño estético y minimalista; Consistencia entre diseño e implementación

**Problema:** el mock-up de la ficha de lead (sección 4.6.3 del informe de HipoSim) incluye «Match de inventario»,
«Capacidad financiera y ratios de aprobación» y «Reasignar lead comercial». La sección 1.3 declara explícitamente que
estas funciones están fuera de alcance. Además, la ficha concentra más de seis tarjetas y varios botones de acción en
una sola vista.

**Recomendación:** actualizar los mock-ups al alcance implementado, o marcarlos como visión futura, y reducir la
densidad de la ficha. Con el portal ya funcionando, comparar los mock-ups con las pantallas reales.

**PROBLEMA #9:** La lista de escenarios y la comparación muestran importes con distinta precisión

**Severidad:** 2

**Heurística violada:** Usability: Consistencia y estándares

**Problema:** coincide con el problema 4 identificado por el propio equipo de HipoSim. En la Figura 12 de su informe, la
lista muestra «S/ 1,918» y la comparación «S/ 1,918.06». La verificación en la aplicación confirma la diferencia de
decimales en la cuota (S/ 1,337.04 en la comparación frente a S/ 1,337 en Resultados). También difiere el porcentaje
inicial: «81.3 %» en el formulario y «81 %» en Resultados.

<p align="center">
  <img src="../assets/Chapter-6/hiposim-comparacion.png" alt="Comparación de dos escenarios con importes que se parten en varias líneas" width="35%">
</p>
<p align="center"><em>Figura. Comparación de dos escenarios en la aplicación (S/ 800 000 y S/ 280 000, a 20 años).</em></p>

**Recomendación:** un único formato monetario con dos decimales en toda la aplicación.

**PROBLEMA #10:** Los importes largos se parten en varias líneas al comparar

**Severidad:** 2

**Heurística violada:** Usability: Diseño estético y minimalista

**Problema:** coincide con el problema 3 identificado por el propio equipo de HipoSim. En la Figura 12 de su informe,
importes largos como «S/ 575,418.00» se parten en dos líneas. La verificación en la aplicación confirma el salto de
línea en «+S/ 179,187.12 más» (misma pantalla de la figura del problema #9).

**Recomendación:** usar columnas o tamaños de texto que eviten el salto de línea.

**PROBLEMA #11:** «Mis escenarios» se alcanza desde la pestaña «Historial»

**Severidad:** 2

**Heurística violada:** Information Architecture: Is it findable?; Usability: Consistencia y estándares

**Problema:** según la sección 5.2.4 del informe de HipoSim, el comprador consulta los escenarios guardados desde la
pestaña «Historial», pero la pantalla se llama «Mis escenarios», y el mensaje de guardado también usa ese nombre.
Quien busca «escenarios» puede no asociarlo con «Historial». La verificación confirma que la barra inferior dice
«Historial» y la pantalla se titula «Mis escenarios» (barra inferior visible en la figura del problema #1).

**Recomendación:** alinear el nombre de la pestaña con el de la pantalla (por ejemplo, «Escenarios») y probarlo con
compradores.

**PROBLEMA #12:** El botón «Enviar cotización a inmobiliarias» usa un término que sugiere una oferta formal

**Severidad:** 2

**Heurística violada:** Usability: Coincidencia entre el sistema y el mundo real

**Problema:** el botón principal de Resultados dice «Enviar cotización a inmobiliarias». El informe de HipoSim insiste
en que la simulación no es una oferta ni una evaluación crediticia; «cotización» puede hacer creer al comprador que
envía una oferta formal. La severidad subiría a 3 si las entrevistas con compradores lo confirman. La verificación
confirma que el botón dice «Enviar cotización a inmobiliarias», que la hoja se titula «Envía tu simulación a una
inmobiliaria» y que su botón dice «Enviar simulación». La pantalla de consentimiento se revisó: la casilla viene
desmarcada y, sin autorizar, aparece «Debes autorizar el envío para compartir tu simulación». En modo demo, la
confirmación solo simula el envío.

<p align="center">
  <img src="../assets/Chapter-6/hiposim-envio-consentimiento.png" alt="Hoja de envío a una inmobiliaria con consentimiento desmarcado" width="30%">
  <img src="../assets/Chapter-6/hiposim-envio-confirmacion.png" alt="Confirmación del envío a una inmobiliaria en modo demo" width="30%">
</p>
<p align="center"><em>Figura. Hoja de envío a una inmobiliaria: consentimiento desmarcado y aviso de autorización requerida (izquierda) y confirmación del envío en modo demo (derecha).</em></p>

**Recomendación:** usar «Compartir mi simulación con una inmobiliaria» y mantener visible el texto de consentimiento
antes del envío.

**PROBLEMA #13:** El botón «Comparar escenarios» deshabilitado tiene una ayuda en texto pequeño y de poco contraste

**Severidad:** 2

**Heurística violada:** Usability: Prevención de errores; Inclusive Design: Considera la situación

**Problema:** en «Mis escenarios», el botón «Comparar escenarios (0 de 3)» aparece deshabilitado con texto claro, y la
instrucción «Elige 2 o 3 escenarios para compararlos» va en un texto muy pequeño sobre el botón. La verificación en la
aplicación lo confirma.

**Recomendación:** mostrar la instrucción con tamaño legible y contraste suficiente.

**PROBLEMA #14:** El aviso «Escenario guardado» se superpone a los enlaces legales

**Severidad:** 1

**Heurística violada:** Usability: Diseño estético y minimalista

**Problema:** en la Figura 11 del informe de HipoSim, el aviso «Escenario guardado · Ver» cubre los enlaces de Términos
y Política de Privacidad mientras está visible. La verificación en la aplicación lo confirma.

**Recomendación:** anclar el aviso por encima de los enlaces de Términos y Privacidad.

**PROBLEMA #15:** Con fuente ampliada, las etiquetas de la barra inferior se parten a mitad de palabra y los botones crecen a tres o cuatro líneas

**Severidad:** 2

**Heurística violada:** Inclusive Design: Considera la situación; Usability: Diseño estético y minimalista

**Problema:** con la fuente del sistema ampliada, las etiquetas de la barra inferior se parten a mitad de palabra
(«Historia / l», «Inmobili / arias»). Además, el botón principal «Enviar cotización a inmobiliarias» crece a cuatro
líneas y «Descargar resumen PDF» a tres. El contenido sigue siendo operable, pero la lectura se vuelve incómoda para
quien necesita texto grande, que es justo quien activa esta opción.

<p align="center">
  <img src="../assets/Chapter-6/hiposim-fuente-ampliada.png" alt="Resultados con la fuente del sistema ampliada y etiquetas partidas" width="35%">
</p>
<p align="center"><em>Figura. Resultados con la fuente del sistema ampliada: etiquetas de la barra inferior partidas.</em></p>

**Recomendación:** usar etiquetas más cortas en la barra inferior o permitir que el texto se ajuste sin cortar
palabras, y probar la aplicación con la fuente al 200 %.

**PROBLEMA #16:** «Descargar resumen PDF» entrega un documento de prueba sin supuestos, cuota ni cronograma y sin avisar que es una demostración

**Severidad:** 3

**Heurística violada:** Usability: Visibilidad del estado del sistema; Coincidencia entre el sistema y el mundo real

**Problema:** al tocar «Descargar resumen PDF», la aplicación abre un documento con una sola línea en inglés,
«HipoSim - demo report of simulation», seguida del identificador, en una hoja por lo demás vacía. No incluye los
supuestos del cálculo, la cuota ni el cronograma. El código confirma que en esta versión el PDF lo genera un servicio
de prueba (`FakeReportService`); el PDF real lo entrega el backend. El botón no avisa que es una demostración, así que
el usuario cree que recibió su resumen y no es así. En esta versión la tarea 6 («Descargar el resumen PDF de una
simulación») no se puede completar de forma útil.

<p align="center">
  <img src="../assets/Chapter-6/hiposim-pdf-demo.png" alt="Resumen PDF generado en la versión demo con una sola línea de texto" width="35%">
</p>
<p align="center"><em>Figura. Resumen PDF generado en la versión demo.</em></p>

**Recomendación:** rotular el PDF como demo o deshabilitar el botón con un aviso «Próximamente» mientras se use el
servicio de prueba. Verificar además el PDF real contra el backend y adjuntar su captura; si trae los supuestos, este
hallazgo se cierra.

**AUDITORÍA DOCUMENTAL DEL INFORME FRENTE AL ENUNCIADO**

<p>
Además del producto, se contrastó el informe AV2 de HipoSim con la estructura y las indicaciones del enunciado del
Trabajo Final.
</p>

| ID | Sección | Hallazgo | Recomendación |
|---|---|---|---|
| D-01 | 6.4 Auditoría de Experiencias de Usuario | No existe la sección «Auditoría de Experiencias de Usuario» (realizada y recibida), requerida para AV2. | Agregar la sección 6.4 con el formato del Anexo D. |
| D-02 | Tabla de contenidos | Omite 6.2, 6.3, 6.4, 7.4 y el Capítulo VIII, que sí aparecen en el cuerpo. | Regenerar la tabla de contenidos desde los encabezados. |
| D-03 | 5.2 | La tabla de contenidos lista 5.2.4 «Acuerdo de Servicio – SaaS», pero el cuerpo salta a 5.2.4 Native-Mobile y la numeración se corre hasta 5.2.7. El contenido del acuerdo SaaS no figura en el cuerpo. | Corregir la numeración e incluir el acuerdo SaaS o retirarlo del índice. |
| D-04 | Capítulo VIII (8.3 a 8.6) | Las secciones 8.3 a 8.6 son solo títulos vacíos. | Completar las secciones. |
| D-05 | 6.3.2 Entrevistas de validación | Compradores: dos fichas en «Pendiente». Inmobiliarias: dos entrevistas. El enunciado pide de 3 a 5 por segmento. Ambas entrevistas reportan cero problemas y el resumen incluye marcado crudo pegado en el PDF. | Completar las entrevistas por segmento y usar tareas con observación (tasa de éxito, tiempo, errores), no solo preguntas de opinión. |
| D-06 | 6.3.3 Evaluación heurística | Usa una escala de 1 a 5 en lugar de la de 1 a 4 del Anexo D, solo considera las heurísticas de Nielsen (faltan Inclusive Design e Information Architecture), no incluye la cabecera con Auditor y Cliente(s), no lista las tareas no incluidas y repite una misma captura en varios problemas. | Rehacer la sección con la estructura del Anexo D y una captura propia por problema. |
| D-07 | Student Outcome y registro de versiones | No aparece ninguna entrada etiquetada AV2; las acciones están como AV1 y TB1, y la última versión es del 10/10/2026 aunque el PDF se exportó a mediados de noviembre. | Registrar las acciones y versiones de AV2. |
| D-08 | Terminología del Anexo E (secciones 5.1.1, 5.2.3, 5.2.6 y 8.1.1) | Se usa «requerimiento» como columna de requisitos (5.2.3 y 5.2.6) y «requerimientos» en 5.1.1; corresponde «requisito». En 8.1.1 aparece «aplicativo móvil»; corresponde «aplicación móvil». | Reemplazar por los términos del Anexo E. |
| D-09 | Tipografía (secciones 4.1.1 y 5.2.2) | La sección 4.1.1 define Poppins y Roboto; la 5.2.2 indica Outfit y Roboto Flex. | Unificar la tipografía declarada. |
| D-10 | 5.2.3 Evidencia web | No incluye capturas del portal y reconoce que las de US22 a US25 están pendientes; no se acredita una URL pública. | Agregar las capturas pendientes y acreditar una URL pública. |

**FORTALEZAS IDENTIFICADAS**

- El error de rango del periodo de gracia (1 a 12 meses) aparece junto al campo.
- El formulario de simulación muestra el rango válido bajo cada campo y explica por qué el bono no se aplica sin tratarlo como error.
- El diálogo de guardado explica el beneficio: «No tendrás que volver a ingresar los datos».
- El cronograma marca las cuotas de gracia.
- La comparación resalta correctamente la cifra más baja, y las diferencias mostradas coinciden con las cuotas y los totales.
- El envío a inmobiliarias requiere sesión y consentimiento expreso, que viene desmarcado y avisa si falta; el registro de eventos es anónimo y está informado en el pie legal.
- Ya se corrigieron el redondeo de importes y el resaltado de valores mínimos empatados.

<p align="center">
  <img src="../assets/Chapter-6/hiposim-formulario.png" alt="Formulario de simulación con el rango válido bajo cada campo" width="30%">
  <img src="../assets/Chapter-6/hiposim-cronograma.png" alt="Cronograma de pagos de la aplicación con 240 cuotas por método francés" width="30%">
</p>
<p align="center"><em>Figura. Formulario de simulación con el rango válido bajo cada campo (izquierda) y cronograma de pagos de la aplicación, 240 cuotas por método francés (derecha).</em></p>

**RECOMENDACIONES PRIORIZADAS**

| Prioridad | Acción recomendada | Hallazgos relacionados |
|---|---|---|
| Inmediata (antes del lanzamiento) | Rotular el valor como «TEA referencial» en la Landing y en la aplicación, y ajustar el título y la nota al pie. | #1 |
| Alta | Unificar qué incluye la cuota en cada canal; conectar el formulario de contacto o deshabilitar el envío; destacar cuota y total a pagar y mover VAN y TIR a indicadores avanzados; documentar auditorías de accesibilidad y corregir el contraste de los colores de estado; rotular lo simulado en el portal y precisar el modo de datos de las entrevistas; rotular el PDF como demo o deshabilitar el botón. | #2, #3, #4, #5, #6, #16 |
| Alta | Corregir las observaciones documentales del informe AV2 de HipoSim. | D-01 a D-10 |
| Media | Agregar «Solicita tu acceso» y documentar la recuperación; actualizar los mock-ups; unificar el formato de importes y evitar saltos de línea; alinear «Historial» con «Mis escenarios»; usar «Compartir mi simulación»; mostrar legible la ayuda del botón deshabilitado; ajustar la barra inferior con fuente ampliada. | #7, #8, #9, #10, #11, #12, #13, #15 |
| Baja | Anclar el aviso «Escenario guardado» por encima de los enlaces legales. | #14 |

### 6.4.2. Auditoría recibida.

#### 6.4.2.1. Información del grupo auditor.

* **Startup auditora:** IoTech (producto *QualiTrack*)
* **Grupo auditado:** `tux-squad` (producto *SmartFinance Drive* — marketplace B2B2C de vehículos nuevos y usados con financiamiento)
* **Sección / NRC:** 9104 · **Docente:** Noriega Melendez, Julio Manuel
* **Documento auditado:** `upc-pre-202610-1asi0732-9104-tux-squad-report-av2` (*Avance 2*, 283 páginas)
* **URLs evaluadas en producción:**
  * Landing Page: `https://smartfinance-drive-landingpage.vercel.app/`
  * Web Application: `https://smartfinance-drive-webapp.vercel.app/`
  * RESTful API: `https://smartfinance-drive-platform.onrender.com`

**Integrantes del grupo auditor (IoTech):**

| Código | Apellidos y Nombres |
| :---: | :--- |
| U202217053 | Calvo Yalan, Renato Guillermo |
| U20211B387 | Becerra Ttito, Felix Orlando |
| U202214864 | Quiroz Caceres, Adrian |
| U202322855 | Huapaya Galindo, Dyron |
| U202116401 | Ruiz Madrid, Billy Jake |

**Alcance y método de evaluación:** La auditoría cruzada evaluó cuatro frentes complementarios sobre la entrega del Avance 2: (1) **Producto en ejecución** (Landing Page y Web Application desplegadas en producción, aplicando el formato del Anexo D con escala de severidad 1–4, en navegador Chromium de escritorio `≈800 px` y emulación móvil `375 × 812 px` usando el acceso demo Comprador, sin datos personales); (2) **Informe del proyecto (Avance 2)** página por página frente al enunciado del Trabajo Final (con énfasis en Capítulos VI, VII y VIII); (3) **Student Outcome ABET – EAC – SO4 (Anexo A)**; y (4) **Matriz de Evaluación Ética y de Impacto (Anexo F)** como insumo para TB2. Adicionalmente, IoTech registró el comportamiento de suspensión por inactividad del backend en Render (primera petición sin respuesta tras 40 s y recarga posterior exitosa en `< 1 s` con `GET /api/v1/vehicles` en `2.3 s`), documentando ambos recorridos por su impacto en participantes de los experimentos.

#### 6.4.2.2. Cronograma de auditoría recibida.

| Actividad | Fecha | Responsables (IoTech) | Participantes (`tux-squad`) |
| :--- | :---: | :--- | :--- |
| Recepción del informe AV2 y definición del alcance (producto, informe, ABET y matriz ética) | 28/11/2026 | Equipo IoTech | Equipo `tux-squad` |
| Revisión documental del informe frente al enunciado (283 páginas) | 28/11/2026 | Equipo IoTech | — |
| Sesión de evaluación heurística de Landing Page y Web Application (escritorio y móvil) | 28/11/2026 | Equipo IoTech | — |
| Evaluación del Student Outcome y elaboración de la Matriz Ética y de Impacto | 28/11/2026 | Equipo IoTech | — |
| Consolidación de hallazgos, entrega del informe y planificación de subsanación TB2 | 29/11/2026 | Equipo IoTech | Equipo `tux-squad` |

#### 6.4.2.3. Contenido de auditoría recibida.

##### A. Evaluación de User Experience según heurísticas (Anexo D)

**UX Heuristics & Principles Evaluation — Usability · Inclusive Design · Information Architecture**

| Campo | Detalle |
| :--- | :--- |
| **CARRERA** | Ingeniería de Software |
| **CURSO** | Diseño de Experimentos de Ingeniería de Software |
| **NRC** | 9104 |
| **PROFESORES** | Noriega Melendez, Julio Manuel |
| **AUDITOR** | IoTech (producto *QualiTrack*) |
| **CLIENTE(S)** | Acosta Elera, Abraam Bernabe; Castillo Yataco, Mauricio Sebastian; Cotrina Siclla, Sofia Alessandra; Jonseck Choque, Oliver; Machacca Soto, Aldo Jeanfranco (`tux-squad`) |
| **SITE o APP A EVALUAR** | SmartFinance Drive – Landing Page y Web Application (versión desplegada en producción al 28/11/2026) |

**Tareas evaluadas:** (1) Comprender la propuesta de valor desde la Landing Page (comprador y concesionaria); (2) encontrar planes de membresía y solicitar información/demo; (3) pasar de la Landing Page a la Web Application mediante llamadas a la acción; (4) iniciar sesión (incluido acceso demo por rol); (5) explorar y filtrar el catálogo de vehículos; (6) navegar por el panel del comprador (inicio, menú lateral y migas de pan); (7) configurar una simulación de crédito vehicular (método francés); (8) volver a una vista interna mediante enlace directo o al recargar el navegador; y (9) usar la Web Application desde un teléfono móvil.

**Tareas excluidas de esa versión de evaluación:** Registro de nueva cuenta y verificación RUC ante SUNAT (requiere datos reales); pre-evaluación crediticia y guardado de simulaciones (requieren ingresos y deudas reales); evaluación por la entidad financiera y flujos del rol Concesionaria; y aplicación móvil Android (no se distribuyó un APK al grupo auditor).

**Escala de severidad aplicada:** `1` (*Problema superficial*: fácilmente superado o muy poco frecuente); `2` (*Problema menor*: prioridad baja para el siguiente release); `3` (*Problema mayor*: frecuente o difícil de resolver, prioridad alta); `4` (*Problema muy grave*: impide continuar el uso, imperativo corregirlo antes del lanzamiento).

**Tabla Resumen de Hallazgos UX (18 problemas identificados: 1 de severidad 4, 8 de severidad 3, 8 de severidad 2 y 1 de severidad 1):**

| # | Problema | Escala de severidad | Heurística/Principio violada(o) |
| :---: | :--- | :---: | :--- |
| 1 | Las vistas internas devuelven «404: NOT_FOUND» al recargar la página o abrir un enlace directo | 4 | Usability: Libertad y control del usuario |
| 2 | Con el backend suspendido, el catálogo queda en «Cargando catálogo oficial…» sin mensaje ni tiempo de espera | 3 | Usability: Visibilidad del estado del sistema |
| 3 | Aviso «Invalid PrimeUI License» fijo sobre el contenido en todas las pantallas | 3 | Usability: Diseño estético y minimalista |
| 4 | Accesos de demostración «1-Click» con roles Concesionaria, Financiera y Comprador en producción | 3 | Usability: Prevención de errores |
| 5 | La interfaz muestra «Comprador Pre-aprobado» cuando el score crediticio está «Sin evaluar» | 3 | Usability: Coincidencia entre el sistema y el mundo real |
| 6 | Mensajes de estado contradictorios: «Servicios Conectados» mientras la API no responde | 3 | Usability: Ayuda a los usuarios a reconocer, diagnosticar y recuperarse de errores |
| 7 | Migas de pan y títulos de pestaña que no corresponden a la vista actual | 2 | Information Architecture: Is it findable? |
| 8 | Menú lateral solo con íconos, sin texto visible ni nombre accesible | 3 | Inclusive Design: Proporciona experiencias comparables |
| 9 | Campos del simulador sin etiqueta asociada | 2 | Inclusive Design: Ofrece control al usuario |
| 10 | En móvil el menú y el panel lateral recortan el contenido principal | 3 | Inclusive Design: Considera la situación |
| 11 | Etiquetas en inglés y códigos internos visibles al usuario | 2 | Usability: Coincidencia entre el sistema y el mundo real |
| 12 | Los planes de membresía no muestran precio ni un botón para solicitar demostración | 3 | Information Architecture: Is it findable? |
| 13 | Enlaces sin destino en la Landing Page: Términos, Privacidad y redes sociales | 2 | Information Architecture: Is it usable? |
| 14 | «Explorar vehículos» obliga a iniciar sesión antes de ver el catálogo | 2 | Usability: Libertad y control del usuario |
| 15 | La Landing Page no incrusta el video About-the-Product y muestra «Vista previa del producto · próximamente» | 2 | Information Architecture: Is it findable? |
| 16 | Cifras objetivo presentadas como beneficios logrados | 2 | Usability: Coincidencia entre el sistema y el mundo real |
| 17 | La barra de navegación de la Landing Page se recorta en anchos intermedios | 1 | Usability: Consistencia y estándares |
| 18 | Marcas mal escritas en el catálogo y contenido recortado a la derecha | 2 | Usability: Consistencia y estándares |

**Descripción de problemas reportados por IoTech:**

**PROBLEMA #1:** Las vistas internas devuelven «404: NOT_FOUND» al recargar la página o abrir un enlace directo
**Severidad:** 4 · **Heurística violada:** Usability: Libertad y control del usuario
**Problema:** Al recargar el navegador o abrir directamente una ruta interna (`/vehicles` o `/simulations/new`), Vercel responde HTTP 404 («This page doesn't exist»), haciendo perder el contexto al usuario porque el enrutamiento depende del cliente.

![Figura 1. Recarga de /vehicles en producción: la plataforma responde 404 de Vercel.](../assets/Chapter-6/auditoria-iotech/iotech-fig-1.jpg)

**Recomendación:** Agregar en `vercel.json` una regla de reescritura hacia `index.html` y añadir un caso de prueba de sistema que recargue una ruta interna.

**PROBLEMA #2:** Con el backend suspendido, el catálogo queda en «Cargando catálogo oficial…» sin mensaje ni tiempo de espera
**Severidad:** 3 · **Heurística violada:** Usability: Visibilidad del estado del sistema
**Problema:** Con la API suspendida por inactividad en Render, el catálogo muestra «0 vehículos disponibles» y un indicador de carga durante más de 40 segundos sin mensaje de activación ni botón de reintento.

![Figura 2. Catálogo con indicador de carga permanente y contador «0 vehículos disponibles».](../assets/Chapter-6/auditoria-iotech/iotech-fig-2.jpg)

**Recomendación:** Definir tiempo máximo de espera, mostrar un estado de error con «Reintentar», diferenciar estado vacío de carga y advertir cuando el servicio se está activando.

**PROBLEMA #3:** Aviso «Invalid PrimeUI License» fijo sobre el contenido en todas las pantallas
**Severidad:** 3 · **Heurística violada:** Usability: Diseño estético y minimalista
**Problema:** En la esquina inferior derecha aparece permanentemente la etiqueta roja «Invalid PrimeUI License», cubriendo contenido en móvil y restando confianza en una plataforma financiera.

![Figura 3. Pantalla de inicio de sesión con el aviso de licencia y los accesos de demostración por rol.](../assets/Chapter-6/auditoria-iotech/iotech-fig-3.jpg)

**Recomendación:** Retirar el componente o configurar la licencia correctamente antes del despliegue y verificarlo en el checklist de release.

**PROBLEMA #4:** Accesos de demostración «1-Click» con roles Concesionaria, Financiera y Comprador en producción
**Severidad:** 3 · **Heurística violada:** Usability: Prevención de errores
**Problema:** La pantalla de inicio de sesión de producción permite ingresar sin credenciales como Concesionaria (`DEALER`), Entidad Financiera (`BANCO`) o Comprador, exponiendo roles que exigen verificación de RUC.
**Recomendación:** Restringir los accesos demo únicamente a entornos de pruebas/staging protegidos por variable de entorno.

**PROBLEMA #5:** La interfaz muestra «Comprador Pre-aprobado» cuando el score crediticio está «Sin evaluar»
**Severidad:** 3 · **Heurística violada:** Usability: Coincidencia entre el sistema y el mundo real
**Problema:** La cabecera muestra «Comprador Pre-aprobado» mientras la tarjeta de Score indica «Sin evaluar · Sin registro» y la capacidad figura «Pendiente», contradiciendo que solo la entidad financiera aprueba créditos.

![Figura 4. Panel del comprador: etiqueta «Comprador Pre-aprobado» junto a «Sin evaluar» y miga de pan «Catálogo General de Vehículos» en la vista de inicio.](../assets/Chapter-6/auditoria-iotech/iotech-fig-4.jpg)

**Recomendación:** Mostrar el estado real («Sin pre-evaluación», «Pre-evaluado – Tier A», etc.) y reservar cualquier término de aprobación para decisiones emitidas por la entidad financiera.

**PROBLEMA #6:** Mensajes de estado contradictorios: «Servicios Conectados» mientras la API no responde
**Severidad:** 3 · **Heurística violada:** Usability: Ayuda a los usuarios a reconocer, diagnosticar y recuperarse de errores
**Problema:** El simulador muestra «Error al obtener el historial de simulaciones.» mientras el panel lateral declara de forma estática «Servicios Conectados: Scoring API & Catálogo Online».

![Figura 5. Simulador: error genérico al cargar el historial mientras el panel declara los servicios conectados.](../assets/Chapter-6/auditoria-iotech/iotech-fig-5.jpg)

**Recomendación:** Consultar realmente `/actuator/health` y redactar errores con causa probable y botón de reintento.

**PROBLEMA #7:** Migas de pan y títulos de pestaña que no corresponden a la vista actual
**Severidad:** 2 · **Heurística violada:** Information Architecture: Is it findable?
**Problema:** En Inicio la miga de pan muestra «Catálogo General de Vehículos», y en nueva simulación muestra «Portal Aliados» y pestaña «Detalle de Simulación».
**Recomendación:** Generar migas de pan y títulos dinámicamente desde `meta.title` y `meta.breadcrumb` del enrutador.

**PROBLEMA #8:** Menú lateral solo con íconos, sin texto visible ni nombre accesible
**Severidad:** 3 · **Heurística violada:** Inclusive Design: Proporciona experiencias comparables
**Problema:** Los 12 enlaces del menú lateral contraído y los botones de cabecera carecen de texto visible, `aria-label` o `title`, resultando inaccesibles para lectores de pantalla.
**Recomendación:** Añadir `aria-label` y tooltip descriptivo a cada ícono o mostrar etiquetas visibles por defecto.

**PROBLEMA #9:** Campos del simulador sin etiqueta asociada
**Severidad:** 2 · **Heurística violada:** Inclusive Design: Ofrece control al usuario
**Problema:** Siete campos del simulador (incluidos componentes `pv_id_*` y fecha) carecen de `<label for>` o `aria-label` asociado.
**Recomendación:** Vincular cada etiqueta con su campo mediante `for`/`id` (`inputId` en PrimeVue) y validar con Lighthouse/axe.

**PROBLEMA #10:** En móvil el menú y el panel lateral recortan el contenido principal
**Severidad:** 3 · **Heurística violada:** Inclusive Design: Considera la situación
**Problema:** En `375 px` de ancho, el menú lateral izquierdo y «Acciones rápidas» a la derecha comprimen y recortan el área principal.

![Figura 6. Panel del comprador en emulación móvil (375 × 812 px).](../assets/Chapter-6/auditoria-iotech/iotech-fig-6.jpg)

**Recomendación:** Ocultar menú y panel lateral bajo un botón de menú en pantallas pequeñas y validar entre `360` y `414 px`.

**PROBLEMA #11:** Etiquetas en inglés y códigos internos visibles al usuario
**Severidad:** 2 · **Heurística violada:** Usability: Coincidencia entre el sistema y el mundo real
**Problema:** En interfaz en español aparecen textos como «Enter a password», «Multi-Column Panel», `(MENSUAL)`, `(NONE)` y jerga técnica («motor de búsqueda fuzzy de 3 capas»).
**Recomendación:** Completar el archivo de idioma y mostrar únicamente etiquetas funcionales comprensibles.

**PROBLEMA #12:** Los planes de membresía no muestran precio ni un botón para solicitar demostración
**Severidad:** 3 · **Heurística violada:** Information Architecture: Is it findable?
**Problema:** La sección «Membresías» de la Landing no muestra precio, periodo ni botón «Solicitar demo», bloqueando la medición del Experimento 3.
**Recomendación:** Publicar los precios/rangos de cada plan e implementar el formulario «Solicitar demo» (`US-25`).

**PROBLEMA #13:** Enlaces sin destino en la Landing Page: Términos, Privacidad y redes sociales
**Severidad:** 2 · **Heurística violada:** Information Architecture: Is it usable?
**Problema:** Los enlaces «Términos», «Privacidad» y redes sociales apuntan a `#`, generando riesgo legal bajo la Ley N.° 29733.
**Recomendación:** Publicar Términos y Política de Privacidad reales y retirar enlaces a redes inexistentes.

**PROBLEMA #14:** «Explorar vehículos» obliga a iniciar sesión antes de ver el catálogo
**Severidad:** 2 · **Heurística violada:** Usability: Libertad y control del usuario
**Problema:** «Explorar vehículos» y «Soy concesionaria» llevan al mismo login, impidiendo al visitante explorar unidades antes de registrarse.
**Recomendación:** Permitir exploración como invitado y solicitar registro solo al guardar una simulación o contactar (`US-34`, `US-35`).

**PROBLEMA #15:** La Landing Page no incrusta el video About-the-Product y muestra «Vista previa del producto · próximamente»
**Severidad:** 2 · **Heurística violada:** Information Architecture: Is it findable?
**Problema:** La versión auditada mostraba un bloque «Vista previa del producto · próximamente» sin el video demostrativo incrustado.

![Figura 7. Landing Page publicada (vista de escritorio).](../assets/Chapter-6/auditoria-iotech/iotech-fig-7.jpg)

**Recomendación:** Incrustar el video About-the-Product en «Cómo funciona» y sustituir textos provisionales por capturas reales de la aplicación.

**PROBLEMA #16:** Cifras objetivo presentadas como beneficios logrados
**Severidad:** 2 · **Heurística violada:** Usability: Coincidencia entre el sistema y el mundo real
**Problema:** La Landing mostraba «35% menos tiempo», «25% más conversión», «NPS > 50» y «Recomendación con IA» sin rotularlas como metas esperadas.
**Recomendación:** Rotular las cifras como «metas» o «resultados esperados» y describir solo funcionalidades implementadas.

**PROBLEMA #17:** La barra de navegación de la Landing Page se recorta en anchos intermedios
**Severidad:** 1 · **Heurística violada:** Usability: Consistencia y estándares
**Problema:** Alrededor de `800 px`, el logotipo se corta («SmartFinanceD») y «Membresías» se trunca («Mem…») antes del breakpoint móvil.
**Recomendación:** Ajustar el punto de quiebre responsivo del menú entre `768` y `1024 px`.

**PROBLEMA #18:** Marcas mal escritas en el catálogo y contenido recortado a la derecha
**Severidad:** 2 · **Heurística violada:** Usability: Consistencia y estándares
**Problema:** Filtros y tarjetas mostraban «mitsubish», «wolsvagens», marcas duplicadas en el título, sellos de peritaje genéricos y recorte derecho en `~800 px`.

![Figura 8. Catálogo con la API activa: marcas «mitsubish» y «wolsvagens» y tarjetas recortadas a la derecha.](../assets/Chapter-6/auditoria-iotech/iotech-fig-8.jpg)

**Recomendación:** Normalizar marcas con lista cerrada, condicionar el sello a peritaje registrado y corregir el grid entre `768` y `1024 px`.

##### B. Auditoría documental del informe frente al enunciado (`D-01` a `D-13`)

| ID | Sección / página (AV2) | Hallazgo reportado por IoTech | Sev. | Recomendación |
| :---: | :--- | :--- | :---: | :--- |
| D-01 | Collaboration Insights (p. 5) | URL del repositorio aparecía con texto de plantilla sin enlace real. | 3 | Reemplazar por `https://github.com/tux-squad/smartfinance-drive-project-report`. |
| D-02 | 5.3 Video About-the-Product (p. 206) y Anexo E (p. 283) | Sin captura, URL real ni duración; Anexo E con enlace de ejemplo (`https://ejemplo-about-product`). | 3 | Incluir captura, URLs de OneDrive/Stream y YouTube, y duración exacta. |
| D-03 | 6.3.3 Evaluaciones heurísticas (pp. 241–242) | No seguía el formato del Anexo D (solo 10 heurísticas de Nielsen, escala 0–4). | 3 | Rehacer la sección con el formato completo del Anexo D a partir de las 9 entrevistas. |
| D-04 | 6.4 Auditoría UX (pp. 242–244) | Auditorías realizadas y recibidas sin formato Anexo D, sin participantes identificados ni evidencias. | 2 | Adjuntar informe recibido, nombrar participantes y respaldar cada subsanación. |
| D-05 | 6.1.4 Core System Tests (pp. 226–228) y Conclusiones (p. 280) | Contradicción entre «Evidencia de ejecución» y conclusiones indicando pruebas pendientes; leyenda «Figura 6.3». | 3 | Registrar resultados de `ST-01` a `ST-18` y corregir la leyenda de figura. |
| D-06 | 8.2.5 Scale Calculations (pp. 265–267) | Faltaba cálculo formal de `n` (`≈385` por grupo), justificación exploratoria y fila completa del Experimento 1. | 3 | Mostrar fórmula y cálculo de `n`, justificar muestra piloto con MDE y completar Experimento 1. |
| D-07 | Conclusiones AV2 (pp. 280–281) | Afirmaciones categóricas («reducen significativamente») sin respaldo estadístico de 8.4. | 3 | Redactar conclusiones estrictamente alineadas con la evidencia y carácter exploratorio. |
| D-08 | Capítulo VII: DevOps (pp. 245–254) | Faltaban evidencias de ejecución CI/CD y monitoreo, y citaba FID en lugar de INP. | 3 | Agregar evidencias por pipeline y actualizar Core Web Vital FID por INP. |
| D-09 | 6.2 Static testing (pp. 228–229) | Declaraba Checkstyle, SonarLint, CodeQL y OWASP sin evidencia de ejecución. | 2 | Incluir reportes y resultados de verificación estática y análisis de seguridad. |
| D-10 | 6.3.2 Registro de Entrevistas (pp. 235–236) y Versiones (p. 3) | Falta de SEQ/NPS en una ficha, sesgo de participantes repetidos del Needfinding e inconsistencia de fechas. | 2 | Completar métricas, justificar diseño longitudinal y corregir fechas en el registro. |
| D-11 | 3.3 Product Backlog (p. 70) y Conclusiones (p. 279) | Título `## 3.3` sin renderizar y código `{=typst} #pagebreak()` filtrado en PDF. | 2 | Corregir sintaxis Markdown/Typst y regenerar tabla de contenidos y PDF. |
| D-12 | Orden de secciones (pp. 11–18) | Student Outcome aparecía antes de la Tabla de Contenidos. | 1 | Mover Contenido (TOC) antes de Student Outcome. |
| D-13 | Uso de términos (Anexo E) | Términos «requerimientos», «metodología Scrum» y «metodología BEM» en páginas 3, 176, 180, 192 y 193. | 2 | Reemplazar por «requisitos», «marco de trabajo Scrum» y «convención de nombres BEM». |

##### C. Evaluación del Student Outcome ABET – EAC – SO4 (Anexo A)

| Elemento exigido (Anexo A) | Resultado | Observación de IoTech |
| :--- | :---: | :--- |
| Párrafo introductorio idéntico al Anexo A | No cumple | Se usó redacción propia en lugar del texto literal oficial. |
| Enunciado del criterio 4.c.1 | Cumple parcialmente | Mezclaba enunciados de 4.c.1 y 4.c.2. |
| Enunciado del criterio 4.c.2 | Cumple | Coincide con el Anexo A. |
| Acciones por integrante y por entrega | Cumple | Cinco integrantes documentados; transparencia sobre inactividad en AV2. |
| Conclusiones grupales acumulables | Cumple | Crecen por hito (AV1, TB1, AV2). |
| Ubicación de la sección | Cumple parcialmente | Debe ir después de la Tabla de Contenidos en página nueva. |

En calidad de evidencia, IoTech destacó las decisiones de privacidad en el *Tracking Plan* (exclusión de datos sensibles y Ley N.° 29733), recomendando reescribir las acciones de `4.c.1` y `4.c.2` con estructura *situación – impacto identificado – decisión tomada – evidencia*, e incorporar explícitamente reflexiones en los contextos **Ambiental** y **Global** para cada integrante y vincular las conclusiones de TB2 con la **Matriz del Anexo F**.

##### D. Aporte de Matriz Ética (Anexo F), Fortalezas y Conclusiones Priorizadas

* **Aporte de Matriz de Evaluación Ética y de Impacto (Anexo F):** IoTech elaboró una propuesta base evaluando 7 dimensiones (*Salud pública y seguridad*, *Inclusión y accesibilidad*, *Impacto social y cultural*, *Impacto económico*, *Impacto ambiental*, *Enfoque global* y *Revelación de peligros y responsabilidad*), la cual fue validada, ampliada con mitigaciones concretas y formalizada por `tux-squad` en el **Anexo F** del presente informe.
* **Fortalezas reconocidas por IoTech:** (1) Diseño experimental estructurado (8.1–8.2) con trazabilidad hacia historias To-Be; (2) privacidad desde el diseño en el Tracking Plan (8.2.8); (3) base amplia de pruebas (90 clases / 405 métodos y 19 escenarios BDD); (4) guías detalladas de entrevista con SEQ, NPS, asociación de marca y Van Westendorp; (5) transparencia en el Registro de Versiones; y (6) buena jerarquía visual y accesibilidad base en la Landing Page.

**Conclusiones y recomendaciones priorizadas de IoTech:**

| Prioridad | Acción recomendada | Hallazgos relacionados |
| :--- | :--- | :--- |
| Inmediata (antes de experimentar) | Configurar reescritura SPA en Vercel, manejar tiempos de espera/error en catálogo y retirar aviso de licencia y accesos demo en producción. | #1, #2, #3, #4 |
| Inmediata | Corregir mensajes engañosos («Comprador Pre-aprobado», «Servicios Conectados») y conclusiones sin evidencia. | #5, #6, D-07 |
| Alta | Rehacer 6.3.3 y 6.4 con el formato del Anexo D; completar Video About-the-Product y URL del repositorio. | D-01, D-02, D-03, D-04 |
| Alta | Agregar evidencias al Capítulo VII y a 6.2; calcular el tamaño de muestra formal en 8.2.5. | D-06, D-08, D-09 |
| Alta | Corregir accesibilidad: nombres accesibles, etiquetas de campos y diseño móvil. | #8, #9, #10 |
| Media | Publicar precios, «Solicitar demo», Términos y Privacidad; permitir explorar catálogo como invitado. | #12, #13, #14, #15 |
| Media | Ajustar Student Outcome al Anexo A, incorporar contextos ambiental y global, e incluir Matriz del Anexo F en TB2. | Secciones 4.3 y 4.4 |
| Baja | Corregir términos del Anexo E, Markdown sin interpretar, orden de secciones y leyendas de figuras. | D-05, D-11, D-12, D-13, #7, #11, #16, #17, #18 |

#### 6.4.2.4. Resumen de modificaciones para subsanar hallazgos.

El equipo `tux-squad` planificó, implementó y documentó en el cierre de **Trabajo Final (TB2)** las acciones correctivas correspondientes a la totalidad de hallazgos UX, documentales, éticos y de Student Outcome reportados por **IoTech**:

| Grupo / ID | Hallazgos cubiertos | Severidad | Acción Correctiva Implementada en TB2 | Estado |
| :--- | :--- | :---: | :--- | :---: |
| **UX #1, #2, #5, #6** | Error 404 al recargar rutas SPA, carga infinita con backend suspendido, etiqueta «Comprador Pre-aprobado» y estado fijo «Servicios Conectados». | 4 y 3 | Especificación e implementación en `US-38` (EX11): reescritura SPA en `vercel.json`, manejo de cold start hasta 60 s con reintento, separación de estados vacío/carga, etiqueta real «Sin pre-evaluación» y chequeo real contra `/actuator/health`. | **Subsanado** |
| **UX #3, #4** | Aviso «Invalid PrimeUI License» y botones de acceso demo 1-Click activos en producción. | 3 | Implementación en `US-39` (EX11): eliminación de componente con licencia de prueba, deshabilitación de accesos demo en entorno de producción mediante variables de entorno y rechazo explícito en backend. | **Subsanado** |
| **UX #8, #9, #10** | Menú lateral sin nombres accesibles, campos del simulador sin etiqueta vinculada y recorte de contenido en vista móvil (`375 px`). | 3 y 2 | Implementación en `US-41` (EX11): atributos `aria-label` y `<label for>` asociados, menú lateral colapsable bajo botón hamburguesa en `360–414 px` y ajuste responsivo sin scroll horizontal. | **Subsanado** |
| **UX #12, #13, #15, #16, #17** | Falta de precios y «Solicitar demo», enlaces `#` legales/redes, texto «próximamente», cifras sin rotular como metas y recorte de navbar en `~800 px`. | 3, 2 y 1 | Implementación en `US-25` (EX03) y `US-40` (EX11): publicación de precios y detalles de planes B2B, páginas reales de Términos y Política de Privacidad, video About-the-Product integrado (sin textos «próximamente»), rotulación explícita de metas y ajuste de breakpoints `768–1024 px`. | **Subsanado** |
| **UX #14** | Botón «Explorar vehículos» exigía login previo. | 2 | Implementación en `US-34` y `US-35` (EX09): navegación abierta del catálogo y ficha como invitado, solicitando registro únicamente al guardar simulación o contactar a la concesionaria. | **Subsanado** |
| **UX #7, #11, #18** | Migas de pan y títulos desalineados, cadenas en inglés/códigos internos y marcas mal escritas o sin verificación de peritaje. | 2 | Implementación en `US-42` (EX11): migas de pan y títulos dinámicos desde rutas Vue Router, sincronización i18n (`es_419` / `en_US`), lista cerrada de marcas y sello condicionado a peritaje registrado. | **Subsanado** |
| **Doc D-01, D-02, D-05, D-11, D-12, D-13** | URL de repositorio, Video About-the-Product y Anexo E, evidencias `ST-01`–`ST-18`, sintaxis Markdown/Typst, orden de secciones y terminología Anexo E. | 3, 2 y 1 | Corrección integral en `3-collaboration-insights.md`, `5.3`/`Anexo E` (`01:02` y enlaces reales), `6.1.4`, reordenamiento oficial (`1 → 2 → 3 → 5 → 4`) y reemplazo terminológico («requisitos», «marco de trabajo Scrum», «convención de nombres BEM»). | **Subsanado** |
| **Doc D-03, D-04, D-10** | Formato Anexo D en `6.3.3` y `6.4`, métricas SEQ/NPS en `6.3.2` y control del diseño longitudinal. | 3 y 2 | Reescritura de `6.3.3` bajo el formato oficial del Anexo D (9 entrevistas), integración completa del informe recibido de IoTech en `6.4.2`, justificación metodológica longitudinal en `6.3.1` y normalización de métricas y fechas en `6.3.2` y `2-report-version-log.md`. | **Subsanado** |
| **Doc D-06, D-07, D-08, D-09** | Cálculo muestral `8.2.5`, coherencia de `Conclusiones`, evidencias DevOps (`7.1`–`7.4`, `INP`) y análisis estático (`6.2`). | 3 y 2 | Incorporación de fórmula formal ($n \approx 385$ por grupo) y justificación exploratoria en `8.2.5`, alineamiento estricto de `Conclusiones` con `8.4.1`/`8.5.1`, sustitución de `FID` por `INP` y registro completo de ejecuciones en `6.2` y Capítulo VII. | **Subsanado** |
| **Anexo A (SO4) y Anexo F** | Párrafo oficial y `4.c.1`, contextos Ambiental y Global por integrante en `4.c.2` y Matriz Ética (Anexo F). | 2 | Actualización literal del párrafo introductorio y criterio `4.c.1`, incorporación de acciones Ambientales y Globales para los 5 integrantes en `4.c.2` (TB2), conclusión vinculada al Anexo F e inclusión completa del **Anexo F** (`20-ethical-impact-matrix.md`). | **Subsanado** |
