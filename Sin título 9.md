```
#! /bin/bash
cant=0
log="/var/log/archivo-encontrado-$1.log"
while [ ! termine ] do 
	if [ $# -ne 1 ]; then
		echo "Uso: $0 parametro"
		
	else
	for home in $(cut -d: -f6 /etc/passwd); do
		if [ -d "$home"] || [ ! -z "$home" ]; then
			ruta=$(find "$home" $1 -type f)
			
				echo echo "" 
done

```