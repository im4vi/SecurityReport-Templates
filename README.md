sudo apt update
sudo apt install latexmk zathura texlive-full -y

hacer: 

xdg-mime query default application/pdf
xdg-mime default zathura.desktop application/pdf

cd ~/.config && mkdir latexmk
nano con esto dentro: $pdf_previewer = "zathura"; >> latexmkrc (tanto para user no privilegiado como para root)


Creación del documento:

cd /directorio/documento
touch Documento.tex

Para crear el formato pdf:

latexmk -pdf Documento.tex -pvc

Esto lo hacemos así para poder ir modificando el documento en tiempo real, de forma que en una ventana compilamos y en la otra vamos modificando y viendo los cambios.


