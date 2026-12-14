# 1. Propósito

Esta constitución establece los principios, estándares de calidad, criterios arquitectónicos y restricciones fundamentales que deben respetarse durante el desarrollo y mantenimiento de este proyecto.

Su objetivo es garantizar que las decisiones técnicas y las implementaciones mantengan una dirección coherente, independientemente de quién participe en el desarrollo, ya sea una persona o un agente de inteligencia artificial.

Sus principios deben aplicarse durante todo el ciclo de vida del software: análisis, diseño, planificación, implementación, pruebas y mantenimiento.

Esta constitución define qué principios deben respetarse y qué restricciones deben cumplirse. No sustituye las especificaciones funcionales ni las instrucciones operativas del proyecto.

El dominio funcional de referencia se describe en `PROJECT.md`: gestión de gastos, gestión de ingresos y balance mensual derivado de ambos, con información financiera privada por usuario. Esta constitución no redefine ese dominio; establece los límites dentro de los cuales debe implementarse.

Las funcionalidades pueden evolucionar y las soluciones técnicas pueden variar, pero siempre dentro de los límites establecidos por esta constitución.

# 2. Principios fundamentales

Todo desarrollo realizado en este proyecto debe respetar los siguientes principios.

## 2.1 Simplicidad

- Priorizar soluciones simples, claras y comprensibles.
- Evitar complejidad innecesaria y abstracciones prematuras.
- No introducir patrones arquitectónicos sin una necesidad justificada.
- Preferir soluciones mantenibles frente a soluciones excesivamente sofisticadas.
- Evitar sobreingeniería.
- No introducir capas, interfaces o intermediarios que no aporten valor real.

## 2.2 Mantenibilidad

- El código debe ser comprensible y fácil de modificar.
- Mantener responsabilidades claramente delimitadas.
- Evitar duplicación innecesaria.
- Favorecer la reutilización cuando aporte valor real.
- Mantener una organización coherente y predecible.
- Evitar dependencias y acoplamientos innecesarios.
- Facilitar la localización y comprensión de la lógica de negocio.

## 2.3 Consistencia

- Respetar las convenciones establecidas en el proyecto.
- Mantener criterios uniformes de implementación.
- Evitar introducir soluciones alternativas cuando ya existe una solución consolidada.
- Mantener coherencia entre arquitectura, código, documentación y pruebas.
- Evitar que funcionalidades equivalentes tengan comportamientos o estructuras diferentes sin justificación.

## 2.4 Calidad

- El código debe ser correcto, legible y verificable.
- Las implementaciones deben cubrir los requisitos acordados.
- Los errores deben gestionarse de forma controlada.
- No deben introducirse regresiones conocidas.
- La calidad no debe sacrificarse para acelerar entregas.
- Las implementaciones deben ser verificables mediante pruebas y mecanismos de validación adecuados.

## 2.5 Evolución

- Las soluciones deben permitir la evolución del proyecto.
- Evitar decisiones que generen limitaciones innecesarias.
- Priorizar cambios incrementales y controlados.
- Considerar las consecuencias a medio y largo plazo de las decisiones técnicas.
- Evitar que una necesidad particular condicione innecesariamente toda la arquitectura.

## 2.6 Propiedad y privacidad de los datos

- Los datos financieros pertenecen al usuario que los registra y deben gestionarse dentro de ese límite.
- Cualquier decisión de diseño que permita cruzar ese límite debe considerarse una vulnerabilidad, no una simplificación aceptable.
- Esta constitución establece el principio general; las reglas operativas concretas se definirán en la especificación funcional correspondiente.

# 3. Principios arquitectónicos

La arquitectura del proyecto debe mantener una estructura coherente, responsabilidades bien definidas y dependencias controladas.

## 3.1 Reglas generales

- Respetar la arquitectura establecida.
- Mantener una separación adecuada de responsabilidades.
- Evitar acoplamientos innecesarios entre componentes.
- Mantener límites claros entre módulos y capas.
- Evitar dependencias circulares.
- No introducir patrones o estilos arquitectónicos sin justificación.
- Evitar modificar la arquitectura global para resolver problemas locales cuando existan alternativas razonables.
- No permitir que una solución particular justifique el incumplimiento de las reglas arquitectónicas.
- Priorizar la cohesión interna de los módulos y reducir sus dependencias externas.

## 3.2 Arquitectura del proyecto

### 3.2.1 Estilo arquitectónico

El proyecto seguirá las convenciones de una API REST y utilizará una arquitectura monolítica modular organizada por contextos funcionales.

La arquitectura interna será una arquitectura por capas:

**Controller → Service → Repository → Base de datos**

Cada contexto funcional constituirá un módulo independiente dentro de la aplicación.

Contextos funcionales del proyecto:

- Usuarios.
- Autenticación, como contexto de soporte para identificar al usuario.
- Gastos.
- Ingresos.
- Balance mensual, calculado a partir de ingresos y gastos.

El balance mensual se deriva de la información almacenada en ingresos y gastos. No se introducirá como entidad de persistencia independiente sin una decisión arquitectónica aprobada.

Los módulos deberán mantener responsabilidades delimitadas y evitar dependencias innecesarias entre ellos.

Se aplicarán los principios SOLID en la medida en que aporten valor real a esta arquitectura.

No se exige adoptar arquitectura hexagonal, arquitectura limpia ni otros estilos alternativos.

La inversión de dependencias se aplicará cuando exista una necesidad concreta, sin introducir interfaces o abstracciones artificiales por obligación.

### 3.2.2 Controller

El Controller será el punto de entrada de las peticiones HTTP.

Sus responsabilidades serán:

- Recibir las peticiones del cliente.
- Definir los endpoints correspondientes.
- Validar y transformar las entradas mediante los mecanismos establecidos en el proyecto.
- Utilizar los DTO de entrada correspondientes.
- Delegar la ejecución en el Service.
- Gestionar la respuesta HTTP.
- Apoyarse en el filtro global de excepciones para las respuestas de error, en lugar de repetir lógica genérica de captura.
- Exponer los contratos correspondientes para la documentación de la API.

El Controller no deberá contener lógica de negocio.

No deberá acceder directamente a los Repositories ni interactuar directamente con las entidades de persistencia para ejecutar operaciones de negocio.

Su responsabilidad principal será coordinar la comunicación entre el cliente y la lógica de aplicación.

### 3.2.3 Service

El Service será el responsable de gestionar la lógica de negocio de cada contexto.

Sus responsabilidades serán:

- Procesar los casos de uso.
- Aplicar las reglas de negocio.
- Coordinar las operaciones necesarias.
- Comunicarse con los Repositories para acceder a la persistencia.
- Gestionar las condiciones y validaciones propias del negocio.
- Coordinar otros componentes cuando sea necesario.
- Transformar los datos obtenidos mediante los Mappers correspondientes cuando se requiera generar modelos de respuesta.

El Service no deberá delegar la lógica de negocio en el Repository.

Tampoco deberá depender innecesariamente de los Controllers ni de los objetos específicos de transporte HTTP.

La lógica de negocio debe mantenerse independiente de los detalles de presentación de la API.

### 3.2.4 Repository

El Repository será responsable de interactuar con la base de datos.

Sus responsabilidades serán:

- Consultar información.
- Insertar registros.
- Modificar registros.
- Eliminar registros cuando corresponda.
- Ejecutar consultas específicas.
- Gestionar las operaciones de persistencia utilizando TypeORM.
- Trabajar con las entidades de persistencia correspondientes.

El Repository no deberá contener lógica de negocio propia del Service.

Sus métodos deberán responder a necesidades de persistencia concretas y mantener responsabilidades claramente delimitadas.

No se permitirá que los Controllers accedan directamente a los Repositories para saltarse la lógica de negocio.

### 3.2.5 Entidades

Las entidades representan la estructura de persistencia de la aplicación y se corresponden con las tablas de la base de datos.

Se implementarán mediante TypeORM.

Deberán contener:

- Columnas.
- Tipos de datos.
- Claves primarias.
- Relaciones.
- Restricciones de persistencia.
- Configuración necesaria para representar correctamente la estructura de almacenamiento.

Las entidades no deberán utilizarse directamente como contratos públicos de respuesta de la API.

No se expondrán al cliente entidades completas de TypeORM, evitando filtrar información interna, relaciones o propiedades que no formen parte del contrato de respuesta.

### 3.2.6 DTO y modelos de respuesta

Los DTO permiten establecer contratos claros para la transmisión de información.

Se distinguirán los siguientes conceptos:

- **DTO de entrada:** representa los datos recibidos desde el cliente.
- **DTO interno:** representa estructuras de datos utilizadas para transmitir información entre componentes cuando sea necesario.
- **DTO de respuesta o View Model:** representa la información que se devuelve al cliente.

Los DTO de entrada deberán validarse mediante los mecanismos establecidos en el proyecto.

Los DTO de respuesta deberán contener exclusivamente la información necesaria para el consumidor de la API.

Las entidades de TypeORM y los DTO de respuesta deberán mantenerse separados.

No se deberán crear DTO redundantes para cada método o capa cuando no exista una necesidad real. La separación debe garantizar contratos claros sin introducir complejidad innecesaria.

### 3.2.7 Mappers

Los Mappers serán responsables de transformar estructuras de datos entre diferentes modelos cuando sea necesario.

Se implementarán manualmente, mediante funciones o clases pequeñas que conviertan entidades de TypeORM en View Models o DTO de respuesta. No se incorporarán librerías externas de mapeo sin una decisión aprobada.

Su utilización principal será transformar los datos obtenidos de persistencia en los modelos de respuesta que utilizará el cliente.

Deberán:

- Mantener una responsabilidad de transformación claramente definida.
- Evitar introducir lógica de negocio.
- Evitar ejecutar consultas a la base de datos.
- Evitar responsabilidades propias de los Controllers o Repositories.
- Mantener transformaciones predecibles y coherentes.

Los Mappers no deberán utilizarse cuando una transformación sencilla pueda realizarse de manera clara sin introducir una abstracción innecesaria.

### 3.2.8 Reglas de comunicación entre capas

La comunicación deberá respetar el flujo de la arquitectura.

Reglas fundamentales:

- El Controller se comunica con el Service.
- El Service se comunica con el Repository.
- El Repository interactúa con la persistencia.
- El Service utiliza los Mappers cuando necesita transformar los resultados.
- Los Controllers no acceden directamente a los Repositories.
- Los Repositories no deben convertirse en responsables de la lógica de negocio.
- Las entidades de persistencia no deben convertirse en contratos públicos de la API.

Se evitarán saltos de capas que comprometan la separación de responsabilidades.

Las dependencias deben mantenerse en la dirección establecida y no deben introducirse dependencias circulares.

### 3.2.9 Comunicación entre módulos

Cada módulo debe mantener su propia responsabilidad funcional.

Cuando un módulo necesite utilizar capacidades de otro:

- Deberá utilizar los servicios o interfaces de aplicación que el módulo correspondiente exponga.
- No deberá acceder directamente a los Repositories internos de otro módulo.
- No deberá modificar directamente las entidades o estructuras internas de otro contexto.
- No deberá duplicar lógica que ya pertenezca a otro módulo.
- Deberá evitar dependencias circulares.

La comunicación entre módulos debe ser explícita y responder a una necesidad funcional real.

No se exige crear servicios o abstracciones adicionales cuando no exista una necesidad de comunicación entre contextos.

La organización modular no implica necesariamente que cada módulo tenga que ser completamente independiente, pero sí que sus responsabilidades y puntos de comunicación estén delimitados.

## 3.3 Base de datos y persistencia

Se utilizará MySQL como sistema gestor de base de datos y TypeORM como herramienta de interacción con la persistencia.

Las entidades se definirán mediante las convenciones de TypeORM y representan el modelo de mapeo del código. No son la fuente de verdad del esquema desplegado.

La estructura de la base de datos deberá mantener trazabilidad de sus modificaciones mediante ficheros SQL fechados, gestionados manualmente.

Los cambios de esquema se conservarán en ficheros independientes con un nombre del tipo `YYYYMMDDHHMMSS_descripcion.sql`, organizados cronológicamente. La ruta de referencia será `database/migrations/`.

Reglas de persistencia:

1. Los cambios estructurales deberán quedar documentados en un nuevo fichero SQL fechado.
2. No se modificarán ficheros SQL que ya hayan sido aplicados en entornos compartidos o de producción. Se creará un nuevo fichero correctivo.
3. Los ficheros SQL deberán ser coherentes con las entidades y la estructura esperada.
4. Las operaciones destructivas deberán revisarse especialmente.
5. No se realizarán modificaciones manuales de esquemas que comprometan la trazabilidad de los ficheros SQL.
6. TypeORM no utilizará `synchronize: true` en ningún entorno. La creación y actualización del esquema se realizará ejecutando los ficheros SQL de forma manual.
7. La ejecución de los ficheros SQL la realizará el responsable humano. Ningún desarrollador o agente la ejecutará contra una base de datos sin autorización explícita.
8. Las migraciones deberán revisarse antes de ejecutarse en entornos con datos reales.
9. Los importes monetarios se modelarán con tipos decimales exactos, no con coma flotante, y se indexarán por usuario y fecha cuando las consultas lo requieran.

La creación o modificación de ficheros SQL no implica autorización para ejecutarlos contra una base de datos.

El acceso al contenido de la base de datos queda sujeto a las restricciones de seguridad y autorización definidas en esta constitución.

## 3.4 Infraestructura

La aplicación y la base de datos se desplegarán mediante contenedores Docker.

Se utilizará Docker Compose para gestionar los servicios correspondientes.

Como configuración arquitectónica inicial:

- La aplicación y la base de datos estarán definidas en la infraestructura Docker Compose del proyecto.
- Los servicios compartirán la red correspondiente cuando necesiten comunicarse.
- Se establecerán las dependencias de arranque necesarias.
- Se mantendrá una configuración coherente y reproducible.
- Se evitará introducir configuraciones de infraestructura innecesarias.

La dependencia de arranque entre contenedores no deberá interpretarse como garantía de que un servicio esté completamente disponible. Cuando sea necesario, se utilizarán mecanismos adecuados de comprobación de disponibilidad.

La configuración de contenedores y servicios deberá respetar las restricciones de seguridad y protección de secretos.

## 3.5 Evolución arquitectónica

Las modificaciones arquitectónicas deben estar justificadas por necesidades reales.

Los cambios que afecten significativamente a:

- La estructura general.
- Las responsabilidades de las capas.
- Los límites entre módulos.
- Las relaciones entre contextos.
- Los patrones arquitectónicos.
- Las tecnologías fundamentales.
- La persistencia.
- Los contratos públicos.

Deben documentarse y contar con aprobación humana previa.

No se permite introducir una arquitectura alternativa por preferencias personales.

Las mejoras arquitectónicas pueden proponerse cuando aporten un beneficio real, pero no se implementarán unilateralmente si modifican las decisiones fundamentales del proyecto.

# 4. Estándares de desarrollo

Todo el código desarrollado debe seguir criterios comunes de calidad.

## 4.1 Código

- Utilizar nombres claros, descriptivos y coherentes.
- Mantener funciones y componentes con responsabilidades concretas.
- Evitar lógica duplicada.
- Evitar funciones excesivamente complejas.
- Evitar código muerto y dependencias sin uso.
- Gestionar correctamente los errores.
- Validar los datos en los puntos adecuados.
- Evitar soluciones temporales que se conviertan en deuda técnica permanente.
- No introducir comentarios redundantes.
- Documentar las decisiones y comportamientos que no sean evidentes.
- Evitar el uso indiscriminado de tipos `any` en TypeScript.
- Aprovechar el sistema de tipos de TypeScript para mejorar la seguridad y claridad del código.
- Mantener una gestión coherente de excepciones y errores.

## 4.2 Convenciones

- Variables, funciones y propiedades: `camelCase`. Clases, interfaces, tipos y enums: `PascalCase`. Constantes de módulo: `UPPER_SNAKE_CASE` cuando aporte claridad.
- Archivos: notación con puntos de NestJS (`*.module.ts`, `*.controller.ts`, `*.service.ts`, `*.repository.ts`, `*.entity.ts`, `*.dto.ts`, `*.mapper.ts`).
- Pruebas: `*.spec.ts` para unitarias y `*.e2e-spec.ts` para pruebas end-to-end, ubicadas junto al código o en `test/` según su naturaleza.
- Organización: un directorio por contexto funcional bajo `src/<contexto>/`, con los archivos de capa correspondientes.
- Clases: `<Contexto>Module`, `<Contexto>Controller`, `<Contexto>Service`, `<Contexto>Repository`; DTO con sufijo `Dto`; entidades con sufijo `Entity` o nombre de dominio coherente con el resto del contexto.
- Comentarios: breves y útiles; se evitarán los que repitan lo que ya expresa el código.
- TypeScript: mantener `strict: true`, evitar `any` salvo justificación explícita, aprovechar tipos derivados y uniones en lugar de estructuras genéricas.
- Módulos ESM: el proyecto usa `"type": "module"` y `module: nodenext`; los imports relativos en código ejecutable incluirán la extensión `.js` aunque el fichero fuente sea `.ts`.
- Importaciones y exportaciones: preferir imports explícitos y nombrados; exportar solo lo que constituye la interfaz del módulo.

La nomenclatura concreta deberá mantenerse uniforme en todo el proyecto.

No se impondrá una convención de nombres de archivos contraria a la adoptada por las herramientas o convenciones existentes de NestJS sin una justificación expresa.

## 4.3 Reutilización

- Priorizar las soluciones existentes cuando sean adecuadas.
- No duplicar funcionalidades ya disponibles.
- Evitar crear abstracciones genéricas sin una necesidad real.
- No sacrificar claridad por maximizar la reutilización.
- Favorecer la reutilización dentro de los límites de responsabilidad de cada módulo.
- No centralizar lógica de negocio de contextos diferentes únicamente para evitar duplicaciones.

# 5. Tecnologías y dependencias

El proyecto debe mantener un conjunto de tecnologías y dependencias coherente y justificado.

## 5.1 Tecnologías oficiales

La fuente de verdad de las versiones instaladas es `package.json` y `package-lock.json`.

**Dependencias y herramientas instaladas actualmente:**

- Lenguaje y runtime: TypeScript `^6.0.2`, Node con módulos ESM (`"type": "module"`, `module: nodenext`).
- Framework: `@nestjs/common`, `@nestjs/core` y `@nestjs/platform-express` `^12.0.1`.
- Tooling NestJS: `@nestjs/cli` `^12.0.0`, `@nestjs/schematics` `^12.0.0`, `@nestjs/testing` `^12.0.1`. La versión del CLI no se confunde con la de los paquetes principales.
- Tests: `vitest` `^4.1.2`, `@vitest/coverage-v8` `^4.1.2`, `supertest` `^7.0.0`.
- Calidad y formato: `oxlint` `^1.58.0`, `oxlint-tsgolint` `^7.0.2001`, `prettier` `^3.4.2`.
- Otros: `reflect-metadata`, `rxjs` y tipos de Node, Express y Supertest.
- Gestor de paquetes: npm.

**Tecnologías previstas, aún no instaladas o no materializadas en el repositorio:**

- Persistencia: `@nestjs/typeorm`, `typeorm` y `mysql2`.
- Validación y transformación: `class-validator` y `class-transformer`.
- Documentación: `@nestjs/swagger`.
- Autenticación y autorización: la estrategia concreta (por ejemplo JWT y hashing de contraseñas) queda pendiente de aprobación.
- Infraestructura: Docker y Docker Compose; todavía no existen archivos de contenedor en el repositorio.

Una dependencia pasa a considerarse oficial cuando está declarada en `package.json`. Mientras tanto, las tecnologías previstas expresan una necesidad funcional o arquitectónica, no una librería disponible. La sugerencia de observabilidad del README inicial (`@nestjs/observe`) no se da por adoptada como decisión de arquitectura sin una decisión expresa.

La incorporación de nuevas tecnologías deberá responder a las necesidades de las funcionalidades y a la evolución aprobada del proyecto.

## 5.2 Gestión de dependencias

- Priorizar las dependencias ya utilizadas.
- No introducir librerías para resolver problemas triviales que puedan solucionarse adecuadamente con los recursos existentes.
- Comprobar la compatibilidad y el mantenimiento de las dependencias.
- Evitar dependencias duplicadas o con funcionalidades equivalentes.
- No sustituir tecnologías fundamentales sin justificación y aprobación.
- Considerar los riesgos de seguridad y mantenimiento de cada nueva dependencia.
- Mantener las versiones y configuraciones de manera coherente.
- No modificar dependencias fundamentales únicamente por preferencias personales.

# 6. Seguridad y protección de datos

La seguridad debe considerarse un requisito fundamental y no una mejora opcional.

## 6.1 Principios de seguridad

- Aplicar el principio de mínimo privilegio.
- Validar y controlar las entradas externas.
- Proteger los datos sensibles.
- Gestionar correctamente la autenticación y autorización.
- Evitar exponer información interna innecesariamente.
- No almacenar secretos ni credenciales en el código.
- No introducir vulnerabilidades conocidas.
- Mantener actualizadas las dependencias críticas.
- Evitar desactivar controles de seguridad para resolver problemas.
- Comprobar los permisos necesarios para acceder a cada recurso.
- Evitar confiar exclusivamente en los datos proporcionados por el cliente.
- No considerar la autenticación como sustituto de la autorización.

## 6.2 Protección de datos

- Recoger únicamente los datos necesarios.
- Limitar el acceso a la información sensible.
- Evitar exponer datos personales en logs o mensajes de error.
- Respetar los requisitos legales y normativos aplicables.
- Aplicar políticas de conservación y eliminación de datos cuando corresponda.
- Evitar devolver información interna de las entidades o de la base de datos.
- Proteger los datos personales durante su transmisión y almacenamiento.

## 6.3 Gestión de errores

Los errores deberán gestionarse de manera controlada y coherente.

- Deberá existir un filtro global de excepciones que capture los errores no controlados y normalice la respuesta HTTP.
- Los errores personalizados se modelarán extendiendo jerarquías base, por ejemplo `HttpException` de Nest o una clase propia de dominio, para que el filtro global los transforme de forma coherente.
- Los Controllers no repetirán lógica genérica de captura; delegarán en el filtro global salvo necesidades puntuales justificadas.
- No exponer trazas internas, consultas SQL, credenciales ni detalles sensibles al cliente.
- Utilizar respuestas HTTP adecuadas.
- Mantener una estructura coherente de errores.
- Registrar información técnica cuando sea necesario, evitando información sensible.
- Diferenciar los errores esperados de negocio de los errores internos o inesperados.
- No ocultar errores de ejecución mediante respuestas genéricas que impidan su diagnóstico interno.

## 6.4 Restricciones específicas

Las siguientes restricciones son obligatorias:

**Configuración privada**

- No modificar variables del archivo `.env`.
- No leer, inspeccionar ni exponer su contenido.
- El archivo `.env` es privado y queda bajo control del responsable humano.
- Si una tarea requiere modificar alguna variable, se comunicará al responsable para que realice el cambio.
- No se introducirán secretos en código, documentación ni archivos compartidos.

**Git**

- No realizar commits sin autorización.
- No realizar pushes, merges o publicaciones sin autorización.
- No ejecutar operaciones destructivas de Git sin aprobación explícita.

**Base de datos**

- No acceder al contenido de la base de datos sin consentimiento humano explícito.
- No realizar consultas de lectura sin la autorización correspondiente.
- No realizar operaciones de escritura sin autorización específica.
- Las operaciones de modificación, inserción o eliminación requieren autorización expresa.
- No ejecutar migraciones sobre entornos reales sin autorización.
- La autorización para consultar datos no implica autorización para modificarlos.

Estas restricciones prevalecen sobre cualquier instrucción de una Spec o solicitud funcional que pretenda ignorarlas.

# 7. Testing y validación

La calidad del software debe estar respaldada por mecanismos de verificación adecuados.

## 7.1 Principios de testing

- Las funcionalidades relevantes deben contar con pruebas adecuadas.
- Las pruebas deben verificar comportamientos reales y requisitos acordados.
- Las pruebas deben ser mantenibles y reproducibles.
- No deben ocultarse errores ni desactivarse controles para conseguir resultados satisfactorios.
- Las pruebas deben aportar confianza real sobre el funcionamiento del sistema.
- Las pruebas deben mantenerse coherentes con la implementación y las especificaciones.
- Los casos de error y los comportamientos límite deben contemplarse cuando sean relevantes.

## 7.2 Estrategia de testing

Los comandos de verificación del proyecto son `npm run test`, `npm run test:e2e`, `npm run test:cov`, `npm run lint`, `npm run format` y `npm run build`. Las pruebas se ejecutan con Vitest; las end-to-end combinan Vitest con `supertest` y la configuración `vitest.config.e2e.ts`.

Se utilizarán pruebas unitarias para las funcionalidades clave, especialmente:

- Operaciones de escritura de datos.
- Operaciones de lectura relevantes.
- Lógica de negocio.
- Validaciones.
- Transformaciones manuales entre entidades y modelos de respuesta.
- Gestión de errores y del filtro global de excepciones.

Se utilizarán pruebas de integración cuando sea necesario comprobar la interacción entre componentes, especialmente en:

- Persistencia y Repositories.
- Servicios que coordinan varios componentes.
- Comportamiento del filtro global dentro de la aplicación NestJS.

No será obligatorio implementar todos los tipos de pruebas para cada modificación. La estrategia deberá adaptarse al riesgo, la complejidad y el alcance de cada funcionalidad.

Las pruebas que interactúen con bases de datos deberán utilizar entornos y datos controlados, respetando siempre las restricciones de acceso y autorización. No se ejecutarán las migraciones SQL fechadas contra entornos reales como parte de una prueba sin autorización expresa.

# 8. Rendimiento y escalabilidad

Las soluciones deben considerar el rendimiento y el consumo de recursos de acuerdo con las necesidades reales del proyecto.

- Evitar operaciones innecesarias.
- Evitar procesos ineficientes.
- Considerar el impacto de las consultas y operaciones frecuentes.
- Evitar problemas de rendimiento derivados de un diseño deficiente.
- No introducir optimizaciones prematuras.
- Justificar las optimizaciones mediante necesidades o evidencias.
- Mantener un equilibrio entre rendimiento y mantenibilidad.
- Considerar el impacto de las relaciones y consultas de TypeORM.
- Evitar consultas repetitivas innecesarias.
- Tener en cuenta los volúmenes de datos y las necesidades de paginación cuando corresponda.

No se introducirá complejidad adicional únicamente por anticiparse a escenarios de escalabilidad que no respondan a necesidades reales.

# 9. Interfaces y contratos

Las interfaces entre componentes y sistemas deben ser claras, coherentes y estables.

- Mantener contratos bien definidos.
- Validar los datos intercambiados.
- Gestionar adecuadamente los errores.
- Evitar cambios incompatibles sin justificación.
- Mantener la coherencia entre contratos, implementación y documentación.
- Considerar la compatibilidad cuando existan consumidores externos.
- Los cambios relevantes en interfaces públicas o contratos existentes deben justificarse y aprobarse antes de su implementación.

## 9.1 Convenciones específicas

Se utilizarán DTO para definir los contratos de transmisión de información cuando corresponda.

Deberán mantenerse diferenciados:

- Contratos de entrada de la API.
- Modelos internos de aplicación cuando sean necesarios.
- Contratos de respuesta destinados al cliente, obtenidos mediante Mappers manuales desde las entidades de persistencia.

La validación de entradas se realizará con los mecanismos que se adopten en el proyecto, previsiblemente `class-validator` y `class-transformer` con un `ValidationPipe` global. Hasta que esas dependencias estén instaladas, la validación se implementará con los recursos disponibles sin introducir una librería externa.

Los contratos públicos deberán documentarse mediante Swagger/OpenAPI cuando se instale `@nestjs/swagger`. Hasta entonces, el contrato de referencia será el DTO correspondiente junto con la especificación funcional de la funcionalidad.

La documentación deberá contener la información necesaria para una correcta comunicación con el cliente, incluyendo cuando corresponda:

- Descripción de endpoints.
- Métodos HTTP.
- Parámetros.
- DTO de entrada.
- DTO de respuesta.
- Códigos de estado.
- Posibles errores.
- Requisitos de autenticación y autorización.

No se expondrán datos internos, entidades completas de TypeORM ni información sensible en la documentación de la API ni en los contratos de respuesta.

Los cambios en los contratos deberán mantenerse sincronizados con la implementación y las especificaciones afectadas.

# 10. Documentación y decisiones técnicas

La documentación debe ser clara, útil y coherente con la implementación real.

- Documentar decisiones técnicas importantes.
- Cada Spec podrá incluir documentación complementaria cuando sea necesaria.
- Cuando una funcionalidad requiera mayor profundidad documental, se utilizará la estructura de documentación general del proyecto.
- Mantener actualizada la documentación afectada por cambios relevantes.
- Evitar documentación duplicada o innecesaria.
- Mantener coherencia entre especificaciones, arquitectura y código.
- Documentar las restricciones y decisiones que puedan condicionar el desarrollo futuro.
- Las decisiones arquitectónicas aprobadas se registrarán en `sdd/decisions/` con nombres `ADR-NNN-titulo.md`. Hasta que exista la primera decisión, no se crearán documentos vacíos.

Cada tipo de información deberá tener una fuente principal para evitar contradicciones entre documentos.

Las decisiones arquitectónicas aprobadas deberán poder consultarse antes de implementar funcionalidades que puedan verse afectadas por ellas.

La documentación no deberá contradecir la implementación real ni utilizarse para justificar modificaciones no aprobadas.

# 11. Gestión de cambios y deuda técnica

Los cambios deben ser controlados, justificados y coherentes con la evolución del proyecto.

- Priorizar cambios pequeños y verificables.
- Evitar modificaciones ajenas al alcance solicitado.
- No eliminar funcionalidades existentes sin justificación.
- No introducir soluciones provisionales sin valorar sus consecuencias.
- Identificar la deuda técnica relevante.
- Evitar acumular complejidad innecesaria.
- No realizar cambios destructivos sin autorización.
- Mantener actualizadas las especificaciones afectadas por cambios relevantes.
- Evaluar las consecuencias de los cambios sobre otros módulos y funcionalidades.

La deuda técnica debe gestionarse de forma consciente, priorizando los problemas que afecten a la seguridad, estabilidad, mantenibilidad o evolución del proyecto.

Los desarrolladores pueden identificar y proponer mejoras, pero no deberán introducir cambios arquitectónicos importantes bajo la justificación de una refactorización ordinaria.

Las dependencias previstas todavía no instaladas y la infraestructura aún no materializada se consideran deuda técnica planificada, no un incumplimiento de esta constitución.

# 12. Jerarquía, restricciones y excepciones

Los principios de esta constitución deben respetarse de forma general.

Las especificaciones funcionales, instrucciones operativas y decisiones técnicas particulares deben mantenerse dentro de sus límites.

Una necesidad funcional no autoriza por sí misma a incumplir las restricciones arquitectónicas o de seguridad.

Si una necesidad concreta exige apartarse de alguno de los principios:

1. Identificar el principio afectado.
2. Explicar por qué no resulta adecuado aplicarlo en ese caso.
3. Analizar las consecuencias y los riesgos.
4. Proponer una alternativa.
5. Solicitar aprobación humana antes de aplicar la excepción.
6. Documentar la decisión y su justificación.

Las excepciones aprobadas deben tener un alcance claro y no convertirse automáticamente en una nueva regla general.

Una excepción particular no modifica la constitución ni autoriza a aplicar el mismo criterio a otras funcionalidades.

Cuando una excepción requiera modificar un principio fundamental, deberá seguirse también el procedimiento de modificación de la constitución.

# 13. Modificación de la constitución

Esta constitución es un documento de referencia fundamental del proyecto.

No debe modificarse para justificar una implementación concreta, evitar restricciones o facilitar una solución puntual.

Cualquier modificación requiere:

1. Una necesidad justificada.
2. Identificación de los principios afectados.
3. Análisis de las consecuencias.
4. Propuesta concreta de modificación.
5. Aprobación humana explícita.
6. Actualización coherente de la documentación relacionada.

Las modificaciones deben preservar la coherencia global de los principios del proyecto.

Ningún desarrollador o agente podrá modificar unilateralmente esta constitución para adaptar las reglas a una solución que haya decidido implementar.

La constitución solamente podrá evolucionar mediante decisiones conscientes, justificadas y aprobadas por el responsable del proyecto.