// variables sobre elementos del HTML
let audio = document.getElementById("audio");
let imagen = document.querySelector("img");
let body = document.querySelector("body");
let barraProgreso = document.querySelector("#progreso");

const archivoXML = "reproductor.xml"; // ruta del archivo XML
let canciones = []; // array que almacenara las canciones del XML

function playAudio() { audio.play(); }    // metodo para reproducir el audio

function pauseAudio() { audio.pause(); }  // metodo para pausar el audio

function rewindAudio() { audio.currentTime = 0; }  // metodo para rebobinar el audio al inicio

function volumenAudio(value) { audio.volume = value; } // metodo para ajustar el volumen del audio

// metodo para detener el audio
function stopAudio() {                     
    audio.pause();
    audio.currentTime = 0;
}

// metodo para ajustar la duracion del audio segun el valor de la barra de progreso
function duracionAudio(value){
    if (audio.duration > 0) {
        audio.currentTime = (value / 100) * audio.duration; // se ajusta el tiempo actual del audio segun el valor de la barra de progreso
    }
}

// evento para actualizar la barra de progreso del audio
audio.addEventListener("timeupdate", function() {
    if (audio.duration > 0){
        barraProgreso.value = (audio.currentTime / audio.duration) * 100; // se actualiza el valor de la barra de progreso
    }
});

// metodo para actualizar el audio, la imagen y el fondo del reproductor
function actualizarReproductor(audioNuevo, imagenNueva, fondoNuevo) {
    audio.src = audioNuevo;
    imagen.src = imagenNueva;
    body.style.backgroundImage = "url('" + fondoNuevo + "')";
    playAudio();
}

// metodo para cargar el archivo XML y guardar las canciones en el array
function cargarXML() {
    fetch(archivoXML)
        .then(response => response.text())
        .then(data => {
            // se parsea el texto XML en un objeto DOM
            const parser = new DOMParser();
            const xmlDoc = parser.parseFromString(data, "application/xml");

            const lista = xmlDoc.getElementsByTagName("cancion"); // se guardan todas los elementos "cancion" en un array

            // se recorre el array de canciones para guardarlas en el array global
            for (let i = 0; i < lista.length; i++) {

                canciones.push({
                    codigo: parseInt(lista[i].getElementsByTagName("codigo")[0].textContent),
                    archivo: lista[i].getElementsByTagName("archivo")[0].textContent,
                    imagen: lista[i].getElementsByTagName("imagen")[0].textContent,
                    fondo: lista[i].getElementsByTagName("fondo")[0].textContent
                })
            }
            console.log(canciones) // se imprime el array de canciones en la consola para verificar que se cargo correctamente
        })
        .catch(error => console.error("Error cargando el XML:", error));
}

window.addEventListener("DOMContentLoaded", cargarXML); // se carga el XML cuando el DOM este listo

// metodo para cargar una cancion segun su codigo
function cargarCancion(codigoID) {
    const cancion = canciones.find(c => c.codigo === codigoID); // se busca la cancion en el array que coincida con el codigoID

    if (cancion) {
        actualizarReproductor(cancion.archivo, cancion.imagen, cancion.fondo); // si existe, se actualiza el reproductor
    } else {
        console.error("Cancion no encontrada con el codigo:", codigoID);
    }
}