#!/bin/bash  
#Crear o vaciar el archivo
> pacientes_candidatos_BRAF.txt

#Bucle for para procesar todos los archivos .fasta del directorio actual 
for file in *.fasta
do
 #Buscar la mutacion V600E e incluir la linea anterior (-B 1) con la identificacion del paciente
grep -B 1 "CTACAGAGAAATC" "$file" >> pacientes_candidatos_BRAF.txt

# Mensaje informativo en pantalla sobre la ejecucion 
echo "Archivo $file procesado correctamente."
done

# Mensaje de finalizacion
echo "Busqueda finalizada. Resultados guardados en pacientes_candidatos_BRAF.txt."



