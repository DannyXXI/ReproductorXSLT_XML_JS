<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    
    <xsl:output method="html" indent="yes"/>  <!-- indica que el resultado sera HTML formateado -->
    
    <xsl:template match="/">  <!-- la busqueda comienza desde la raíz del XML -->
        
        <html lang="es">   
            <head>
                <title><xsl:value-of select="reproductor/titulo"/></title> <!-- titulo para el HTML -->
                <meta charset="UTF-8"/>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet"/>
                <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css"/>
                <link rel="icon" type="image/x-icon">
                    <xsl:attribute name="href">
                        <xsl:value-of select="reproductor/favicon"/>  <!-- ruta para el favicon -->
                    </xsl:attribute>
                </link>
                <link rel="stylesheet" type="text/css">
                    <xsl:attribute name="href">
                        <xsl:value-of select="reproductor/archivoCSS"/>  <!-- ruta para el archivo CSS -->
                    </xsl:attribute>
                </link>
            </head>
            <body>
                <!-- contenedor del reproductor -->
                <div class="text-center">
                    
                    <!-- imagen que se muestra en el reproductor -->
                    <img alt="imagen">
                        <xsl:attribute name="src">
                            <xsl:value-of select="reproductor/imgInicial"/>   <!-- ruta para la imagen -->
                        </xsl:attribute>
                    </img>
                    
                    <!-- cancion que se escucha en el reproductor -->
                    <audio id="audio" src= ""></audio>
                        
                    
                    
                    <!-- barra de progreso de la cancion -->
                    <div class="my-3 w-75">
                        <input type="range" id="progreso" min="0" max="100" value="0" class="form-range" step="0.1" oninput="duracionAudio(this.value)"/>
                    </div>
                    
                    <!-- panel de botones (play, pausar, parar y rebobinar) -->
                    <div class="btn-group my-3" role="group" aria-label="controles de audio">
                        <button class="btn btn-success" onclick="playAudio()"><i class="bi bi-play-fill"></i></button>
                        <button class="btn btn-warning" onclick="pauseAudio()"><i class="bi bi-pause-fill"></i></button>
                        <button class="btn btn-danger" onclick="stopAudio()"><i class="bi bi-stop-fill"></i></button>
                        <button class="btn btn-info" onclick="rewindAudio()"><i class="bi bi-rewind-fill"></i></button>
                    </div>
                    
                    <!-- barra del volumen de la cancion -->
                    <div class="my-3 w-50 d-flex align-items-center justify-content-center">
                        <i class="bi bi-volume-down me-2"></i>
                        <input type="range" id="volumen" min="0" max="1" step="0.01" value="1" class="form-range w-75" oninput="volumenAudio(this.value)"/>
                        <i class="bi bi-volume-up ms-2"></i>
                    </div>
                    
                    <!-- panel de botones para ir a una cancion determinada -->
                    <div class="botonesCanciones d-flex flex-column align-items-center my-3">
                    
                        <!-- se recorren todas las canciones registradas en el XML -->
                        <xsl:for-each select="reproductor/canciones/cancion">
                            
                            <!-- si es el primer elemento de una fila (divisible entre 3) se abre div -->
                            <xsl:if test="(position() - 1) mod 3 = 0">
                                <xsl:text disable-output-escaping="yes"><![CDATA[<div class="d-flex w-100 mb-2">]]></xsl:text>  <!-- permite los caracteres <> y se encapsula como texto -->
                            </xsl:if>
                            
                            <!-- boton que lleva a una cancion (3 por fila) -->
                            <button class="btn btn-primary flex-fill mx-1">
                                <xsl:attribute name="onclick">cargarCancion(<xsl:value-of select="codigo"/>)</xsl:attribute> <!-- codigo de la cancion -->
                                <xsl:value-of select="nombre"/>
                            </button>
                            
                            <!-- si es el ultimo elemento de una fila (el tercero) se cierra el div -->
                            <xsl:if test="position() mod 3 = 0">
                                <xsl:text disable-output-escaping="yes"><![CDATA[</div>]]></xsl:text> <!-- permite los caracteres <> y se encapsula como texto -->
                            </xsl:if>  
                        </xsl:for-each>
                    </div>       
             </div> 
                
             <!-- archivo JS -->
             <script>
                <xsl:attribute name="src">
                     <xsl:value-of select="reproductor/archivoJS"/>   <!-- ruta para el archivo JS -->
                </xsl:attribute>
             </script>
                
            </body>
        </html>
        
    </xsl:template>
    
</xsl:stylesheet>