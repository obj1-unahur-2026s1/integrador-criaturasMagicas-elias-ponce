class Criaturas{
    var property poderMagico
    const property astucia
    var rol

    method poderOfensivo() = poderMagico * 10 + rol.extra()
    method esFormidable() = self.esAstuta() or self.esExtraordinaria()

    method esAstuta()
    method esExtraordinaria() = rol.condicionExtraordinaria(self)

    method cambioDeRol() {
        rol = rol.cambiarRolDeCriatura()
    }

    method variarPoderMagicoA(unValor){
        poderMagico *= 1 + unValor * 0.01
    }
}

class Hada inherits Criaturas{
    var kilometrosQuePuedenVolar = 2

    method kilometrosQuePuedeVolar() = kilometrosQuePuedenVolar

    method aumentarKilometraje(kilometros) {
        kilometrosQuePuedenVolar = (kilometrosQuePuedenVolar + kilometros).min(25)
    }
    
    override method esAstuta() = astucia > 50

    override method esExtraordinaria() = super() and kilometrosQuePuedenVolar > 10
}

class Duende inherits Criaturas{
    override method poderOfensivo() = super() * 1.1

    override method esAstuta() = false
}

//Rooles disponibles

object guardian{
    method extra() = 100
    method condicionExtraordinaria(criatura) = criatura.poderMagico() > 50

    method cambiarRolDeCriatura() = 
        new Domador(criaturasMitologicas = [new CriaturaMitologica (edadCriatura = 1, tieneCuernosCriatura = false)]) 
}


class Domador {
    const property criaturasMitologicas = []
    
    method agregarCriaturaMitologica(unaCriatura){criaturasMitologicas.add(unaCriatura)}
    method agregarCriaturasMitologicas(criaturas){criaturasMitologicas.addAll(criaturas)}
    method quitarCriaturaMitologica(criatura){criaturasMitologicas.remove(criatura)}
    method quitarCriaturasMitologicas(criaturas){criaturasMitologicas.removeAll(criaturas)}

    method cantidadDeCriraturasMitologicasConCuernos() = criaturasMitologicas.count({c => c.tieneCuernosCriatura()})

    method extra() = 150 * self.cantidadDeCriraturasMitologicasConCuernos()

    method todasLasMascotasSonVeteranas() = criaturasMitologicas.all({m => m.esVeterana()})

    method condicionExtraordinaria(criatura) = criatura.poderMagico() >= 15 and self.todasLasMascotasSonVeteranas()

    method cambiarRolDeCriatura(){
        if (self.cantidadDeCriraturasMitologicasConCuernos() == 0){
            self.error("Ritual cancelado")
        }
        else{
           hechicero
        }
    }
}


object hechicero{
    method extra() = 0
    method condicionExtraordinaria(criatura) = true

    method cambiarRolDeCriatura() = guardian
}

//-----------------

class CriaturaMitologica{
    const property edadCriatura 
    const property tieneCuernosCriatura 

    method esVeterana() = self.edadCriatura() >= 10
}
