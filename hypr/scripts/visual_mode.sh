#!/bin/bash

# Obtenemos el estado actual del blur (1 para activado, 0 para desactivado)
# Usamos jq para parsear el JSON de hyprctl
STATE=$(hyprctl getoption decoration:blur:enabled -j | jq '.int')

if [ "$STATE" -eq "1" ]; then
    # Si está activado, lo apagamos
    hyprctl keyword decoration:blur:enabled false
    # Mensaje estilo Kitty "Píldora" Roja
    echo -e "\n\e[1;30;41m BLUR \e[0m\e[31m\e[0m \e[1;37mVisuals: Lean\e[0m \e[31m\e[1;30;41m OFF \e[0m\n"
else
    # Si está desactivado, lo activamos
    hyprctl keyword decoration:blur:enabled true
    # Mensaje estilo Kitty "Píldora" Verde
    echo -e "\n\e[1;30;42m BLUR \e[0m\e[32m\e[0m \e[1;37mVisuals: Fancy\e[0m \e[32m\e[1;30;42m ON \e[0m\n"
fi
