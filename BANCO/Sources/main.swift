// The Swift Programming Language
// https://docs.swift.org/swift-book

/*
var saludo: String = "Saludos Swift"
print("\nHello, world!")
print("\n", saludo)

saludo = "Salu2 tecmi!"
print("\n", saludo)

// ejemplo de constante string
let adios: String = "adios swift"
print("\n", adios)

// ejemplo de entero
var edad: Int = 20
print("\nLa edad del profe es:", 35, "años")
print("\nMi edad es:", edad, "años")

// ejemplo de double
var dinero:  Double = 13.50
print("\nTenia $", dinero, "Pero me lo gaste y ahora tengo $", dinero-13.50, ":c")
dinero = dinero - 13.50
print("\nSi, me lo gaste!! tengo $", dinero, ":ccc")

// ejemplo de booleano
var logica: Bool = true
print(logica) //verdadero
print(!logica) //falso

// ejemplo de caracter
var caracter: Character = "@"
print("\n", caracter)

// ejemplo de flotante
var flotante: Float = 11.99
print("\n", flotante)

//actividad 5
// condicional
var nombre = "juan"
if nombre == "pedro"{
    print("el nombre es correcto")
} else{
    print("el nombre es incorrecto")   
}
// condicional boolean 
var estaLloviendo = true
if !estaLloviendo{
    print("No está lloviendo")
} else{
    print("Está lloviendo")
    
}
// condicional boolean AND
let temperatura = 70
if temperatura >= 65 && temperatura <= 75{
    print("la temperatura es correcta")
} else if temperatura < 65{
    print("está muy frio")   
} else{
    print("está muy caliente")   
}
// condicional boolean OR
if temperatura == 64 || temperatura <= 75{
    print("la temperatura es correcta")
} else if temperatura == 65{
    print("está muy frio")   
} else{
    print("está muy caliente")   
}
// switch case: puedes evaluar varios valores en un mismo caso a, b, c, d
var genero = "terror"
switch genero {
case "terror":
    print("el genero de terror es correcto")
case "comedia":
    print("el genero es incorrecto")
case "romance":
    print("el genero es incorrecto")
default:
    print("no es un genero")   
}

// como pedir inputs
print("ingresa tu nombre: ")
var name = readLine()
print ("tu nombre es: \(name!)")

*/

// arreglos
// let juguetes = ["pelota", "osito", "carrito", "muñeca", "cocinita"]
// var i = 0
// var op = 0

// for i in juguetes{
//     print(juguetes)
// }


// for i in 0..<3{
//     print(juguetes)   
// }

// while i<3 {
//     print(juguetes[i])
//     i+=1
// }

// repeat{
//     print("di el numero de indice que quieres imprimir del 0 al 4")
    
//     if let opcion = readLine() , let eleccion = Int(opcion){
//         op=eleccion
//         print(juguetes[op])
//     }else {
//         print("intenta de nuevo")
//         op = 0
//     }
// }while op < 5 && op > -1

struct Empleado {
    var nombre: String
    var numEmpleado: Int
    var contraseña: String
    var puesto: String
}

struct Cliente {
    var apP: String?
    var apM: String?
    var nombre: String?
    var numCuenta: Int?
    var tipoCliente: Int?
    var fechaNac: String?
    var rfc: String?
    var saldo: Double = 0.0 // saldo inicia en 0 por defecto
    var añoVenc: Int?
    var nip: Int?
    var ID_user: Int?
}

var dbEmpleados: [Empleado] = [
    Empleado(nombre: "Carlos López", numEmpleado: 1001, contraseña: "clave123", puesto: "Ejecutivo"),
    Empleado(nombre: "Ana Torres", numEmpleado: 1002, contraseña: "pass456", puesto: "Cajera"),
    Empleado(nombre: "Luis Gómez", numEmpleado: 1003, contraseña: "banco789", puesto: "Gerente")
]

var dbClientes: [Cliente] = []

@MainActor
func crearClientes() {
    print("¿Cuántos clientes quieres agregar?: ")
    if let cant = readLine(), let cantInt = Int(cant), cantInt > 0 {
        for i in 0..<cantInt {
            var nuevo = Cliente()
            
            print("Ingresa el apellido paterno:")
            nuevo.apP = readLine()?.uppercased()
            
            print("Ingresa el apellido materno:")
            nuevo.apM = readLine()?.uppercased()
            
            print("Ingresa el nombre:")
            nuevo.nombre = readLine()?.uppercased()
            
            print("Ingresa el número de cuenta:")
            if let entrada = readLine(), let num = Int(entrada) {
                nuevo.numCuenta = num
            } else {
                print("Número inválido, se omitirá.")
            }
            
            print("""
            Selecciona el tipo de cliente:
            1. Cliente
            2. Cuentahabiente
            3. VIP
            """)
            if let entrada = readLine(), let tipo = Int(entrada) {
                nuevo.tipoCliente = tipo
            }
            
            print("Ingresa la fecha de nacimiento (dd/mm/aaaa):")
            nuevo.fechaNac = readLine()
            
            let paterno = Array(nuevo.apP ?? "")
            let materno = Array(nuevo.apM ?? "")
            let nombreArr = Array(nuevo.nombre ?? "")
            let fechaArr = Array(nuevo.fechaNac ?? "")
            let letras = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
            let aleatorio = (0..<3).compactMap { _ in letras.randomElement() }.map { String($0) }.joined()
            
            nuevo.rfc =
                (paterno.count > 1 ? String(paterno[0]) + String(paterno[1]) : "XX") +
                (materno.count > 0 ? String(materno[0]) : "X") +
                (nombreArr.count > 1 ? String(nombreArr[0]) + String(nombreArr[1]) : "XX") +
                ((fechaArr.count >= 10 ? String(fechaArr[8]) + String(fechaArr[9]) : "XX") +
                 (fechaArr.count >= 5 ? String(fechaArr[3]) + String(fechaArr[4]) : "XX") +
                 (fechaArr.count >= 2 ? String(fechaArr[0]) + String(fechaArr[1]) : "XX")) +
                aleatorio

            print("Ingresa el año de vencimiento de la tarjeta:")
            if let entrada = readLine(), let año = Int(entrada) {
                nuevo.añoVenc = año
            }
            
            print("Ingresa el NIP:")
            if let entrada = readLine(), let nip = Int(entrada) {
                nuevo.nip = nip
            }
            
            dbClientes.append(nuevo)
            print("Cliente registrado correctamente.\n")
        }
    } else {
        print("Cantidad inválida.")
    }
}


@MainActor
func buscarClientePorCuenta(_ numero: Int) -> Cliente? {
    return dbClientes.first { $0.numCuenta == numero }
}

var opcion = 0

repeat {
    print("""
    ---- MENÚ BANCO ----
    1. Ejecutivo
    2. Usuario (Cliente)
    3. Salir
    Selecciona una opción:
    """)
    
    if let entrada = readLine(), let num = Int(entrada) {
        opcion = num
    } else {
        print("Entrada inválida.")
        continue
    }
    
    switch opcion {
    case 1:
        print("Introduce tu número de empleado:")
        guard let entradaNum = readLine(), let numEmpleado = Int(entradaNum) else {
            print("Número inválido.")
            continue
        }
        
        print("Introduce tu contraseña:")
        let contraseña = readLine() ?? ""
        
        if let empleado = dbEmpleados.first(where: { $0.numEmpleado == numEmpleado && $0.contraseña == contraseña }) {
            print("Bienvenido, \(empleado.nombre) (\(empleado.puesto))")
            crearClientes()
        } else {
            print("Credenciales incorrectas.")
        }
        
    case 2:
        print("Introduce tu número de cuenta:")
        if let entrada = readLine(), let cuenta = Int(entrada) {
            if let cliente = buscarClientePorCuenta(cuenta) {
                print("Bienvenido \(cliente.nombre ?? "Usuario")")
                print("Tu RFC es: \(cliente.rfc ?? "n/a")")
                print("Saldo actual: $\(cliente.saldo)")
            } else {
                print("No existe esa cuenta.")
            }
        } else {
            print("Entrada inválida.")
        }
        
    case 3:
        print("👋 Saliendo del sistema...")
        
    default:
        print("Opción no válida.")
    }
    
} while opcion != 3