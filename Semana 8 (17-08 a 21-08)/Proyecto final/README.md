# Proyecto final Modulo 3 - Analisis exploratorio de datos EDA - Curso Ciencia de Datos - INCOEX

Profesor: Prof. Berman Alonso Moya Umaña

Autor: Derinia Zhang Gu

# Introducción del proyecto
Este proyecto es el proyecto final del tercer modulo del curso de Ciencias de Datos impartido por INCOEX, en el cual se busca desarrollar un análisis de un conjunto de datos proporcionado por el profesor.

# Objetivo del proyecto
El objetivo es comprobar que el estudiante sea capaz de aplicar de manera integrada los conocimientos adquiridos durante el módulo de Manejo de Datos – EDA, desde la carga y exploración de un conjunto de datos hasta su análisis, representación, interpretación y presentación de conclusiones.
El proyecto deberá demostrar no solamente que el estudiante puede ejecutar instrucciones de Python, sino que puede utilizar las herramientas de análisis de datos para obtener información relevante y explicar los resultados obtenidos.

# Ambiente de trabajo

El proyecto fue desarrollado por medio de la plataforma de Google Colab, esto debido a su facilidad de uso para el manejo del lenguaje de Python.

# Librerias utilizadas
Para el desarrollo de este proyecto se hizo usa de las siguientes librerias:

* pandas: es una librería comunmente usada para el analisis de datos, permitiendo una fácil manipulación de datos

* numpy: es una librería utlizada comunmente para operaciones matematicas, lo cual facilita el calculo de operaciones

* matplotlib.pyplot: es una libreria que permite facilicar el proceso para generar graficas en python

* google.colab import files: es una libreria nativa de la plataforma de Google Colab, y la cual permite el manejo de archivos desde Colab.

* matplotlib.ticker import FuncFormatter: libreria en la cual facilita el acceso y configuracion de estructuras tipo ticker, y en ambitos del proyecto esta funcion se utilizo para cambiar las particiones de los graficos.

* IPython.display import display, Markdown: librería utlizada para poder mostrar el contenido del readme con su formato debido

# Estructura del proyecto
Dentro del colab se marco y dividió en dos secciones grandes por medio de los cuadros de texto o markdown del Colab, en donde se tiene las siguientes secciones:

* Menu: Aqui es donde se abarca las funcionalidad del menú principal solicitado, y dentro de esta se puede encontrar las siguientes secciones:
    1. Carga de archivo
    2. Filtros
    3. Agrupaciones y operaciones
    4. Generar gráficas
    5. Analisis adicional
    6. Submenu
    7. Menú principal

En cada seccion se encuentra el código poder cumplir con las opciones solicitadas del menú principal.
 
* Analisis realizado: En esta sección se encuentra los procesos y funciones utilizadas para poder desarrollar el documento escrito sobre el análisis de los datos proporcionadas, y dentro de está se encuentran las siguientes secciones:

    1. Carga e importación de datos
    2. Visualizacion de estructura del conjunto de datos
    3. Identificacion de columnas y filas
    4. Identificacion de tipos de datos
    5. Estadisticas descriptivas
    6. Identificacion de datos nulos o faltantes
    7. Identificacion de duplicados
    8. Identificacion y tratamiento de posibles datos inconsistentes
    9. Agrupaciones y filtros
    10. Representaciones graficas

En cada seccion se encuentra el código con el que se utilizo para poder realizar el analisis de los datos.

# Funcionamiento

## Menú
Para el correcto funcionamiento del menú es necesario correr anteriormente las secciones anteriores a menú principal para el funcionamiento correcto, una vez hecho primero se debe de cargar un archivo debido a que el resto de funciones requiere de datos para funcionar correctamente, lo recomendable es usar el archivo proporcionado por el profesor "ventas_tienda_tecnologia_ampliado", esto debido a que el menu fue construido con la misma estructura.
Y una vez realizado la carga del archizo se tiene acceso ilimitado al resto de funcionalidades.

## Analisis realizado
Para el correcto funcionamiento de está sección primero se debe de hacer la carga de datos, debido a que el resto del análisis lo requiere, después de la carga este se puede ejecutar secuencialmente, una recomendación es volver a ejecutar las funciones anteriores a "Identificacion y tratamiento de posibles datos inconsistentes" después de que se haya ejecutado este mismo, esto con la idea de poder visualizar como el tratamiento de inconsistencias cambia el comportamiento y visualización de los datos.