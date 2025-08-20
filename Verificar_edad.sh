#!/bin/bash

# Solicitar la edad al usuario
read -p "Introduce tu edad: " edad

# Verificar si la entrada es un número (positivo o negativo)
if ! [[ "$edad" =~ ^-?[0-9]+$ ]]; then
    echo "Por favor, introduce un número válido."
    exit 1
fi

# Verificar si la edad es un número negativo
if [ "$edad" -lt 0 ]; then
    echo "La edad no puede ser un número negativo."
    exit 1
fi

# Verificar si es menor de edad
if [ "$edad" -lt 18 ]; then
    echo "Eres menor de edad."
else
    echo "Eres mayor de edad."
fi
