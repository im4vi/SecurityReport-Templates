# LaTeX Setup Automation (Linux)

Script en Bash para automatizar la instalación y configuración de un entorno LaTeX completo con visualización en tiempo real.



## Características:

Instalación automática de:
  - `latexmk`
  - `zathura`
  - `texlive-full`
- Configuración de visor PDF por defecto
- Compilación en tiempo real
- Interfaz visual


## Instalación

```bash
git clone https://github.com/im4vi/SecurityReport-Templates.git
cd SecurityReport-Templates
chmod +x setup.sh
sudo ./setup.sh
```

Nuestro flujo de trabajo será abrir 2 terminales. En una tendremos nuestro compilador y en la otra nuestro editor.
Para usarlo, simplemente en nuestro compilador haremos:

```bash
latexmk -pdf Documento.tex -pvc
```
Y abrimos con nuestro editor el *.tex:

```bash
nvim Plantilla.tex
```

