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
	arreglo=()
	return 0
}
add_number(){
	if [ $# -ne 1 ]; then
		echo "Uso: $0 numero"
	fi
	if [ ! is_number "$1" ]; then
		return 1
	fi
	arreglp+="$1"
	return 0
}
all_numbers(){
	if [ "$#{arreglo[@]}" -lt 1 ];then
		echo "El arreglo esta vacio"
		return 1
	echo "${arreglo[@]}"
	return 0
}
sum(){
	cant=0
	for a in "${arreglo[@]}"
		cant=((cant + a))
	echo "La suma total es: $cant"
	return 0
}


```