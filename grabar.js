let segundos = 60;
const cronometro = document.getElementById("cronometro");
const mensaje = document.getElementById("mensaje");

const intervalo = setInterval(() => {
  segundos--;
  cronometro.textContent = segundos;

  if (segundos <= 0) {
    clearInterval(intervalo);
    cronometro.style.display = "none";
    mensaje.style.display = "block";
  }
}, 1000);
