```
#! /bin/bash
termine=true
while [ ! termine ] do 
	if [ $# -lt 1 ]; then
		echo "Uso: $0 parametro"
	fi
	for us in $(cut -d: -f6 /etc/passwd); do
		home
		if [ -d "$home"] || [ ! -z "$home" ]; then
		
done

```