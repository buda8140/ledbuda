import Foundation

/// Unified Protocol for BLEDDM / BLEDOM / Lotus Lantern Controllers
/// Supports both short (3-8 byte) and long (9-byte) command formats.
struct LEDProtocol {
    
    enum CommandType: UInt8 {
        case power = 0x04
        case brightness = 0x01
        case speed = 0x02
        case color = 0x05
        case mode = 0x06
    }
    
    // MARK: - Power
    static func power(_ on: Bool) -> [UInt8] {
        // Exclusive Short Format: CC2333 / CC2433
        return on ? [0xCC, 0x23, 0x33] : [0xCC, 0x24, 0x33]
    }
    
    // MARK: - Color
    static func color(r: Int, g: Int, b: Int) -> [UInt8] {
        let r = UInt8(clamping: r)
        let g = UInt8(clamping: g)
        let b = UInt8(clamping: b)
        // Exclusive Short Format: 56 RR GG BB 00 F0 AA
        return [0x56, r, g, b, 0x00, 0xF0, 0xAA]
    }
    
    // MARK: - Brightness
    static func brightness(_ value: Int) -> [UInt8] {
        let val = UInt8(clamping: value)
        // Exclusive Short Format: 31 BB 00 00
        return [0x31, val, 0x00, 0x00]
    }
    
    // MARK: - Speed
    static func speed(_ value: Int) -> [UInt8] {
        let val = UInt8(clamping: value)
        // Exclusive Short Format: 32 SS 00 00
        return [0x32, val, 0x00, 0x00]
    }
    
    // MARK: - Mode
    static func mode(_ value: UInt8) -> [UInt8] {
        // Exclusive Short Format: BB MV 00 00
        return [0xBB, value, 0x00, 0x00]
    }
}
