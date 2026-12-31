# eww-widgets

Widgets de [eww](https://github.com/elkowar/eww) para **Hyprland**, con controles de Wi-Fi, Bluetooth y sesión. Los colores los genera [pigmento](https://github.com/5T4RK11LLER/pigmento).

## Scripts

| Script | Función |
|---|---|
| `wifi-scan.sh` | busca redes Wi-Fi |
| `wifi-connect.sh` | conecta a una red |
| `bt-scan.sh` | busca dispositivos Bluetooth |
| `bt-connect.sh` | conecta un dispositivo |
| `bt-status.sh` | consulta el estado del Bluetooth |
| `bt-toggle.sh` | enciende o apaga el Bluetooth |
| `suspend.sh` | suspende el equipo |
| `logout.sh` | cierra la sesión |

Los estilos están en `styles/` (`base.scss` y `glass.scss`).

## Requisitos

- Hyprland y `eww`
- NetworkManager, para el Wi-Fi
- BlueZ y `bluez-utils`, para el Bluetooth
- [pigmento](https://github.com/5T4RK11LLER/pigmento), con al menos un tema generado

## Instalación

Si ya tienes una configuración de eww, guárdala primero:

```bash
mv ~/.config/eww ~/.config/eww.backup
```

Clona el repositorio y da permiso de ejecución a los scripts:

```bash
git clone https://github.com/5T4RK11LLER/eww-widgets.git ~/.config/eww
chmod +x ~/.config/eww/scripts/*.sh
```

Genera un tema y arranca eww:

```bash
pigmento ruta/a/tu/imagen.jpg
eww daemon
```

Para ver las ventanas disponibles y abrir una:

```bash
eww list-windows
eww open NOMBRE_DE_LA_VENTANA
```

## Colores

pigmento genera `~/.config/hypr/generated/colors.scss`, que se importa desde los estilos de eww. Si la ruta contiene `/home/...`, cámbiala por la de tu usuario.

## Problemas comunes

- **Los colores no cargan:** comprueba que existe `colors.scss` y que la ruta del `@import` es correcta.
- **Un botón no hace nada:** ejecuta su script en la terminal y revisa `eww logs`.
