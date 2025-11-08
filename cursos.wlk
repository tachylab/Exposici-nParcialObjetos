class Curso {
    //Atributos
    const inscriptos = #{}
    const docente
    const cupoMaximo
    //Metodos Lookup
    method inscriptos() {
        return inscriptos
    }
    method cupoMaximo() {
        return cupoMaximo
    } 
    //Consultas simples
    method numeroInscriptos() {
        return inscriptos.size()
    }
    method cantidadMenoresInscriptos() {
        return inscriptos.count({estudiante => estudiante.esMenor()})
    }
    //Booleanos
    method estaInscrito(estudiante) {
        return inscriptos.contains(estudiante)
    }
    method hayVacantesDisponibles() {
        return self.numeroInscriptos() != self.cupoMaximo()
    }
    method puedeInscribirse(estudiante) {
        return not self.estaInscrito(estudiante) and
                    self.hayVacantesDisponibles() and
                    docente.puedeDictarClasesAEn(estudiante, self)

    }
    //Validacion
    method validarInscribirA(estudiante) {
        if (not self.puedeInscribirse(estudiante)) {
            self.error("El estudiante " + estudiante + " no puede inscribirse")
        }
    }
    //Metodos funcionales
    method inscribirA(estudiante) {
        self.validarInscribirA(estudiante)
        self.inscribir(estudiante)
    }
    method inscribir(estudiante) {
        inscriptos.add(estudiante)
    }
}

class CursoBase inherits Curso {
    override method puedeInscribirse(estudiante) {
        return super(estudiante) and  
        (estudiante.dominaAlgunEstilo() or
        docente.poseeTituloGuardavidas())
    }
}

class CursoEscuelitaNiños inherits CursoBase {
    override method puedeInscribirse(estudiante) {
        return super(estudiante) and estudiante.esMenor()
    }
}

class CursoTerapeutico inherits Curso {
    override method puedeInscribirse(estudiante) {
        return super(estudiante) and estudiante.DominaAlgunEstiloRelajante()
    }
}