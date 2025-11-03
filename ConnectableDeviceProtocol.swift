import Foundation

/// Protocolo que define las capacidades básicas de un dispositivo conectable
protocol ConnectableDevice {
    /// Estado de conexión del dispositivo
    var isConnected: Bool { get }
    
    /// Nombre del dispositivo
    var name: String { get }
    
    /// ID único del dispositivo
    var identifier: String { get }
    
    /// Intenta conectar al dispositivo
    /// - Returns: Booleano indicando si la conexión fue exitosa
    func connect() -> Bool
    
    /// Desconecta del dispositivo
    /// - Returns: Booleano indicando si la desconexión fue exitosa
    func disconnect() -> Bool
    
    /// Verifica si el dispositivo está disponible
    /// - Returns: Booleano indicando si el dispositivo está disponible para conexión
    func isAvailable() -> Bool
}

/// Extensión con implementación por defecto opcional
extension ConnectableDevice {
    func isAvailable() -> Bool {
        return !isConnected
    }
}