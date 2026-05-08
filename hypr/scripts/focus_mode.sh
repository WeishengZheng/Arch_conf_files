#!/bin/bash

# Carpeta para guardar el estado de las ventanas en modo focus
STATE_DIR="/tmp/hypr_focus_windows"
mkdir -p "$STATE_DIR"

# Obtener el address de la ventana actual
ADDR=$(hyprctl activewindow -j | jq -r '.address')

# Si la ventana no es válida, salir
if [ "$ADDR" == "null" ]; then exit 1; fi

STATE_FILE="$STATE_DIR/$ADDR"

if [ ! -f "$STATE_FILE" ]; then
    # --- ACTIVAR MODO FOCUS EN ESTA VENTANA ---
    
    # 1. Quitar transparencia (la hace opaca)
    hyprctl setprop address:"$ADDR" opaque true
    
    # 2. Hacerla full size (fullscreen modo 1 para mantener la barra, o 0 para total)
    hyprctl dispatch fullscreen 0
    
    # Guardar estado para saber que esta ventana está en focus mode
    touch "$STATE_FILE"
else
    # --- DESACTIVAR MODO FOCUS EN ESTA VENTANA ---
    
    # 1. Devolver transparencia normal
    hyprctl setprop address:"$ADDR" opaque false
    
    # 2. Quitar fullscreen
    hyprctl dispatch fullscreen 0
    
    # Eliminar archivo de estado
    rm "$STATE_FILE"
fi
