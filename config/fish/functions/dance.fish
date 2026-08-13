function dance --description "Muestra el gif de anime bailando en la terminal de Kitty"
    if count $argv > 0
        kitty +kitten icat $argv /home/tommy/Descargas/anime-dance-anime.gif
    else
        # Por defecto lo alinea al centro y espera una tecla para salir (--hold)
        kitty +kitten icat --align center --hold /home/tommy/Descargas/anime-dance-anime.gif
    end
end
