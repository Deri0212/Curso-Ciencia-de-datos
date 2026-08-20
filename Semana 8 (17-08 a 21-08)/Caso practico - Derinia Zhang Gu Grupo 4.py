from matplotlib.ticker import FuncFormatter
import pandas as pd
import matplotlib.pyplot as plt
import numpy as np

# --------------------------------------------------------
# Ejercicio 1.1 - Cuartiles, RIC y valores atípicos
# --------------------------------------------------------

print("------------------------------------------------")
print("Ejercicio 1.1 - Cuartiles, RIC y valores atípicos")

#Datos del ejecicio
datos_pedidos = {
    'Monto': [18, 22, 25, 27, 29, 30, 31, 33, 35, 36, 38, 40, 42, 45, 98]
}

#Creacion del dataframe
df_pedidos = pd.DataFrame(datos_pedidos)

#Impresion del dataframe
print("------------------------------------------------")
print("Dataframe")
print(df_pedidos)
print("------------------------------------------------")

# --------------------------------------------------------
# Calculo de los cuartiles, rango intercuantilico y limites
# --------------------------------------------------------

#Cuartil 1
cuartil1 = np.percentile(df_pedidos['Monto'],25,method='inverted_cdf')
#Cuartil 3
cuartil3 = np.percentile(df_pedidos['Monto'],75,method='inverted_cdf')
#Rango intercuantilico
rango_intercuantilico = cuartil3 - cuartil1

#Limites
limite_inferior = cuartil1 - 1.5 * rango_intercuantilico
limite_superior = cuartil3 + 1.5 * rango_intercuantilico

print(f'Primer cuartil(25%) {cuartil1}')
print(f'Tercer cuartil(75%) {cuartil3}')
print(f'Rango intercuantilico {rango_intercuantilico}')
print(f'Limite inferior: {limite_inferior}')
print(f'Limite superior: {limite_superior}')
print("------------------------------------------------")
print()

# --------------------------------------------------------
# Creación de la gráfica
# --------------------------------------------------------

#Grafica de caja con los montos de los pedidos
grafico_pedidos = df_pedidos.plot(
    kind='box',
    y='Monto',
    grid=True,
    figsize=(10,5),
    color='aqua',
    flierprops={'marker': '*', 'markerfacecolor': 'red', 'markersize': 10, 'markeredgecolor': 'red'},
    patch_artist=True,
    boxprops={'edgecolor': 'navy'},
    whiskerprops={'color': 'navy'},
    capprops={'color': 'navy'},
    medianprops={'color': 'navy'}
)

#Formateo del eje y para que aparezca con el simbolo de colon
grafico_pedidos.yaxis.set_major_formatter(
    FuncFormatter(lambda x, pos: f'₡ {x:,.0f}')
)

#Se obtiene los limites del eje x para graficar los limites
min_x, max_x = grafico_pedidos.get_xlim()

#Grafica de los limites
#Limite inferior
grafico_pedidos.plot([min_x,max_x],[limite_inferior,limite_inferior],color='tomato', linestyle='--')
#Limite superior
grafico_pedidos.plot([min_x,max_x],[limite_superior,limite_superior],color='tomato', linestyle='--')

#Configuracion de la cuadricula, titulo y eje y
grafico_pedidos.grid(color="#c5c5c5")
grafico_pedidos.set_title(label="Ejercicio 1.1\nMonto de pedidos", fontdict={'fontweight':'bold', 'fontsize': 16 })
grafico_pedidos.set_ylabel(ylabel="Monto en miles ₡", fontdict={'fontweight':'bold', 'fontsize': 14 })

#Se muestra el grafico
plt.show()

# --------------------------------------------------------
# Ejercicio 1.2 - Lectura de un boxplot
# --------------------------------------------------------

print("Ejercicio 1.2 - Lectura de un boxplot")

#Datos del ejercicio
minimo = 1
Q1 = 2
mediana = 3
Q3 = 4
maximo = 6
valor_atipico = [14]
print("------------------------------------------------")
print("Datos:\nMinimo: 1\nQ1: 2\nMediana: 3\nQ3: 4\nMaximo: 6\nValor atipico: 14")
print("------------------------------------------------")
#Creacion de un Json para facilitar la creacion del grafico
datos_tiempos = [{
    'label': 'Tiempo de entrega de pedidos',
    'whislo': minimo,
    'q1': Q1,
    'med': mediana,
    'q3': Q3,
    'whishi': maximo,
    'fliers':valor_atipico
}]

# --------------------------------------------------------
# Calculo del rango intercuantilico y limites
# --------------------------------------------------------

rango_intercuartilico2 = Q3-Q1
limite_inferior2 = Q1-(1.5*rango_intercuartilico2)
limite_superior2 = Q3+(1.5*rango_intercuartilico2)



print(f'Rango intercuartilico: {rango_intercuartilico2}\nLimite inferior: {limite_inferior2}\nLimite superior: {limite_superior2}')
print("------------------------------------------------")
print()
# --------------------------------------------------------
# Creación de la gráfica
# --------------------------------------------------------

#Creacion de la figura y el axis de la grafica
grafica_tiempo, ax_tiempo = plt.subplots(figsize=(10,5))

#Creacion de la grafica de caja con los datos dados en el ejercicio
ax_tiempo.bxp(
    datos_tiempos,
    flierprops={'marker': 'o', 'markerfacecolor': 'thistle', 'markersize': 6, 'markeredgecolor': 'blueviolet'},
    patch_artist=True,
    boxprops={'edgecolor': 'deeppink', 'facecolor': 'orchid'},
    whiskerprops={'color': 'deeppink'},
    capprops={'color': 'deeppink'},
    medianprops={'color': 'deeppink'}
)

#Grafica de los limites
#Limite inferior
ax_tiempo.axhline(y=limite_inferior2,linestyle='--',color='lime')
#Limite superior
ax_tiempo.axhline(y=limite_superior2,linestyle='--',color='lime')

#Configuracion de color para los fondos del grafico
grafica_tiempo.set_facecolor("#0f0f0f")
ax_tiempo.set_facecolor("#272727")

#Configuracion de la cuadricula y titulo y ejes
ax_tiempo.set_title("Ejercicio 1.2\nTiempo de entrega de pedidos", fontdict={'fontweight':'bold', 'fontsize':16}, color='white')
ax_tiempo.set_ylabel("Tiempo en dias", fontdict={'fontweight':'bold', 'fontsize':16}, color='white')
ax_tiempo.tick_params(axis='both',colors='white')
ax_tiempo.grid(visible=True,color='#c5c5c5')

#Se muestra el grafico
plt.show()

# --------------------------------------------------------
# Ejercicio 1.3 - Asimetría y coeficiente de variación
# --------------------------------------------------------

print("Ejercicio 1.3 - Asimetria y coeficiente de variacion")
#Datos del ejercicio
datos_productos = {
    'Producto': ['A','B'],
    'media': [45000, 18000],
    'desviacion': [6750, 5400]
}

#Creacion del dataframe
df_productos = pd.DataFrame(datos_productos)

print("------------------------------------------------")
print("Dataframe")
print(df_productos)
print("------------------------------------------------")

# --------------------------------------------------------
# Calculo del coeficiente de varianza
# --------------------------------------------------------

#Coeficiente de varianza para el producto A
coeficiente_varianza_A = df_productos['desviacion'][0]/df_productos['media'][0] * 100
#Coeficiente de varianza para el producto B
coeficiente_varianza_B = df_productos['desviacion'][1]/df_productos['media'][1] * 100

print("Coeficiente de varianza")
print(f'Coeficiente de varianza producto A: {coeficiente_varianza_A}%')
print(f'Coeficiente de varianza producto B: {coeficiente_varianza_B}%')
print("------------------------------------------------")
print()

# --------------------------------------------------------
# Creacion de la grafica para comparar la media y desviacion
# --------------------------------------------------------

#Creacion de la figura y axis
grafica_media_desv, ax_media_desv = plt.subplots(figsize=(10,5))

#Lista de colores para el grafico
colores = ['orangered', 'lime']
#Lista de posiciones para colocar los puntos
pos=[0,0.5]

#Creación de los puntos, con su respectivo color y texto con su informacion respectiva
for i in range (len(df_productos['media'])):
    #Datos particulares para cada punto
    media = df_productos['media'][i]
    desviacion = df_productos['desviacion'][i]
    producto= df_productos['Producto'][i]

    #Creacion de la grafica de error
    ax_media_desv.errorbar(
        x=pos[i],
        y=media,
        yerr = desviacion,
        fmt='o',
        capsize=8,
        markersize=8,
        color= colores[i],
        ecolor=colores[i],
    )

    #Creacion del texto de cada punto
    ax_media_desv.text( 
        x=pos[i]+0.01,
        y=media,
        s=f'Producto {producto}\nMedia: ₡{media: ,.0f}\nDesviacion estandar: ₡{desviacion: ,.0f}',
        bbox=dict(boxstyle="round", facecolor="white")
    )

#Formateo del eje y para que aparezca con el simbolo de ₡
ax_media_desv.yaxis.set_major_formatter(
    FuncFormatter(lambda x, pos: f'₡ {x:,.0f}')
)

#Cambio de etiquetas para cada punto para que aparezca con el nombre de cada producto
plt.xticks(pos,['Producto A', 'Producto B'])

#Configuracion de titulo, ejes del grafico y cuadricula
ax_media_desv.set_title("Ejercicio 1.3\nMonto de venta diaria de productos", fontdict={'fontweight': 'bold','fontsize':16})
ax_media_desv.set_xlabel("Productos", fontdict={'fontweight': 'bold','fontsize':14})
ax_media_desv.set_ylabel("Monto en ₡", fontdict={'fontweight': 'bold','fontsize':14})
ax_media_desv.grid(visible=True, color="#999999")

# --------------------------------------------------------
# Creacion de la grafica para comparar los coeficientes de variacion
# --------------------------------------------------------

#Lista de los coeficientes de varianza de los prodcutos
coeficientes = [coeficiente_varianza_A,coeficiente_varianza_B]

#Creacion de la grafica para comparar los coeficientes de varianza
grafica_coefi_var, ax_coefi_var = plt.subplots(figsize=(10,5))

#Creacion de la grafica de barras
barras = ax_coefi_var.bar(
    x=df_productos['Producto'],
    height=coeficientes,
    color =['orangered', 'lime'],
)

#Creacion de cada texto encima de cada barra con su porcentaje respectivo
for barra in barras:
    valor = barra.get_height()
    ax_coefi_var.text(
        barra.get_x()+barra.get_width()/2,
        valor,
        f'{valor}%',
        ha='center',
        fontdict={'fontweight': 'bold','fontsize':10}
    )

#Cambio de los nombre para cada valor de x
plt.xticks(df_productos['Producto'],['Producto A', 'Producto B'])

#Configuracion del titulo y ejes
ax_coefi_var.set_title("Ejercicio 1.3\nComparacion de coeficiente de varianza", fontdict={'fontweight': 'bold','fontsize':16})
ax_coefi_var.set_xlabel("Productos", fontdict={'fontweight': 'bold','fontsize':14})
ax_coefi_var.set_ylabel("Coeficiente de varianza (%)", fontdict={'fontweight': 'bold','fontsize':14})

#Se muestran ambas graficas
plt.show()

# --------------------------------------------------------
# Ejercicio 2.2 - Nivel de significancia, valor p y decisión
# --------------------------------------------------------

print("Ejercicio 2.2 - Nivel de significancia, valor p y decisión")
print("------------------------------------------------")

#Datos proporcionados por el ejercicio
datos_caso = {
    'Caso': ['A','B','C'],
    'Valor p': [0.032,0.184,0.049],
    'Nivel significancia': [0.05, 0.05, 0.01]
}

#Creacion del dataframe
df_casos = pd.DataFrame(datos_caso)

print("Dataframe")
print(df_casos)
print("------------------------------------------------")
print()

# --------------------------------------------------------
# Creacion de la grafica
# --------------------------------------------------------
#Creacion de la figura y el axis
grafica_casos, ax_casos = plt.subplots(figsize=(10,6))

#Creacion de la grafica de barras
barras = ax_casos.bar(
    df_casos['Caso'],
    df_casos['Valor p'],
    color = ['lightcoral','moccasin','plum']
)

#Lista de colores y etiquetas para personalizar la grafica
colores =['red', 'goldenrod','purple' ]
etiqueta = ['Caso A\nα=0.05', 'Caso B\nα=0.05', 'Caso C\nα=0.01']

#Creacion de lineas que representan el nivel de significancia para cada caso, además del valor de cada barra
for i in range(len(barras)):
    #Creacion de la linea
    valor_inicio = barras[i].get_x()
    valor_final= valor_inicio + barras[i].get_width()
    nivel_significancia = df_casos['Nivel significancia'][i]
    ax_casos.hlines(nivel_significancia,xmin=valor_inicio, xmax=valor_final, color=colores[i], label=etiqueta[i])

    #Creacion del texto en medio de la barra
    valor = barras[i].get_height()
    ax_casos.text(
        barras[i].get_x()+barras[i].get_width()/2,
        valor/2,
        valor,
        ha='center',
        fontdict={'fontweight': 'bold','fontsize':10},
        color=colores[i]
    )

#Cambio de colores del fondo de la figura
ax_casos.set_facecolor("#494949")
grafica_casos.set_facecolor("#272727")

#Cambio de etiquetas del eje x, por nombres mas comunes
plt.xticks(df_casos['Caso'], ['Caso A', 'Caso B', 'Caso C'])

#Configuracion del titulo, ejes del grafico y leyenda
ax_casos.legend()
ax_casos.tick_params(axis='both',colors='white')
ax_casos.set_title("Ejercicio 2.2\nComparación de casos", fontdict={'fontweight': 'bold','fontsize':16, 'color':'white'})
ax_casos.set_xlabel("Casos", fontdict={'fontweight': 'bold','fontsize':14, 'color':'white'})
ax_casos.set_ylabel("Valor p", fontdict={'fontweight': 'bold','fontsize':14, 'color':'white'})

#Se muestra el grafico
plt.show()

# --------------------------------------------------------
# Ejercicio 3.2 - Prueba t para muestras independientes — interpretación
# --------------------------------------------------------

print("Ejercicio 3.2 - Prueba t para muestras independientes — interpretación")
print("------------------------------------------------")
#Datos proporcionados por el ejercicio
datos_tienda = {
    'Canal': ['Fisico', 'En linea'],
    'n': [40,45],
    'media': [32500, 38900],
    'desviacion': [8200, 9100]
}

#Creacion del dataframe

df_tienda = pd.DataFrame(datos_tienda)

print("Dataframe")
print(df_tienda)
print("------------------------------------------------")

# --------------------------------------------------------
# Creacion de la grafica
# --------------------------------------------------------

#Creacion de la grafica y el axis
grafica_tienda, ax_tienda= plt.subplots(figsize=(10,6))

#Lista de colores para el grafico
colores = ['mediumseagreen', 'deepskyblue']
ecolores = ['chartreuse', 'navy']

#Lista de posiciones para colocar los puntos
pos = list(range(len(df_tienda['Canal'])))

#Creación de los puntos, con su respectivo color y texto con su informacion respectiva
for i in range (len(df_tienda['Canal'])):
    #Datos particulares para cada punto
    media = df_tienda['media'][i]
    desviacion = df_tienda['desviacion'][i]
    canal = df_tienda['Canal'][i]

    #Creacion de la grafica de error
    ax_tienda.errorbar(
        x=pos[i],
        y=media,
        yerr = desviacion,
        fmt='*',
        capsize=8,
        markersize=8,
        color= colores[i],
        ecolor=ecolores[i],
    )

    #Creacion del texto de cada punto
    ax_tienda.text( 
        x=pos[i]+0.03,
        y=media,
        s=f'Canal {canal}\nMedia: ₡{media: ,.0f}\nDesviacion estandar: ₡{desviacion: ,.0f}',
        bbox=dict(boxstyle="round", facecolor="white")
    )

#Formateo del eje y para que aparezca con el simbolo de ₡
ax_tienda.yaxis.set_major_formatter(
    FuncFormatter(lambda x, pos: f'₡ {x:,.0f}')
)

#Cambio de etiquetas para cada punto para que aparezca con el nombre de cada producto
plt.xticks(pos,['Tienda fisica', 'Tienda en linea'])

#Configuracion para el titulo, ejes y cuadricula de la grafica
ax_tienda.grid(visible=True, color="#cac9c9")
ax_tienda.set_title("Ejercicio 3.2\nComparacion de entre tiendas", fontdict={'fontweight':'bold', 'fontsize':16})
ax_tienda.set_xlabel("Tipo de tienda", fontdict={'fontweight':'bold', 'fontsize':14})
ax_tienda.set_ylabel("Monto en ₡", fontdict={'fontweight':'bold', 'fontsize':16})

#Datos proporcionados por el ejercicio
valor_p_resultado = 0.021
a_resultado = 0.05

print("Valores de prueba")
print("Valor p: ",valor_p_resultado)
print("Nivel de significancia: ", a_resultado)
print("------------------------------------------------")
print()

#Creacion de la figura y axis
grafica_tienda_resultado, ax_tienda_resultado = plt.subplots(figsize=(10,6))

#Creacion de la grafica de barras
barras_resultado = ax_tienda_resultado.bar(
    [0],
    valor_p_resultado,
    color = ['crimson']
)

#Lista de colores y etiquetas para personalizar la grafica
colores =['salmon']
etiqueta = [f'Prueba t\nα={a_resultado}']

#Creacion de lineas que representan el nivel de significancia para cada caso, además del valor de cada barra
for i in range(len(barras_resultado)):
    #Creacion de la linea
    valor_inicio = barras_resultado[i].get_x()
    valor_final= valor_inicio + barras_resultado[i].get_width()
    ax_tienda_resultado.hlines(a_resultado,xmin=valor_inicio, xmax=valor_final, color=colores[i], label=etiqueta[i])

    #Creacion del texto en medio de la barra
    valor = barras_resultado[i].get_height()
    ax_tienda_resultado.text(
        barras_resultado[i].get_x()+barras_resultado[i].get_width()/2,
        valor/2,
        valor,
        ha='center',
        fontdict={'fontweight': 'bold','fontsize':10},
        color=colores[i]
    )

#Cambio de etiquetas del eje x, por nombres mas comunes
plt.xticks([0], ['Prueba t'])

#Configuracion del titulo y ejes del grafico
ax_tienda_resultado.legend()
ax_tienda_resultado.set_title("Ejercicio 3.2\nResultado de prueba t", fontdict={'fontweight': 'bold','fontsize':16})
ax_tienda_resultado.set_xlabel("Prueba", fontdict={'fontweight': 'bold','fontsize':14})
ax_tienda_resultado.set_ylabel("Valor p", fontdict={'fontweight': 'bold','fontsize':14})

#Se muestra el grafico
plt.show()


# --------------------------------------------------------
# Ejercicio 3.3 - ANOVA — caso de cuatro turnos
# --------------------------------------------------------
print("Ejercicio 3.3 - ANOVA - caso de cuatro turnos")
print("------------------------------------------------")

#Datos proporcionados por el ejercicio
valor_p_turnos=0.007
a_turnos=0.05

print("Valores de prueba")
print("Valor P: ",valor_p_turnos)
print("Nivel de significancia: ", a_turnos)
print("------------------------------------------------")
print()

#Creacion de figura y axis
grafica_turnos, ax_turnos = plt.subplots(figsize=(10,6))

#Creacion de la grafica de barras
barras_resultado = ax_turnos.bar(
    [0],
    valor_p_turnos,
    color = ['gold']
)
#Lista de colores y etiquetas para personalizar la grafica
colores =['lemonchiffon']
etiqueta = [f'Prueba ANOVA\nα={a_turnos}']

#Creacion de lineas que representan el nivel de significancia, además del valor de la barra
for i in range(len(barras_resultado)):
    #Creacion de la linea
    valor_inicio = barras_resultado[i].get_x()
    valor_final= valor_inicio + barras_resultado[i].get_width()
    ax_turnos.hlines(a_turnos,xmin=valor_inicio, xmax=valor_final, color=colores[i], label=etiqueta[i])

    #Creacion del texto en medio de la barra
    valor = barras_resultado[i].get_height()
    ax_turnos.text(
        barras_resultado[i].get_x()+barras_resultado[i].get_width()/2,
        valor/2,
        valor,
        ha='center',
        fontdict={'fontweight': 'bold','fontsize':10},
        color=colores[i]
    )

#Cambio de etiquetas del eje x, por nombres mas comunes
plt.xticks([0], ['Prueba ANOVA'])

#Configuracion para cambiar de color de los fondos de la figura y grafica
ax_turnos.set_facecolor("#8a8a8a")
grafica_turnos.set_facecolor("#272727")

#Configuracion del titulo, ejes del grafico y leyenda
ax_turnos.legend()
ax_turnos.tick_params(axis='both', colors='white')
ax_turnos.set_title("Ejercicio 3.3\nResultado de prueba ANOVA", fontdict={'fontweight': 'bold','fontsize':16, 'color':'white'})
ax_turnos.set_xlabel("Prueba", fontdict={'fontweight': 'bold','fontsize':14, 'color':'white'})
ax_turnos.set_ylabel("Valor p", fontdict={'fontweight': 'bold','fontsize':14, 'color':'white'})

#Se muestra el grafico
plt.show()


# --------------------------------------------------------
# Ejercicio 4.1 - Significancia estadística vs. significancia práctica
# --------------------------------------------------------

print("Ejercicio 4.1 - Significancia estadística vs. significancia práctica")
print("------------------------------------------------")
#Datos proporcionados por el ejercicio
tiempo_anterior = 0
tiempo_nuevo = tiempo_anterior - 0.4

print("Datos")
print("Tiempo anterior: ",tiempo_anterior)
print("Tiempo nuevo: ", tiempo_nuevo)
print("------------------------------------------------")

#Creacion de la grafica y el axis
grafica_tiempo, ax_tiempo = plt.subplots(figsize=(10,4))

#Creacion de la grafica de dispercion
ax_tiempo.scatter(
    x=[tiempo_anterior,tiempo_nuevo],
    y=[0,0],
    s=150,
    marker='X',
    facecolors=['maroon','limegreen'],
    edgecolor=['maroon','limegreen'],
)

#Creacion de etiquetas para identificar mas facilmente que dato corresponde a que tiempo
#Para tiempo anterior
ax_tiempo.text(
        tiempo_anterior+0.5,
        0.01,
        f'Tiempo anterior: {tiempo_anterior}s',
        ha='center',
        fontdict={'fontweight': 'bold','fontsize':10},
        bbox=dict(boxstyle="round", facecolor="white")
    )

#Para tiempo nuevo
ax_tiempo.text(
        tiempo_nuevo-0.5,
        0.01,
        f'Tiempo nuevo: {tiempo_nuevo}s',
        ha='center',
        fontdict={'fontweight': 'bold','fontsize':10},
        bbox=dict(boxstyle="round", facecolor="white")
    )

#Configuracion de titulo y ejes del grafico
ax_tiempo.set_xticks([-3, 0,3])
ax_tiempo.get_yaxis().set_visible(False)
ax_tiempo.set_title("Ejercicio 4.1\nComparacion de tiempo de promedio de pago entre plataforma", fontdict={'fontweight':'bold', 'fontsize':16})
ax_tiempo.set_xlabel("Tiempo en segundos", fontdict={'fontweight':'bold', 'fontsize':14})

#Datos proporcioandos por el ejercicio
valor_p_tiempo = 0.001
a_tiempo = 0.05
print("Valores de prueba")
print("Valor p: ",valor_p_tiempo)
print("Nivel de significancia: ", a_tiempo)
print("------------------------------------------------")
print()

#Creacion de figura y axis
grafica_resultado_tiempo, ax_resultado_tiempo = plt.subplots(figsize=(10,6))

#Creacion de la grafica de barras
barras_resultado_tiempo = ax_resultado_tiempo.bar(
    [0],
    valor_p_tiempo,
    color = ['orchid']
)
#Lista de colores y etiquetas para personalizar la grafica
colores =['slateblue']
etiqueta = [f'Prueba \nα={a_tiempo}']

#Creacion de lineas que representan el nivel de significancia, además del valor de la barra
for i in range(len(barras_resultado_tiempo)):
    #Creacion de la linea
    valor_inicio = barras_resultado_tiempo[i].get_x()
    valor_final= valor_inicio + barras_resultado_tiempo[i].get_width()
    ax_resultado_tiempo.hlines(a_tiempo,xmin=valor_inicio, xmax=valor_final, color=colores[i], label=etiqueta[i])

    #Creacion del texto en medio de la barra
    valor = barras_resultado_tiempo[i].get_height()
    ax_resultado_tiempo.text(
        barras_resultado_tiempo[i].get_x()+barras_resultado_tiempo[i].get_width()/2,
        valor/2,
        valor,
        ha='center',
        fontdict={'fontweight': 'bold','fontsize':10},
        color=colores[i]
    )

#Cambio de etiquetas del eje x, por nombres mas comunes
plt.xticks([0], ['Prueba'])

#Configuracion del titulo y ejes del grafico
ax_resultado_tiempo.legend()
ax_resultado_tiempo.get_yaxis().set_visible(True)
ax_resultado_tiempo.set_title("Ejercicio 4.1\nResultado de prueba", fontdict={'fontweight': 'bold','fontsize':16})
ax_resultado_tiempo.set_xlabel("Prueba", fontdict={'fontweight': 'bold','fontsize':14})
ax_resultado_tiempo.set_ylabel("Valor p", fontdict={'fontweight': 'bold','fontsize':14})

#Se muestra el grafico
plt.show()


# --------------------------------------------------------
# Ejercicio 4.2- Detectar errores de interpretación
# --------------------------------------------------------

print("Ejercicio 4.2- Detectar errores de interpretación")
print("------------------------------------------------")
#Datos proporcioandos por el ejercicio, resultado de una prueba 
valor_p_empaque=0.09
a_empaque=0.05

print("Valor de prueba")
print("Valor P: ",valor_p_empaque)
print("Nivel de significancia: ", a_empaque)
print("------------------------------------------------")
print()

# --------------------------------------------------------
# Creacion de la grafica
# --------------------------------------------------------

#Creacion de la figura y el axis
grafica_empaque, ax_empaque = plt.subplots(figsize=(10,6))

#Creacion de la grafica de barras
barras_resultado = ax_empaque.bar(
    [0],
    valor_p_empaque,
    color = ['saddlebrown']
)
#Lista de colores y etiquetas para personalizar la grafica
colores =['peru']
etiqueta = [f'Prueba sobre empaques\nα={a_empaque}']

#Creacion de lineas que representan el nivel de significancia de la prueba, además del valor de la barra
for i in range(len(barras_resultado)):
    #Creacion de la linea
    valor_inicio = barras_resultado[i].get_x()
    valor_final= valor_inicio + barras_resultado[i].get_width()
    ax_empaque.hlines(a_empaque,xmin=valor_inicio, xmax=valor_final, color=colores[i], label=etiqueta[i])

    #Creacion del texto en medio de la barra
    valor = barras_resultado[i].get_height()
    ax_empaque.text(
        barras_resultado[i].get_x()+barras_resultado[i].get_width()/2,
        valor/3,
        valor,
        ha='center',
        fontdict={'fontweight': 'bold','fontsize':10},
        color=colores[i]
    )

#Cambio de etiquetas del eje x, por nombres mas comunes
plt.xticks([0], ['Prueba'])

#Configuracion para cambiar de color los fondos de la figura y axis
ax_empaque.set_facecolor("#8a8a8a")
grafica_empaque.set_facecolor("#272727")

#Configuracion del titulo, ejes del grafico y leyenda del grafico
ax_empaque.legend()
ax_empaque.tick_params(axis='both', colors='white')
ax_empaque.set_title("Ejercicio 4.2\nResultado de prueba sobre empaques", fontdict={'fontweight': 'bold','fontsize':16, 'color':'white'})
ax_empaque.set_xlabel("Prueba sobre empaques", fontdict={'fontweight': 'bold','fontsize':14, 'color':'white'})
ax_empaque.set_ylabel("Valor p", fontdict={'fontweight': 'bold','fontsize':14, 'color':'white'})

#Se muestra el grafico
plt.show()


# --------------------------------------------------------
# Ejercicio 4.3 - Caso integrador
# --------------------------------------------------------

print("Ejercicio 4.3 - Caso integrador")
print("------------------------------------------------")

#Datos proporcionados en el ejercicio
datos_quejas = {
    'Equipo': ['A', 'B'],
    'media': [4.2, 3.1],
}

#Creacion del dataframe
df_quejas = pd.DataFrame(datos_quejas)
print(df_quejas)


# --------------------------------------------------------
# Creacion de la grafica
# --------------------------------------------------------

#Creacion de la figura y el axis
grafica_quejas, ax_quejas = plt.subplots(figsize=(10,6))

#Creacion de la grafica de barras
barras_quejas = ax_quejas.bar(
    df_quejas['Equipo'],
    df_quejas['media'],
    color =['darkorchid', 'deeppink']
)

#Lista de colores y etiquetas para personalizar la grafica
colores =['violet', 'pink',]

#Creacion de lineas que representan el nivel de significancia, además del valor de la barra
for i in range(len(barras_quejas)):
    #Creacion del texto en medio de la barra
    valor = barras_quejas[i].get_height()
    ax_quejas.text(
        barras_quejas[i].get_x()+barras_quejas[i].get_width()/2,
        valor/2,
        valor,
        ha='center',
        fontdict={'fontweight': 'bold','fontsize':10},
        color=colores[i]
    )


#Cambio de etiquetas del eje x, por nombres mas comunes
plt.xticks(df_quejas['Equipo'], ['Equipo A', 'Equipo B'])

#Configuracion del titulo y ejes del grafico
ax_quejas.set_title("Ejercicio 4.3\nComparación de tiempo de resolucion de quejas entre equipos", fontdict={'fontweight': 'bold','fontsize':16})
ax_quejas.set_xlabel("Equipos", fontdict={'fontweight': 'bold','fontsize':14})
ax_quejas.set_ylabel("Media de tiempo en dias", fontdict={'fontweight': 'bold','fontsize':14})


#Datos proporcionados por el ejercicio, resultado de una prueba t
valor_p_resultado_quejas=0.006
a_resultado_quejas=0.05

print("Valor de prueba")
print("Valor P: ",valor_p_resultado_quejas)
print("Nivel de significancia: ", a_resultado_quejas)
print("------------------------------------------------")

# --------------------------------------------------------
# Creacion de la grafica
# --------------------------------------------------------

#Creacion de la figura y axis
grafica_resultado_quejas, ax_resultado_quejas = plt.subplots(figsize=(10,6))

#Creacion de la grafica de barras
barras_resultado = ax_resultado_quejas.bar(
    [0],
    valor_p_resultado_quejas,
    color = ['midnightblue']
)
#Lista de colores y etiquetas para personalizar la grafica
colores =['cornflowerblue']
etiqueta = [f'Prueba sobre tiempos resolucion de queja\nα={a_resultado_quejas}']

#Creacion de lineas que representan el nivel de significancia de la prueba, además del valor de la barra
for i in range(len(barras_resultado)):
    #Creacion de la linea
    valor_inicio = barras_resultado[i].get_x()
    valor_final= valor_inicio + barras_resultado[i].get_width()
    ax_resultado_quejas.hlines(a_resultado_quejas,xmin=valor_inicio, xmax=valor_final, color=colores[i], label=etiqueta[i])

    #Creacion del texto en medio de la barra
    valor = barras_resultado[i].get_height()
    ax_resultado_quejas.text(
        barras_resultado[i].get_x()+barras_resultado[i].get_width()/2,
        valor/3,
        valor,
        ha='center',
        fontdict={'fontweight': 'bold','fontsize':10},
        color=colores[i]
    )

#Cambio de etiquetas del eje x, por nombres mas comunes
plt.xticks([0], ['Prueba t'])

#Configuracion del titulo y ejes del grafico
ax_resultado_quejas.legend()
ax_resultado_quejas.set_title("Ejercicio 4.3\nResultado de prueba t sobre tiempos resolucion de queja", fontdict={'fontweight': 'bold','fontsize':16})
ax_resultado_quejas.set_xlabel("Prueba sobre tiempos resolucion de queja", fontdict={'fontweight': 'bold','fontsize':14})
ax_resultado_quejas.set_ylabel("Valor p", fontdict={'fontweight': 'bold','fontsize':14})

#Se muestra el grafico
plt.show()
