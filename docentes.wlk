class Docente {
    const poseeTituloGuardavidas

    method puedeDictarClasesAEn(estudiante, curso)

    method poseeTituloGuardavidas() {
        return poseeTituloGuardavidas
    }
}

class DocenteDedicado inherits Docente {
    const estiloDedicado

    override method puedeDictarClasesAEn(estudiante, curso) {
        return estudiante.dominaElEstilo(estiloDedicado)
    }
}

class DocenteExterno inherits Docente {
    const limiteEstudiantesMenores

    method quedanCuposParaMenoresEn(curso) {
        return limiteEstudiantesMenores > curso.cantidadMenoresInscriptos()
    }
    override method puedeDictarClasesAEn(estudiante, curso) {
        return not estudiante.esMenor() or self.quedanCuposParaMenoresEn(curso)
    }
}

class DocenteBasico inherits Docente {
    override method puedeDictarClasesAEn(estudiante, curso) {
        return true
    }
}