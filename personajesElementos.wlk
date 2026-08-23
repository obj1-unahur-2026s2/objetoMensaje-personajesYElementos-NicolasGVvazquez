object luisa{
    var personajeActivo = mario
    method cambiarPersonaje(nuevoPersonaje) {personajeActivo = nuevoPersonaje}
    method aparece(unElemento){personajeActivo.encontrar(unElemento)}
}
object floki{
    var armaActual = ballesta
    method cambiarDeArma(armaNueva) { armaActual = armaNueva }
    method encontrar(elemento){
        if (armaActual.estaCargada()){
            elemento.recibirAtaque(armaActual.potencia())
            armaActual.registrarUso()
        }
    }
}
object mario{
    var valorRecolectado = 0
    var ultimoElementoEncontrado = aurora
    method encontrar(elemento){
        valorRecolectado += elemento.puntosQueOtorga()
        elemento.recibirTrabajo()
        ultimoElementoEncontrado = elemento
    }
    method estaFeliz() = valorRecolectado >= 50 or ultimoElementoEncontrado.altura() >= 10
}
object aurora{
    method estaViva() = true
    method altura() = 1
}
object tipa{
    var altura = 8
    method recibirTrabajo() {}
    method recibirAtaque(potencia) {}
}
object ballesta{
    var cantidadDeFlechas = 10
    method potencia() = 4
    method registrarUso() {cantidadDeFlechas -= 1}
    method estaCargada() = cantidadDeFlechas > 0
}
object jabalina{
    var estaCargada = true
    method potencia() = 30
    method registrarUso() {estaCargada = false}
    method estaCargada() = estaCargada
}
object castillo{
    var nivelDeDefensa = 150
    method altura() = 20
    method puntosQueOtorga() = nivelDeDefensa / 5
    method recibirTrabajo(){
        if(nivelDeDefensa <= 180){
            nivelDeDefensa += 20
        }
    }
    method recibirAtaque(potencia){
        nivelDeDefensa -= potencia
    }
}