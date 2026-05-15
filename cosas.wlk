object knightRider{
    method peso() = 500
    method peligrosidad() = 10
    method espacioQueOcupa() = 1
}
object bumblebee {
    var transformadoEn = bumblebeeAuto
    method peso() = 800
    method peligrosidad() = transformadoEn.peligrosidad()
    method transformacion(forma){
        transformadoEn = forma
    }
    method espacioQueOcupa() = 2
}
object bumblebeeAuto{
    method peso() = bumblebee.peso()
    method peligrosidad() = 15
    method espacioQueOcupa() = 2
}

object bumblebeeRobot{
    method peso() = bumblebee.peso()
    method peligrosidad() = 30
    method espacioQueOcupa() = 2
}


object paqueteDeLadrillo {

    var cantidadDeLadrillos = 1
    method peso() = cantidadDeLadrillos * ladrillo.peso()
    method peligrosidad() = 2
    method cantidadDeLadrillos(unaCantida) {
        cantidadDeLadrillos = unaCantida
    }
    method espacioQueOcupa() = if (cantidadDeLadrillos < 100) 1 else if (cantidadDeLadrillos < 300) 2 else 3
  
}

object ladrillo {
    method peso() = 2
    method peligrosidad() = 0
    method espacioQueOcupa() = 0
}

object arenaAGranel {
    var peso = 1
    method peso() = peso
    method nuevoPeso(unPeso) {
        peso = unPeso
    }
    method peligrosidad() = 1 
    method espacioQueOcupa() = 1
  
}

object bateriaAntiaerea {
    const pesoConMisiles = 300
    const pesoSinMisiles = 200
    const peligrosidadConMisiles = 100
    const peligrosidadSinMisiles= 0
    const espacioQueOcupaConMisiles = 2
    const espacioQueOcupaSinMisiles = 1

    var peso = pesoConMisiles      
    var peligrosidad = peligrosidadConMisiles
    var hayMisil = true
    var espacioQueOcupa = 2
    method peso() = peso
    method peligrosidad() =  peligrosidad
    method espacioQueOcupa() = espacioQueOcupa
    method cargarODescargarMisil() {
      hayMisil = not hayMisil
      peso = if (hayMisil) pesoConMisiles else pesoSinMisiles
      peligrosidad = if (hayMisil) peligrosidadConMisiles else peligrosidadSinMisiles
      espacioQueOcupa = if (hayMisil) espacioQueOcupaConMisiles else espacioQueOcupaSinMisiles
    }
}

object contenedorPortuario{
    const pesoBase = 100
    const cosasDentro = []
    method añadir(cosa){
        cosasDentro.add(cosa)
    }
    method retirar(cosa){
        if (cosasDentro.contains(cosa)){
            cosasDentro.remove(cosa)
        }
    }
    method peso() = cosasDentro.sum({c => c.peso()}) + pesoBase
    method peligrosidad() = cosasDentro.sum({c => c.peligrosidad()})
    method espacioQueOcupa() = 1 + cosasDentro.sum({c => c.espacioQueOcupa()})
}

object residuosRadioctivos {
    var peso = 1
    method peso(unPeso) {
        peso = unPeso
    }
    method peligrosidad() = 200
    method espacioQueOcupa() = 1

}

object embalajeDeSeguridad {
    const objetoEmbalado = knightRider
    method peso() = objetoEmbalado.peso()
    method peligrosidad() = objetoEmbalado.peligrosidad()/2
    method espacioQueOcupa() = 2
}