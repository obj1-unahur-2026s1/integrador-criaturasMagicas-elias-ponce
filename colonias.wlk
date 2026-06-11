import criaturas.*
class Colonias{
    const criaturasDeLaColonia = []
    const property areaOcupada
    
    method conquistarAreaDelParque(unAreaInvasora){
        if (self.poderOfensivoDeColonia() > unAreaInvasora.poderDenfesivoDeArea())
            unAreaInvasora.cambiarDominioDelArea(self)
        else
            self.efectosDeSufrirLaDerrota()
    }
    
    method poderOfensivoDeColonia() = criaturasDeLaColonia.sum({c => c.poderOfensivo()})

    method cantidadDeCriaturasFormidablesColonia() = criaturasDeLaColonia.count({c => c.esFormidable()})

    method porcentajeAtribuidoPorDerrota() = 15

    method efectosDeSufrirLaDerrota(){
        criaturasDeLaColonia.forEach({c => c.variarPoderMagicoA(- self.porcentajeAtribuidoPorDerrota())})
    }
}