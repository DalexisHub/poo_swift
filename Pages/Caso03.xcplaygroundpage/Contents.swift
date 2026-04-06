class Persona {
    var nombre: String
    var edad: Int
    
    init(nombre: String, edad:Int) {
        self.nombre = nombre
        self.edad = edad
    }
    
    func presentarse() {
        print("👋 Hola, soy \(nombre) y tengo \(edad) años.")
    }
}

class Estudiante: Persona {
    var curso: String
    
    init(nombre: String, edad: Int, curso: String) {
        self.curso = curso
        super.init(nombre: nombre, edad: edad)
    }
    
    override func presentarse() {
        print("👩‍🎓 Soy la estudiante \(nombre), tengo \(edad) años y estudio \(curso).")
    }
}

class Profesor: Persona {
    var especialidad: String
    
    init(nombre: String,edad: Int, especialidad: String) {
        self.especialidad = especialidad
        super.init(nombre: nombre, edad: edad)
    }
    
    override func presentarse() {
        print("🧑‍🏫 Soy el profesor \(nombre), tengo \(edad) años y enseño \(especialidad).")
    }
}

let estudiante = Estudiante(nombre: "Lucía", edad: 21, curso: "Programación en Móviles")
estudiante.presentarse()

let profesor = Profesor(nombre: "Jaime Gomez", edad: 35, especialidad: "Desarrollo iOS")
profesor.presentarse()
