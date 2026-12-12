# Actividad final: Sistematización y Métodos Estadísticos

## Objetivo
Analizar la relación entre actividad física, calidad del sueño, circunferencia abdominal y glucosa en ayunas mediante tres métodos estadísticos.

## Archivos
- `datos_salud_actividad_fisica.xlsx`: base original en Excel.
- `datos_salud_actividad_fisica.csv`: base en CSV usada por el código.
- `informe_analisis.qmd`: documento reproducible Quarto.
- `analisis.R`: script independiente de análisis.
- `informe_resultados.html`: informe de resultados generado.
- `grafico_1_sueno_actividad.png`, `grafico_2_glucosa_actividad.png`, `grafico_3_regresion.png`: gráficos exportados.

## Requisitos
- R y RStudio.
- Quarto instalado para renderizar el documento.
- Paquetes R: `readr`, `dplyr`, `ggplot2`, `knitr`.

Instalación de paquetes:
```r
install.packages(c("readr", "dplyr", "ggplot2", "knitr"))
```

## Cómo reproducir
1. Descargar el repositorio completo.
2. Abrir RStudio y establecer como directorio de trabajo la carpeta del proyecto.
3. Abrir `informe_analisis.qmd`.
4. Verificar que el CSV esté en la misma carpeta.
5. Pulsar **Render** para generar el HTML.
6. También se puede ejecutar `analisis.R` línea por línea o completo.

## Métodos
1. Chi-cuadrado de independencia: actividad física y calidad del sueño.
2. ANOVA de un factor: comparación de glucosa media entre tres niveles de actividad física.
3. Regresión lineal simple: glucosa en ayunas en función de circunferencia abdominal.

## Consideraciones
El estudio es observacional. Los resultados indican asociaciones y capacidad explicativa del modelo dentro de esta muestra; no demuestran causalidad ni sustituyen una evaluación clínica.
