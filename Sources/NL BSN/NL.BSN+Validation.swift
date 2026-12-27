extension NL.BSN {
    public init(_ text: some StringProtocol) throws(NL.BSN.Error) {
        let bytes = text.utf8
        guard bytes.allSatisfy({ $0 >= UInt8(ascii: "0") && $0 <= UInt8(ascii: "9") }) else {
            throw .invalidCharacter
        }
        let count = bytes.count
        guard count == 8 || count == 9 else {
            throw .invalidLength(count)
        }
        let digits = bytes.lazy.map { $0 &- UInt8(ascii: "0") }
        guard digits.contains(where: { $0 != 0 }), NL.BSN.Eleven.isSatisfied(by: digits) else {
            throw .invalidChecksum
        }
        self.value = count == 8 ? "0" + String(text) : String(text)
    }
}

extension NL.BSN: CustomStringConvertible {
    public var description: String { value }
}
