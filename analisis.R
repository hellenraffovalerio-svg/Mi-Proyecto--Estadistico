# ACTIVIDAD FINAL - Sistematización y Métodos Estadísticos
# Ejecutar desde la carpeta del proyecto

paquetes <- c("readr", "dplyr", "ggplot2", "knitr")
faltantes <- paquetes[!paquetes %in% rownames(installed.packages())]
if(length(faltantes) > 0) install.packages(faltantes)
invisible(lapply(paquetes, library, character.only = TRUE))

datos <- readr::read_csv("datos_salud_actividad_fisica.csv", show_col_types = FALSE)

cat("\nDIMENSIONES\n"); print(dim(datos))
cat("\nESTRUCTURA\n"); str(datos)
cat("\nDATOS FALTANTES\n"); print(colSums(is.na(datos)))
cat("\nDESCRIPTIVOS\n"); print(summary(datos))

cat("\nTABLA ACTIVIDAD FISICA x CALIDAD DEL SUENO\n")
tabla <- table(datos$actividad_fisica, datos$calidad_sueno)
print(tabla)
print(chisq.test(tabla, correct = FALSE))

cat("\nGLUCOSA POR ACTIVIDAD FISICA\n")
print(datos %>% group_by(actividad_fisica) %>%
  summarise(n=n(), media=mean(glucosa_ayunas_mg_dl),
            sd=sd(glucosa_ayunas_mg_dl), mediana=median(glucosa_ayunas_mg_dl)))
print(by(datos$glucosa_ayunas_mg_dl, datos$actividad_fisica, shapiro.test))
print(bartlett.test(glucosa_ayunas_mg_dl ~ actividad_fisica, data=datos))
modelo_anova <- aov(glucosa_ayunas_mg_dl ~ actividad_fisica, data=datos)
print(summary(modelo_anova))
print(TukeyHSD(modelo_anova))

cat("\nREGRESION LINEAL\n")
modelo <- lm(glucosa_ayunas_mg_dl ~ circunferencia_abdominal_cm, data=datos)
print(summary(modelo))
print(confint(modelo))
