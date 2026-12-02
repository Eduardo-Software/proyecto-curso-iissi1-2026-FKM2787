# SoundStudio Sevilla

## Miembros del grupo L6-DF-2 

1. Borreguero Rodríguez, Arturo
1. Rondán García, Eduardo
1. Soler Sánchez, Yeray
1. Alonso Montes de Oca, Gonzalo

## 1. Introducción al problema

SoundStudio Sevilla es un sistema para organizar la actividad de un estudio de música. Permite gestionar usuarios, salas, reservas, instrumentos y pagos. En una reserva se indica el periodo de uso, el número de personas, la sala asignada y, si se necesitan, los instrumentos y sus cantidades.

El sistema debe ayudar a coordinar las reservas para evitar que una sala se asigne a dos clientes en horarios que se solapen. También debe comprobar que el número de personas no supera la capacidad de la sala, calcular los importes y gestionar las cancelaciones.

Los usuarios del sistema son los clientes, que realizan reservas, y los gestores, que administran la información del estudio y supervisan su actividad.

 
<img width="400" height="200" alt="image" src="https://github.com/user-attachments/assets/3736c4ef-fb25-4803-aee4-62be701508f1" />  <img width="400" height="200" alt="image" src="https://github.com/user-attachments/assets/3b4f1995-5874-4020-95f8-e32001ef0a44" />




## 2. Glosario de términos

- Línea de alquiler: asociación entre una reserva y un instrumento; guarda la cantidad solicitada.
- Stock total: cantidad total disponible de un tipo de instrumento.

  
  <img width="400" height="200" alt="image" src="https://github.com/user-attachments/assets/95ee859f-bb81-43ea-9ecc-c515d64334c9" /> <img width="350" height="200" alt="image" src="https://github.com/user-attachments/assets/93b0d14a-bf96-498e-8176-6db89fd9a546" />



## 3. Visión general del sistema

### 3.1. Requisitos generales

**R.G.01. Gestión de usuarios**

Como gestor,

quiero gestionar las cuentas de usuario

para organizar el acceso al sistema.

**R.G.02. Gestión de salas**

Como gestor,

quiero gestionar las salas

para mantener actualizada la información del estudio.

**R.G.03. Gestión de reservas**

Como cliente,

quiero realizar y consultar reservas

para organizar el uso del estudio.

**R.G.04. Gestión de instrumentos**

Como gestor,

quiero gestionar los instrumentos

para mantener actualizado el catálogo del estudio.

**R.G.05. Gestión de pagos**

Como gestor,

quiero gestionar los pagos

para llevar el control de los importes abonados.

**R.G.06. Gestión de cancelaciones**

Como cliente,

quiero cancelar mis reservas cuando todavía esté dentro del plazo permitido

para comunicar que no voy a utilizar la sala.

### 3.2. Usuarios del sistema

* Cliente: realiza reservas y puede incluir instrumentos en ellas.
* Gestor: administra la información de salas e instrumentos y supervisa las reservas.

## 4. Catálogo de requisitos

### 4.1. Requisitos funcionales

**R.F.01.01. Creación de usuario**

Como usuario,

quiero crear una cuenta

para acceder al sistema.

**Prueba de aceptación**

* La cuenta guarda email, contraseña y teléfono.
* El usuario se registra como Cliente o Gestor.

**R.F.01.02. Listado de usuarios**

Como gestor,

quiero obtener el listado de usuarios

para organizar las cuentas del sistema.

**Prueba de aceptación**

* El listado muestra los usuarios y su tipo: Cliente o Gestor.

**R.F.01.03. Edición de usuario**

Como usuario,

quiero editar mis datos

para mantenerlos actualizados.

**Prueba de aceptación**

* Se pueden modificar los datos disponibles de la cuenta.
* Los cambios aparecen en el listado.

**R.F.01.04. Borrado de usuario**

Como gestor,

quiero borrar cuentas que ya no deban estar en el sistema,

para mantener actualizado el registro de usuarios.

**Prueba de aceptación**

* Se puede borrar una cuenta que no esté asociada a reservas ni salas.
* No se puede borrar una cuenta que tenga reservas o salas asociadas.

**R.F.02.01. Creación de sala**

Como gestor,

quiero crear salas

para incluirlas en el sistema.

**Prueba de aceptación**

* La sala guarda nombre, capacidad y precio por hora.

**R.F.02.02. Listado de salas**

Como gestor,

quiero obtener el listado de salas

para organizar las reservas.

**Prueba de aceptación**

* El listado muestra nombre, capacidad y precio por hora de cada sala.

**R.F.02.03. Edición de sala**

Como gestor,

quiero editar los datos de una sala

para mantenerlos actualizados.

**Prueba de aceptación**

* Se pueden modificar el nombre, la capacidad y el precio por hora.
* Los cambios aparecen en el listado.

**R.F.02.04. Borrado de sala**

Como gestor,

quiero borrar salas que ya no se utilicen,

para mantener actualizado el catálogo de salas.

**Prueba de aceptación**

* Se puede borrar una sala que no esté asociada a reservas.
* No se puede borrar una sala que tenga reservas asociadas.

**R.F.03.01. Creación de reserva**

Como cliente,

quiero crear una reserva

para utilizar una sala durante un periodo determinado.

**Prueba de aceptación**

* La reserva guarda el cliente, la sala, la fecha y hora de inicio, la fecha y hora de fin y el número de personas.
* El número de personas no supera la capacidad de la sala. Se aplica R.N.02.
* La sala no tiene otra reserva cuyo horario se solape. Se aplica R.N.01.
* El PrecioSala se calcula como la duración de la reserva en horas multiplicada por el precio por hora de la sala: PrecioSala = Duración × Sala.PrecioHora.
* El precio total (/precioTotal) se calcula como PrecioSala + SUM(precioLineaAlquiler).

**R.F.03.02. Listado de reservas**

Como cliente,

quiero obtener el listado de mis reservas

para organizar el uso del estudio.

**Prueba de aceptación**

* El listado muestra las reservas asociadas al cliente.
* Cada reserva muestra sala, periodo, número de personas, estado y precio total.

**R.F.03.03. Edición de reserva**

Como cliente,

quiero editar los datos de una reserva

para corregirlos o actualizarlos.

**Prueba de aceptación**

* Se pueden modificar los datos de la reserva siempre que no esté cancelada (R.N.03).
* Tras la edición se siguen cumpliendo R.N.01 y R.N.02.

**R.F.03.04. Borrado de reserva**

Como cliente,

quiero borrar una reserva que ya no necesite,

para eliminarla de mis reservas.

**Prueba de aceptación**

* La reserva se puede borrar si faltan al menos 24 horas para su inicio. Se aplica R.N.04.
* No se puede borrar una reserva durante las últimas 24 horas antes de su inicio. Se aplica R.N.04.
* Al borrar la reserva, también se borran las líneas de alquiler y el pago asociados.
* Si la reserva está en estado Cancelado, debe tener registrada su fecha y hora de cancelación. Si no está cancelada, ese dato debe quedar vacío.

**R.F.04.01. Creación de instrumento**

Como gestor,

quiero crear instrumentos

para añadirlos al catálogo.

**Prueba de aceptación**

* El instrumento guarda nombre, categoría y precio de alquiler (precioInstrumento).

**R.F.04.02. Listado de instrumentos**

Como gestor,

quiero obtener el listado de instrumentos

para organizar el catálogo.

**Prueba de aceptación**

* El listado muestra nombre, categoría y precio de alquiler (precioInstrumento).

**R.F.04.03. Edición de instrumento**

Como gestor,

quiero editar los datos de un instrumento

para mantenerlos actualizados.

**Prueba de aceptación**

* Se pueden modificar nombre, categoría y precio de alquiler (precioInstrumento).
* Los cambios aparecen en el listado.

**R.F.04.04. Borrado de instrumento**

Como gestor,

quiero borrar instrumentos que ya no formen parte del catálogo,

para mantener actualizado el catálogo de instrumentos.

**Prueba de aceptación**

* Se puede borrar un instrumento que no esté asociado a líneas de alquiler.
* No se puede borrar un instrumento que aparezca en líneas de alquiler.

**R.F.05.01. Listado de pagos**

Como gestor,

quiero obtener el listado de pagos

para llevar el control de los importes abonados.

**Prueba de aceptación**

* El listado muestra la fecha, la reserva asociada y el importe abonado correspondiente a Reserva./precioTotal.

**R.F.05.02. Realización de pago**

Como gestor,

quiero registrar un pago

para dejar constancia del abono de una reserva.

**Prueba de aceptación**

* El pago guarda fecha y queda asociado a una única reserva cuyo importe es Reserva./precioTotal.

**R.F.05.03. Edición de pago**

Como gestor,

quiero editar un pago

para corregir sus datos.

**Prueba de aceptación**

* Se pueden modificar la fecha del pago.
* Los cambios aparecen en el listado.

**R.F.05.04. Borrado de pago**

Como gestor,

quiero borrar un pago registrado por error,

para corregir la información de los pagos.

**Prueba de aceptación**

* El pago deja de aparecer en el listado.
* La reserva asociada se mantiene.

**R.F.06.01. Listado de cancelaciones**

Como gestor,

quiero obtener el listado de reservas canceladas

para organizar su seguimiento.

**Prueba de aceptación**

* El listado incluye las reservas con estado Cancelado y su fecha y hora de cancelación.

**R.F.06.02. Realización de cancelación**

Como cliente,

quiero cancelar una reserva

para comunicar que no voy a utilizar la sala.

**Prueba de aceptación**

* La cancelación se acepta si faltan al menos 24 horas para el inicio de la reserva. Se aplica R.N.04.
* Si faltan menos de 24 horas, el sistema rechaza la cancelación y la reserva mantiene su estado. Se aplica R.N.04.
* Cuando se acepta la cancelación, la reserva pasa al estado Cancelado y se registra la fecha y hora de cancelación. Se aplica R.N.03.

**R.F.06.03. Edición de cancelación**

Como gestor,

quiero corregir la fecha y hora de una cancelación registrada,

para mantener correcta la información de la reserva cancelada.

**Prueba de aceptación**

* Se puede corregir la fecha y hora de cancelación si la corrección respeta el plazo de 24 horas antes del inicio. Se aplica R.N.04.
* Si la fecha y hora corregidas dejan menos de 24 horas antes del inicio, el sistema rechaza el cambio. Se aplica R.N.04.
* La reserva conserva el estado Cancelado y no vuelve a Pendiente ni a Confirmado. Se aplica R.N.03.

**R.F.06.04. Realización de cancelación por el Gestor**

Como gestor,

quiero registrar una cancelación comunicada por un cliente

para mantener actualizada la reserva.

**Prueba de aceptación**

* La cancelación se registra si faltan al menos 24 horas para el inicio de la reserva. Se aplica R.N.04.
* Si faltan menos de 24 horas, el sistema rechaza la cancelación y la reserva mantiene su estado. Se aplica R.N.04.
* Cuando se acepta la cancelación, la reserva pasa al estado Cancelado y se registra la fecha y hora de cancelación. Se aplica R.N.03.

#### 4.1.1. Requisitos de información

**R.I.01. Información de usuarios**

Como administrador del sistema,

quiero almacenar los atributos Email, Contraseña y Teléfono sobre Usuario, y Nombre para Cliente,

para mantener la información de las cuentas y sus asociaciones.

* Un Usuario es Cliente o Gestor. Cada usuario debe pertenecer a uno de esos tipos, pero no a los dos.
* Un Gestor gestiona una o varias salas. Cada sala está gestionada por un Gestor.
* Un Cliente realiza reservas. Cada reserva la realiza un solo Cliente y un Cliente puede realizar varias reservas.

**Prueba de aceptación**

* El sistema muestra el email, el teléfono y el tipo de cada usuario.
* Para Cliente muestra además el nombre.

**R.I.02. Información de salas**

Como administrador del sistema,

quiero almacenar los atributos Nombre, Capacidad y PrecioHora sobre Sala,

para mantener la información necesaria para asignar salas a las reservas.

* Cada Sala está asociada a un Gestor que la gestiona. Un Gestor puede gestionar varias salas.
* Cada Reserva tiene asignada una Sala. Una Sala puede estar asociada a varias reservas realizadas en distintos horarios, siempre que no se solapen.

**Prueba de aceptación**

* El sistema muestra un listado de salas con el nombre, la capacidad, el precio por hora y el Gestor responsable.

**R.I.03. Información de reservas**

Como administrador del sistema,

quiero almacenar los atributos FechaInicio, FechaFin, NúmeroPersonas, /estado (EstadoReserva), PrecioSala, /precioTotal, FechaHoraCancelación [0..1] y FechaConfirmación [0..1] sobre Reserva,

para disponer de la información necesaria para organizar y controlar las reservas.

* Cada Reserva la realiza un solo Cliente. Un Cliente puede realizar varias reservas.
* Cada Reserva tiene asignada una sola Sala. Una Sala puede tener varias reservas en distintos horarios, siempre que no se solapen.
* Cada Reserva puede tener asociado un Pago (0..1), y cada Pago corresponde a una sola Reserva (1).
* Una Reserva puede incluir varias líneas de alquiler. Cada LíneaAlquiler corresponde a una sola Reserva.

**Prueba de aceptación**

* El sistema muestra las reservas con el Cliente, la Sala, el periodo, el número de personas, el estado y los importes.
* El sistema muestra la fecha y hora de cancelación cuando la reserva está cancelada y la fecha de confirmación cuando está confirmada.
* EstadoReserva utiliza los valores Pendiente, Confirmado y Cancelado.

**R.I.04. Información de instrumentos**

Como administrador del sistema,

quiero almacenar los atributos Nombre, Categoría y PrecioInstrumento sobre Instrumento,

para mantener la información de los instrumentos que pueden incluirse en las reservas.

* Un Instrumento puede aparecer en varias líneas de alquiler. Cada LíneaAlquiler corresponde a un solo Instrumento.

**Prueba de aceptación**

* El sistema muestra un listado de instrumentos con el nombre, la categoría y el precio de alquiler.

**R.I.05. Información de líneas de alquiler**

Como administrador del sistema,

quiero almacenar los atributos Cantidad y PrecioLineaAlquiler sobre LíneaAlquiler,

para conocer cuántas unidades de cada instrumento incluye una reserva y su importe.

* Cada LíneaAlquiler corresponde a una sola Reserva. Una Reserva puede tener varias líneas de alquiler.
* Cada LíneaAlquiler corresponde a un solo Instrumento. Un Instrumento puede aparecer en varias líneas de alquiler.

**Prueba de aceptación**

* El sistema muestra, para cada reserva, los instrumentos incluidos, la cantidad de cada uno y su importe.

**R.I.06. Información de pagos**

Como administrador del sistema,

quiero almacenar el atributo Fecha sobre Pago, cuyo importe equivale a Reserva./precioTotal,

para mantener la información económica asociada a las reservas.

* Cada Pago está asociado a una sola Reserva (1), y cada Reserva genera cero o un Pago (0..1).

**Prueba de aceptación**

* El sistema muestra un listado de pagos con la fecha, la reserva asociada y el importe abonado (Reserva./precioTotal).

#### 4.1.2. Reglas de negocio

**R.N.01. Sin solapamiento de salas**

Una misma sala no puede estar asignada a dos reservas cuyos periodos de uso se solapen.

**R.N.02. Límite de capacidad de la sala**

El número de personas de una reserva no puede superar la capacidad de la sala asignada.

**R.N.03. Reserva cancelada no reactivable**

Una reserva cuyo estado sea Cancelado no puede volver a los estados Pendiente ni Confirmado.

**R.N.04. Penalización por cancelación**

Una reserva solo puede cancelarse si faltan al menos 24 horas para su inicio. Si faltan menos de 24 horas, el sistema rechaza la cancelación y la reserva no cambia de estado. El borrado de una reserva tampoco se permite durante ese plazo.

### 4.2. Mapa de historias de usuario (opcional)

### 4.3. Requisitos no funcionales (opcional)

**R.N.F.01.1. Protección de cuentas**

Como administrador del sistema,

quiero que las contraseñas se guarden mediante un método seguro y que el acceso dependa del tipo de usuario,

para proteger las cuentas y evitar accesos no autorizados.

**R.N.F.02.1. Facilidad de uso de la gestión de salas**

Como gestor,

quiero que los formularios de salas tengan campos y mensajes claros,

para poder mantener la información de las salas fácilmente y reducir errores al introducir datos.

**R.N.F.03.1. Rendimiento de las reservas**

Como cliente,

quiero que las operaciones de consulta y creación de reservas respondan en menos de dos segundos cuando haya hasta 50 usuarios conectados a la vez,

para poder organizar mi reserva sin esperas largas.

**R.N.F.04.1. Integridad de la información de instrumentos**

Como gestor,

quiero que los cambios en la información de los instrumentos se guarden de forma consistente, incluso si varios gestores trabajan a la vez,

para evitar que se pierdan o sobrescriban datos.

**R.N.F.05.1. Confidencialidad de los pagos**

Como cliente,

quiero que la información de mis pagos se transmita de forma segura y solo puedan verla los usuarios autorizados,

para proteger mis datos económicos.

**R.N.F.06.1. Fiabilidad de las cancelaciones**

Como gestor,

quiero que el sistema registre de forma fiable la fecha y la hora de cada cancelación,

para comprobar si se cumple el plazo mínimo de 24 horas antes de aceptar o rechazarla.
-- fin entregable 1 --

## 5. Modelo conceptual

### 5.1. Diagramas de clases UML
![Diagrama de Clases Conceptual](https://www.plantuml.com/plantuml/svg/VLFDRjim3BxhAOXSrcPDrf-UWXrQ5Fifi0L5ifw6OM1jnj4gKvaa5skxFTIUOIysohPgfGjs42oQ7p-I7yKp7z25fZRAtshUeCCQ2eFUduVWz4qJwBAmlDGF18SPn6YcSByXi2wihLB4JGrlXAkq2_BaxX0U5S0LSQc90ydzml9AkreGqK0koCJxBwNQV73j6tJQjd5KepRobTJ1eQS_lr6iG8PMbhEOT-I3TRrnOTfKBG7R-iRH05oYmTmXrBZ1GfTOodtZgD3slNKuHEHjhAXOuoLh0INhhUR8zlMAdBUCSdz5RVkpRHcYewF_P0EQfsIneCGL4_U2Y8VXy-5qUlGbUPDkcMkeyWehEvGu_Bza7rnJ4mVxlEr0bNKQdoh9e4Fy1ys4v-Pxemsvbg503bjoRK5YP1hWwv-JIPfC_YyDIB4D19RZ8xg56JmMjjuO2dW0fVRV6WueR1q1Z8v68A6ZyQYRuQnbrb7odYw7fA7Dv8P6Fw2AGRiHImBqkXAYz2_1eiQZJjgOZibbc76YoZKM7BPAeDhhaGUvVn-cKzWMJBs0kGteeIJ0RjLiD9o-mzBwJYH3gm1s1SDZ6e_JEnkFnPmCcpG3hu5-Q1zevxEAwBI42SxsVn5ml-LDiObisEvdNAovQXXZPmPz5-oLW24sfRhMdAxM__IMhqfiCDyMU0dBwuzxEnxV_i2TgxgWodItELLMWhh4eyLy8kCLps9-fEJ4sQGY1iXn3pbMSY94QiZz9xt_HCdPJN7QGqwLd1no9lKsjVaB)


### 5.2. Escenarios de prueba
![Diagrama de Clases Conceptual](
https://www.plantuml.com/plantuml/svg/ZLJDRjH03BxdAKQv01AxJ0BRdqf8MrMqL2fInNAlt8cxQvZCR3qJK8ju88weDwxxOiIpIPjiBvnY-_jiV_RCP1uYS6ngcuLlvDR0K2j__HLDF8wHwRg9U6wyMz0zAZtWM78OxzQeFCULpx9jZigN6ABdGXsfisJb2a9dgf-PKbW3MVLUvL3LvEOjq5JafyRNUOksdI93mCqV4CuAmkfg3I7yy5nT5SA8QF76Eo_mdjP5KPHbcMU_dXGOI-WYYeIJhIaQUdiimaB3C5-A-ryIocSI3WyF3Wxsz_S5SBw-PfJmXTHLPvk76kz7uW9O46KBi22oaY6Q1iafT6msVqCaqrf95Qp1K0LLIzXh_JMZ8V_HiuWizLJhOHV6WFmzDVgSpDIhjrEx6pGhE7TaACrHwd9lKfIJGgj27scTzvHJShjusU7kwX8vU2SIthN-6mmHAYbtujqDSTqw4jvg_U8ZoCvdCn7RJo2pIhfCqBUKgKx06RJGCgIzQwpjqRwsG4Db-gtIXqV5RBJkDIozRE6o_QOLYF4q__FyKe_ooON8JOqkfZBdJwvK6_exPtYAha9MYyWGlO4GaRV7677fcLBdiuOYC8FwO3U_JMGoa3ykPb2wvHQpdHEMvmV7zhOXYopIBeO14JUE97a6NEpkKF7OQ4mRj7gXFb6eGLKKqe_0qER1gJk5peB1e6uRL6XR69OCmaDbB0GCMVVS9vDqkxjV0Na7MVS81UelernHi7GFcP37o08L15gsYLrCu7I4KjCX3u71QGWEQIJ8NdQCrqFybPfEnmlAvkYgfhR_0000)

## 6. Matrices de trazabilidad

- Matriz de trazabilidad entre los elementos del modelo conceptual y los requisitos.


|           | Usuario    | Cliente     | Gestor        | Sala       | Reserva   | Pago       | Instrumento | LineaAlquiler |
|:----------|:-----------|:------------|:--------------|:-----------|:----------|:-----------|:------------|:--------------|
| RI-1      | X          | X           | X            | X           |           |            |             |               |
| RI-2      |            |             | X            | X           | X         |            |             |               |
| RI-3      |            | X           |              | X           | X         | X          |             | X             |
| RI-4      |            |             |              |             |           |            | X           | X             |  
| RI-5      |            |             |              |             | X         |            | X           | X             |
| RI-6      |            |             |              |             | X         | X          |             |               |
| RF-1.01   | X          | X           | X            |             |           |            |             |               |
| RF-1.02   | X          | X           | X            |             |           |            |             |               |
| RF-1.03   | X          | X           | X            |             |           |            |             |               |
| RF-1.04   | X          | X           | X            |             | X         |            |             |               |
| RF-2.01   |            |             | X            | X           |           |            |             |               | 
| RF-2.02   |            |             | X            | X           |           |            |             |               |      
| RF-2.03   |            |             | X            | X           |           |            |             |               |
| RF-2.04   |            |             | X            | X           | X         |            |             |               |
| RF-3.01   |            | X           |              | X           | X         |            | X           | X             |
| RF-3.02   |            | X           |              | X           | X         |            |             |               |
| RF-3.03   |            | X           |              | X           | X         |            | X           | X             |
| RF-3.04   |            | X           |              |             | X         |            | X           | X             |
| RF-4.01   |            |             | X            |             |           |            | X           |               |
| RF-4.02   |            |             | X            |             |           |            | X           |               | 
| RF-4.03   |            |             | X            |             |           |            | X           |               |
| RF-4.04   |            |             | X            |             |           |            | X           | X             | 
| RF-5.01   |            |             | X            |             | X         | X          |             |               | 
| RF-5.02   |            |             | X            |             | X         | X          |             |               |
| RF-5.03   |            |             | X            |             |           | X          |             |               |
| RF-5.04   |            |             | X            |             | X         | X          |             |               |
| RF-6.01   |            |             | X            |             | X         |            |             |               |
| RF-6.02   |            | X           |              |             | X         |            |             |               |
| RF-6.03   |            |             | X            |             | X         |            |             |               |
| RF-6.04   |            | X           | X            |             | X         |            |             |               |
| RN-1      |            |             |              | X           | X         |            |             |               |
| RN-2      |            |             |              | X           | X         |            |             |               |
| RN-3      |            |             |              |             | X         |            |             |               |
| RN-4      |            | X           | X            |             | X         |            |             |               |

-- fin entregable 2 --

## 7. Modelo relacional en 3FN

- Relaciones obtenidas al aplicar la transformación del modelo conceptual.
El modelo conceptual anterior se ha transformado en el siguiente modelo relacional normalizado en Tercera Forma Normal (3FN):

* **Usuarios**(!id, email, contraseña, telefono)
* **Gestores**(!@usuarioId)
* **Clientes**(!@usuarioId, nombre)
* **Salas**(!id, nombre, capacidad, precioHora, @gestorId)
* **Reservas**(!id, fechaInicio, fechaFin, n_Persona, precioSala, fechaHoraCancelacion, fechaConfirmacion, @clienteId, @salaId)
* **Pagos**(!id, fecha, #(@reservaId))
* **Instrumentos**(!id, nombre, categoria, precioInstrumento)
* **LineasAlquiler**(!id, cantidad, precioLineaAlquiler, #(@reservaId, @instrumentoId))

> **Nota sobre notación y atributos derivados:**
> * `!` indica Clave Primaria (PK), `@` indica Clave Ajena (FK) y `#(...)` indica Clave Alternativa / restricción `UNIQUE` (AK).
> * Los atributos derivados `/estado` y `/precioTotal` de `Reserva` no se almacenan como columnas físicas para evitar redundancia y mantener la 3FN; se calculan dinámicamente mediante funciones SQL a partir de `fechaHoraCancelacion`, `fechaConfirmacion`, `precioSala` y la suma de `precioLineaAlquiler` de sus líneas asociadas.

### 7.1.  Justificación de la estrategia de transformación de jerarquías
En el modelo conceptual existe una jerarquía `{completa, disjunta}` donde `Usuario` es la superclase y `Gestor` y `Cliente` son sus subclases.

Para pasarla al modelo relacional se ha elegido **crear una tabla para la superclase (`Usuarios`) y una tabla para cada subclase (`Gestores` y `Clientes`)** por tres razones:

1. **Evitar errores en las relaciones:** `Gestor` solo se relaciona con `Salas` y `Cliente` solo con `Reservas`. Al tener tablas separadas, `Salas` apunta únicamente a `Gestores` y `Reservas` únicamente a `Clientes`, impidiendo que un cliente gestione una sala o un gestor realice una reserva.
2. **No dejar campos vacíos (`NULL`):** Como solo `Cliente` tiene el atributo `nombre`, si hubiéramos juntado todo en una única tabla `Usuarios`, ese campo quedaría siempre `NULL` en los gestores.
3. **No duplicar datos comunes:** Al mantener `Usuarios` con `email`, `contraseña` y `telefono`, ambas subclases heredan esos datos mediante su clave primaria/ajena (`!@usuarioId`) sin repetir columnas.


### 8. Matriz de trazabilidad MC/SQL (opcional):

A continuación se muestra la matriz de trazabilidad entre los elementos del Modelo Conceptual (entidades, asociaciones y reglas de negocio) y los elementos implementados en SQL (tablas, triggers, funciones y *constraints* declarativas definidas en el `CREATE TABLE`):

| SQL \ MC | Usuario | Gestor | Cliente | Sala | Reserva | Pago | Instrumento | LineaAlquiler | RN-01 | RN-02 | RN-03 | RN-04 |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Tabla `Usuarios`** | X | | | | | | | | | | | |
| **Tabla `Gestores`** | X | X | | | | | | | | | | |
| **Tabla `Clientes`** | X | | X | | | | | | | | | |
| **Tabla `Salas`** | | X | | X | | | | | | | | |
| **Tabla `Reservas`** | | | X | X | X | | | | | | | |
| **Tabla `Pagos`** | | | | | X | X | | | | | | |
| **Tabla `Instrumentos`** | | | | | | | X | | | | | |
| **Tabla `LineasAlquiler`** | | | | | X | | X | X | | | | |
| **Trigger `rn01_sin_solapamiento`** | | | | X | X | | | | X | | | |
| **Trigger `rn02_limite_capacidad`** | | | | X | X | | | | | X | | |
| **Trigger `rn03_rn04_actualizar_reserva`** | | | | | X | | | | | | X | X |
| **Trigger `rn04_borrar_reserva`** | | | | | X | | | | | | | X |
| **Función `estado_reserva`** | | | | | X | | | | | | | |
| **Función `precio_total_reserva`** | | | | | X | | | X | | | | |
| **UNIQUE `Usuarios(email)`** | X | | | | | | | | | | | |
| **UNIQUE `Pagos(reservaId)`** | | | | | X | X | | | | | | |
| **UNIQUE `LineasAlquiler(reservaId, instrumentoId)`** | | | | | X | | X | X | | | | |
| **CHECK `Salas(capacidad > 0)`** | | | | X | | | | | | | | |
| **CHECK `Salas(precioHora >= 0)`** | | | | X | | | | | | | | |
| **CHECK `Reservas(n_Persona > 0)`** | | | | | X | | | | | | | |
| **CHECK `Reservas(precioSala >= 0)`** | | | | | X | | | | | | | |
| **CHECK `Reservas(fechaFin > fechaInicio)`** | | | | | X | | | | | | | |
| **CHECK `Reservas(estado excluyente)`** | | | | | X | | | | | | | |
| **CHECK `Instrumentos(precioInstrumento >= 0)`** | | | | | | | X | | | | | |
| **CHECK `LineasAlquiler(cantidad > 0)`** | | | | | | | | X | | | | |
| **CHECK `LineasAlquiler(precioLineaAlquiler >= 0)`** | | | | | | | | X | | | | |

### Scripts SQL del proyecto

Los scripts ejecutables en MariaDB / MySQL (HeidiSQL) se encuentran en la raíz del repositorio en orden de ejecución:

1. [`1.creacionTablas.sql`](./1.creacionTablas.sql): Creación de tablas y restricciones declarativas (`PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE` y `CHECK`).
2. [`2.triggersFunciones.sql`](./2.triggersFunciones.sql): Funciones para atributos derivados (`/estado`, `/precioTotal`) y *triggers* para las reglas de negocio (`R.N.01` – `R.N.04`).
3. [`3.pobladoDatos.sql`](./3.pobladoDatos.sql): Inserción de datos correspondientes al escenario de prueba (Sección 5.2) y consulta de verificación.

-- fin entregable 3 --

## Referencias


