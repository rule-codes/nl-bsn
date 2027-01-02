internal import Finite

extension NL.BSN {
    public init(_ text: some StringProtocol) throws(NL.BSN.Error) {
        let bytes = text.utf8
        let digits = bytes.lazy.compactMap { Finite.Ordinal<10>(exactly: Int($0) - Int(UInt8(ascii: "0"))) }
        let count = bytes.count
        guard digits.count == count else {
            throw .invalidCharacter
        }
        guard count == 8 || count == 9 else {
            throw .invalidLength(count)
        }
        guard digits.contains(where: { $0.underlying != .zero }), NL.BSN.Eleven.isSatisfied(by: digits) else {
            throw .invalidChecksum
        }
        self.value = count == 8 ? "0" + String(text) : String(text)
    }
}

extension NL.BSN: CustomStringConvertible {
    public var description: String { value }
}
