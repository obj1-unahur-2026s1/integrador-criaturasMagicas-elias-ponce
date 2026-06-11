import colonias.*
import criaturas.*

class Area{
    var coloniaQueLaDomina

    method poderDenfesivoDeArea() 

    method cambiarDominioDelArea(unArea) {
        coloniaQueLaDomina = unArea
    }
}

class LosClaros inherits Area{
    override method poderDenfesivoDeArea() = 100 + coloniaQueLaDomina.poderOfensivoDeColonia()
}


class LosCastillos inherits Area{
    override method poderDenfesivoDeArea() = 200 * coloniaQueLaDomina.cantidadDeCriaturasFormidablesColonia()
}