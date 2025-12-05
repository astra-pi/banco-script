#!/bin/bash

saldo=1000

mostrar_saldo() {
    echo "Tu saldo actual es: ${saldo}"
}

depositar() {
    echo "Ingresa la cantidad de dinero:"
    read cantidad
    if [[ ! "$cantidad" =~ ^[0-9]+$ ]] || (( cantidad <= 0 )); then
        echo "Error, introduce un número válido"
    else
        saldo=$((saldo + cantidad))
        echo "Has depositado $cantidad. Tu nuevo saldo es $saldo"
    fi
}

retirar() {
    echo "Ingresa la cantidad a retirar:"
    read cantidad
    if [[ ! "$cantidad" =~ ^[0-9]+$ ]] || (( cantidad <= 0 )); then
        echo "Error, número no válido"
    elif (( cantidad > saldo )); then
        echo "Error, saldo insuficiente"
    else
        saldo=$((saldo - cantidad))
        echo "Has retirado $cantidad. Tu nuevo saldo es $saldo"
    fi
}

menu() {
    while true; do
        echo "Bienvenido a tu aplicación de banco -----"
        echo "1. Mostrar saldo actual"
        echo "2. Ingresar dinero"
        echo "3. Sacar dinero"
        echo "4. Salir"
        read -p "Introduce un número del 1 al 4: " opcion
        case $opcion in
            1)
                mostrar_saldo
                ;;
            2)
                depositar
                ;;
            3)
                retirar
                ;;
            4)
                echo "Gracias por usar esta aplicación, saliendo…"
                exit 0
                ;;
            *)
                echo "Error, opción inválida, por favor introduce un número del 1 al 4"
                ;;
        esac
    done
}

menu
