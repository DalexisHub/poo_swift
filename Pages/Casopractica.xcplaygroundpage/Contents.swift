

class SEDE {
    private var codigo: String = ""
    private var nombre: String = ""
    private var direccion: String = ""
    private var departamentos: [DEPARTAMENTO] = []
}

class DEPARTAMENTO {
    private var codigo: String = ""
    private var sede: SEDE?
    private var nombre: String = ""
    private var jefe: JEFE?
    private var carreras: [String] = []
}

class PERSONA {
    public var codigo: String = ""
    public var dni: String = ""
    public var nombre: String = ""
    public var apellido_p: String = ""
    public var apellido_m: String = ""
    public var direccion: String = ""
    public var phone: Int = 0
    
    public func obtenerInformacion() -> String {
        return "\(nombre) \(apellido_p) \(apellido_m) - DNI: \(dni) numero: \(phone) direccion \(direccion)"
    }
}

class JEFE: PERSONA {
    private var departamento: DEPARTAMENTO?
}

class ESTUDIANTE: PERSONA {
    public var colegios: [String] = []
}

class DOCENTE: PERSONA {
    public var nroHorasDictado: Int = 0
    
    public func obtenerNombreCompleto() -> String {
        return "\(nombre) \(apellido_p) \(apellido_m)"
    }
}

class DOCENTETC: DOCENTE {
    override public func obtenerInformacion() -> String {
        return "Docente Tiempo Completo: " + super.obtenerInformacion()
    }
}

class DOCENTETP: DOCENTE {
    public var horasDictado: Int = 0
}

class TUTOR: DOCENTETC {
    private var ciclosAsignados: [String] = []
}

class CONSULTOREXTERNO: DOCENTETP {
    
    override public func obtenerInformacion() -> String {
        return "Consultor Externo Especializado: " + super.obtenerInformacion()
    }
}

let estudiante1 = ESTUDIANTE()
estudiante1.nombre = "Diego"
estudiante1.apellido_p = "ccaihuari"
estudiante1.apellido_m = "tintaya"
estudiante1.dni = "76543210"
estudiante1.colegios = ["Colegio saco oliveros"]
estudiante1.direccion = "Av. cascanueces"
estudiante1.phone = 987654321


print(estudiante1.obtenerInformacion())
