import cosas.*
object camion {
    const pesoTara = 1000 //Kilos

    const pesoMax = 2500 // 
    const cosasCargadas = [knightRider]
    method cargar(unaCosa){
        cosasCargadas.add(unaCosa)
    }
    method descargar(unaCosa){
        if (cosasCargadas.contains(unaCosa)){
            cosasCargadas.remove(unaCosa)
        }
    }
    method pesoTotal(){
        return (cosasCargadas.sum({cosa => cosa.peso()}) + pesoTara)
    }
    method losPesosSonPares(){
        return(cosasCargadas.all{cosa => cosa.peso().even()})
    }
    method hayCosaDePeso(peso){
        return(cosasCargadas.any{cosa => cosa.peso() == peso})
    }
    method primerElementoDePeligrosidad(peligrosidad){
        return(cosasCargadas.find{cosa => cosa.peligrosidad() == peligrosidad})
    }
    method elementosPeligrosos(peligrosidad){
        return(cosasCargadas.filter{cosa => cosa.peligrosidad() > peligrosidad})
    }
    method elementosMasPeligrososQue(unaCosa){
        return(self.elementosPeligrosos(unaCosa.peligrosidad()))
    }
    method superaLaCapacidad() {
        return(self.pesoTotal() > pesoMax)
    }
    method puedeCircularEnRuta(peligrosidad){
        return(
            not self.superaLaCapacidad() &&
            self.elementosPeligrosos(peligrosidad).isEmpty()
        )
    }
    method tieneUnaCosaEntreValores(minimo,maximo){
        return(
            cosasCargadas.any{cosa => cosa.peso().between(minimo, maximo)}
        )
    }
    method cosaMasPesada(){
        return(cosasCargadas.max({cosa => cosa.peso()}))
    }
}