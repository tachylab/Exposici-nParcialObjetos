class Estudiante {
    //Atributos
    const edad
    const estilosDominados = #{}
    //Booleanos
    method dominaElEstilo(estiloConsultado) {
        return estilosDominados.any(
            {estiloDominado => estiloDominado == estiloConsultado})
    }
    method dominaAlgunEstilo() {
        return not estilosDominados.isEmpty()
    }
    method dominaAlgunEstiloRelajante() {
        return estilosDominados.any({estilo => estilo.esRelajante()})
    }
    method esMenor() {
        return edad < 13
    }
}

//Estilos

class Estilo {
    method esRelajante()
}

object crol inherits Estilo {
    override method esRelajante() {
        return false
    }
}

object pecho inherits Estilo {
    override method esRelajante() {
        return true
    }
}

object espalda inherits Estilo {
    override method esRelajante() {
        return true
    }
}

object mariposa inherits Estilo {
    override method esRelajante() {
        return false
    }
}