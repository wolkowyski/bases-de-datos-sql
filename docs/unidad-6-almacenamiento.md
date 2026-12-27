# Unidad 6: almacenamiento y acceso a los datos

Las doce preguntas de la guía, respondidas.

- [1. Por qué en disco](#1-por-qué-en-disco)
- [2. Disco y cinta](#2-disco-y-cinta)
- [3. Disco y memoria](#3-disco-y-memoria)
- [4. El identificador de registro](#4-el-identificador-de-registro)
- [5. Operaciones de un archivo](#5-operaciones-de-un-archivo)
- [6. Índices](#6-índices)
- [7. Las entradas de un índice](#7-las-entradas-de-un-índice)
- [8. Primario y secundario](#8-primario-y-secundario)
- [9. Agrupado y no agrupado](#9-agrupado-y-no-agrupado)
- [10. Cuántos índices agrupados](#10-cuántos-índices-agrupados)
- [11. El costo de borrar](#11-el-costo-de-borrar)
- [12. Cuál elegir](#12-cuál-elegir)

## 1. Por qué en disco

> ¿Por qué un SGBD guarda los datos en un almacenamiento externo?

Porque no entran en la memoria, porque la memoria se borra cuando se corta la luz, y porque cada byte en disco cuesta mucho menos.

## 2. Disco y cinta

> ¿Cuál es la diferencia más importante entre disco y cinta?

El disco tiene **acceso directo**: se puede leer cualquier página sin pasar por las anteriores. La cinta es **secuencial**: para llegar al final hay que recorrerla. Por eso la cinta se usa para copias de seguridad y no para datos que se consultan.

## 3. Disco y memoria

> Los discos y la memoria principal soportan acceso directo, y la memoria es más rápida. ¿Cuál es la otra diferencia importante?

En la memoria todas las posiciones tardan lo mismo. En un disco magnético el tiempo **depende de dónde está la página**: hay que mover el brazo y esperar a que gire el plato. Leer páginas vecinas es mucho más barato que leer páginas salteadas, y por eso importa en qué orden se guardan.

## 4. El identificador de registro

> ¿Qué es un identificador de registro? Dado uno, ¿cuántas operaciones de E/S se necesitan para llevar el registro a memoria?

El `rid` identifica a un registro y dice dónde está: en qué página y en qué lugar de ella. Con él alcanza **una** operación, que lee esa página. Si la página ya estaba en el buffer, ninguna.

## 5. Operaciones de un archivo

> ¿Qué operaciones soportan los archivos de registros?

Crear y destruir el archivo, insertar un registro, borrar o leer el de un `rid` dado, y recorrerlos todos. Buscar por una condición no está en la lista: sin un índice, se hace recorriendo.

## 6. Índices

> ¿Qué es un índice sobre un archivo de registros? ¿Qué es una clave de búsqueda? ¿Por qué son necesarios?

Un **índice** es una estructura aparte que ayuda a encontrar los registros que cumplen una condición sin recorrer todo el archivo. La **clave de búsqueda** son las columnas por las que busca. No tiene nada que ver con la clave de la tabla: se puede indexar por edad, que se repite.

Son necesarios porque un archivo puede estar ordenado de una sola manera, y las consultas buscan por distintas columnas.

## 7. Las entradas de un índice

> ¿Qué alternativas hay para las entradas de datos de un índice?

Para una clave de búsqueda *k*, la entrada puede ser:

1. **El registro completo.** El índice es el archivo.
2. **El par (*k*, rid).** Una entrada por registro.
3. **El par (*k*, lista de rid).** Una entrada por valor. Ocupa menos si los valores se repiten, y su largo es variable.

Con la primera, un archivo puede tener un solo índice, porque los registros se guardan una vez.

## 8. Primario y secundario

> ¿Cuál es la diferencia entre un índice primario y uno secundario? ¿Qué es una entrada duplicada? ¿Puede un índice primario tener duplicados?

Un índice es **primario** si su clave de búsqueda contiene a la clave primaria de la tabla. Los demás son **secundarios**.

Dos entradas son **duplicadas** si tienen el mismo valor de la clave de búsqueda: en un índice por edad, dos empleados de 30 años. Un índice primario no puede tenerlas, porque la clave primaria no se repite. Uno secundario sí, salvo que sea sobre otra clave candidata.

## 9. Agrupado y no agrupado

> ¿Cuál es la diferencia entre un índice agrupado y uno no agrupado? Si un índice contiene los registros como entradas, ¿puede ser no agrupado?

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/teoria/indices-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/teoria/indices-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/teoria/indices-dark.svg">
  <img src="img/teoria/indices-light.svg" alt="Dos índices sobre los mismos registros. En el agrupado, las flechas del índice a los registros no se cruzan, y un rango de claves está en páginas vecinas. En el no agrupado se cruzan, y cada registro puede estar en una página distinta" width="100%">
</picture>

Es **agrupado** cuando los registros están en el archivo en el mismo orden, o casi, que las entradas del índice. Para buscar las claves de 21 a 30, en el agrupado se leen dos páginas vecinas; en el no agrupado, hasta una por registro.

Si las entradas son los registros mismos, el índice es agrupado por definición: el orden es el mismo porque es una sola cosa.

## 10. Cuántos índices agrupados

> ¿Cuántos índices agrupados se pueden crear sobre un archivo? ¿Conviene que siempre haya uno?

**Uno**, porque los registros tienen un solo orden. Para tener otro habría que guardar una copia del archivo.

No siempre conviene. Mantener el orden cuesta en cada inserción, y se justifica si hay consultas que lo aprovechan: rangos, o valores que se repiten mucho. En una tabla donde casi todo es insertar, es un gasto.

## 11. El costo de borrar

> Considere un borrado con una condición de igualdad. Para cada una de las cinco organizaciones de archivo, ¿cuál es el costo si ningún registro la cumple? ¿Y si la condición no está en una clave?

El archivo tiene *B* páginas, leer o escribir una cuesta *D*, y cada nodo de un árbol tiene *F* hijos. La condición es sobre la columna por la que se ordena o se indexa.

**Si ningún registro la cumple,** el costo es el de la búsqueda, porque no se escribe nada:

| Organización | Costo | Por qué |
|---|:---:|---|
| Montículo, sin orden | B · D | Hay que leer todo para saber que no está |
| Archivo ordenado | D · log₂ B | Búsqueda binaria |
| Árbol B+ agrupado | D · log<sub>F</sub> (1,5 B) | Se baja una vez desde la raíz. Las páginas se dejan con lugar libre, y por eso son 1,5 B |
| Montículo con árbol B+ no agrupado | D · log<sub>F</sub> (0,15 B) | Se baja por un índice más chico y no se lee ningún registro |
| Montículo con índice hash no agrupado | D | Se lee la página donde tendría que estar |

**Si la condición no está en una clave,** pueden cumplirla varios registros:

| Organización | Qué cambia |
|---|---|
| Montículo, sin orden | No se puede parar en el primero: se leen las *B* páginas y se escriben las que cambian |
| Archivo ordenado | Los que cumplen están juntos. Después de borrarlos hay que correr todo lo que sigue |
| Árbol B+ agrupado | Se leen y se escriben las páginas vecinas donde están |
| Montículo con árbol B+ no agrupado | Cada registro puede estar en otra página: hasta dos operaciones por registro, una para leer y otra para escribir, y las del índice |
| Montículo con índice hash no agrupado | Lo mismo, y todas las entradas están en el mismo grupo del índice |

Si la condición es sobre una columna que no está ordenada ni indexada, las cinco terminan recorriendo el archivo.

## 12. Cuál elegir

> ¿Cuáles son las conclusiones sobre las organizaciones de archivo? ¿Cuál elegiría para cada operación frecuente?

Ninguna es la mejor en todo: la que busca rápido paga ese orden en cada cambio. Se elige por la operación que más se repite.

| Operación más frecuente | Organización | Por qué |
|---|---|---|
| 12.1. Buscar un rango de valores | Árbol B+ agrupado | Encuentra el primero y sigue por páginas vecinas. El archivo ordenado también sirve, pero insertar es caro |
| 12.2. Insertar y recorrer todo, sin importar el orden | Montículo | Se inserta al final con dos operaciones, y las páginas están llenas |
| 12.3. Buscar por el valor de un campo | Índice hash por ese campo | Llega con una o dos lecturas. Si además hacen falta rangos, un árbol B+ |
