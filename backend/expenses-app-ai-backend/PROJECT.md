# PROJECT.md — Aplicación de gestión de gastos e ingresos

## 1. Descripción general del proyecto

El proyecto consiste en desarrollar una aplicación de gestión financiera personal que permita a cada usuario llevar un control de sus ingresos y gastos, consultar su evolución económica y conocer el balance de sus finanzas a lo largo del tiempo.

La aplicación debe permitir que cada usuario gestione su propia información financiera de manera independiente, garantizando que sus ingresos y gastos estén asociados exclusivamente a su cuenta.

El objetivo principal es ofrecer una herramienta sencilla, intuitiva y organizada para conocer la situación económica personal de cada usuario.

## 2. Funcionalidades principales

La aplicación se estructura en torno a tres conceptos fundamentales:

### 2.1. Gestión de gastos

Cada usuario podrá registrar y gestionar sus propios gastos.

Los gastos representan las salidas de dinero realizadas por el usuario y deberán almacenarse de manera independiente para poder consultarlos, modificarlos y analizarlos posteriormente.

Cada gasto estará asociado al usuario que lo registra.

### 2.2. Gestión de ingresos

Cada usuario podrá registrar y gestionar sus propios ingresos.

Los ingresos representan las entradas de dinero que recibe el usuario y se gestionarán de forma independiente a los gastos.

Esta separación permitirá llevar un control diferenciado de todo el dinero que entra y sale de la economía personal de cada usuario.

Cada ingreso estará asociado al usuario que lo registra.

### 2.3. Balance financiero mensual

La aplicación deberá proporcionar una visión general de la situación financiera de cada usuario mediante un balance mensual.

Este balance se calculará teniendo en cuenta los ingresos y los gastos registrados durante un mes determinado.

El objetivo es conocer cuánto dinero ha ingresado el usuario, cuánto ha gastado y cuál ha sido el resultado económico al finalizar cada mes.

El cálculo principal será:

**Balance mensual = Total de ingresos - Total de gastos**

De esta manera, el usuario podrá conocer si durante un mes ha tenido un resultado económico positivo, negativo o equilibrado.

## 3. Organización de la información

La información financiera se organizará de manera independiente para cada usuario.

A nivel conceptual, la aplicación contará con tres áreas principales:

- **Usuarios:** identifican a cada persona que utiliza la aplicación.
- **Ingresos:** almacenan los ingresos registrados por cada usuario.
- **Gastos:** almacenan los gastos registrados por cada usuario.

El balance mensual se obtendrá a partir de la información almacenada en las áreas de ingresos y gastos.

Es importante mantener la separación entre ingresos y gastos, ya que representan movimientos financieros de naturaleza diferente y deben poder gestionarse y consultarse de manera independiente.

## 4. Objetivo final de la aplicación

La finalidad de la aplicación es que cualquier usuario pueda disponer de una visión clara y organizada de su economía personal.

Debe permitir responder fácilmente a preguntas como:

- ¿Cuánto dinero he ingresado este mes?
- ¿Cuánto dinero he gastado este mes?
- ¿Cuál es mi balance mensual?
- ¿He gastado más de lo que he ingresado?
- ¿Cómo ha evolucionado mi situación económica entre diferentes meses?

La aplicación debe construirse de forma que permita ampliar sus funcionalidades progresivamente, manteniendo una estructura clara, modular y fácilmente mantenible.

## 5. Principio fundamental del proyecto

La información financiera de cada usuario debe ser privada e independiente.

Un usuario únicamente podrá consultar y gestionar sus propios ingresos y gastos. Ningún usuario podrá acceder a la información financiera perteneciente a otra cuenta.

Este principio deberá respetarse en todas las funcionalidades, operaciones y consultas de la aplicación.