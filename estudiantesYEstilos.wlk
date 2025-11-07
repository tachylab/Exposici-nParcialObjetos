class Estudiante {
    //Atributos
    const edad
    const estilosDominados = #{}
    //Metodos lookup
    method edad() {
        return edad
    }
    method estilosDominados() {
        return estilosDominados
    }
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
object crol {
    method esRelajante() {
        return false
    }
}

object pecho {
    method esRelajante() {
        return true
    }
}

object espalda {
    method esRelajante() {
        return true
    }
}

object mariposa {
    method esRelajante() {
        return false
    }
}