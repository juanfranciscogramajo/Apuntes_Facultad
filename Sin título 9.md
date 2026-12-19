```
#! /bin/bash
cant=0
log="/var/log/archivo-encontrado-$1.log"
cant=0
while [ ! termine ] do 
	if [ $# -ne 1 ]; then
		echo "Uso: $0 parametro"
		exit 2
	else
	for home in $(cut -d: -f6 /etc/passwd); do
		if [ -d "$home"] || [ ! -z "$home" ]; then
			for r in $(find "$home" $1 -type f -name "$1" 2>/dev/null); do
				echo "$r" >> "$log"
				cant++
				if [ "$cant" -ge 10 ]; then
					exit 0
				fi
			done
		fi
	done
	sleep 3600 
done

```

```
#! /bin/bash
if [ -f /usr/lib/functions.sh ]; then
	echo "El archivo /usr/lib/functions.sh"
	exit 1
fi
source /usr/lib/functions/sh
init(){

}
```