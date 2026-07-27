#!/bin/zsh

VPN_NAME="$1"
VPN_DIR="~/Downloads" #Указываем любую папку с конфигами


echo "Какое действие совершим?"
echo "1 - Включим соединение - UP"
echo "2 - Отключаем соединение - Down"

read "choice?Выберите вариант (1 или 2): "

case $choice in
    1)
	cd /home/imawr/OpenVpn
	ls -a
        read "VPN_NAME?Введите название конфига: "
	
	echo "Запуск VPN..." "$VPN_NAME..."
	sudo openvpn --config "$VPN_DIR/$VPN_NAME.ovpn" --daemon "$VPN_NAME"
        ;;
    2)
        echo "Отключаем VPN..."
        sudo pkill openvpn
        ;;
    *)
        echo "ERROR"
        exit 1
        ;;
esac

