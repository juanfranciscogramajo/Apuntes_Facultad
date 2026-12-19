```
#! /bin/bash
termine=true
while [ ! termine ] do 
	if [ $# -ne 1 ]; then
		echo "Uso: $0 parametro"
	fi
	for us in $(cut -d: -f6 /etc/passwd); do
		if [ -d "$us"] || [ ! -z "$us" ]; then
			if (find "$us" $1 -type f)
done

```