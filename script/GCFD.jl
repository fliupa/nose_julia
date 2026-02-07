using Base64

function descargar_archivo_pro(nombre_archivo::String)
    if !isfile(nombre_archivo)
        error("¡Error! El archivo '$nombre_archivo' no existe.")
    end

    # Leer y codificar el archivo
    bytes = read(nombre_archivo)
    b64 = base64encode(bytes)

    # Crear un identificador único para el botón (por si usas varios)
    id_boton = "btn_" * replace(nombre_archivo, "." => "_")

    html_boton = """
    <button id="$id_boton" style="
        background-color: #4CAF50;
        border: none;
        color: white;
        padding: 10px 20px;
        text-align: center;
        text-decoration: none;
        display: inline-block;
        font-size: 14px;
        margin: 4px 2px;
        cursor: pointer;
        border-radius: 8px;">
        Descargar $nombre_archivo
    </button>

    <script>
        document.getElementById('$id_boton').onclick = function() {
            var a = document.createElement('a');
            a.href = 'data:application/pdf;base64,$b64';
            a.download = '$nombre_archivo';
            document.body.appendChild(a);
            a.click();
            document.body.removeChild(a);
        };
    </script>
    """

    display("text/html", html_boton)
end
