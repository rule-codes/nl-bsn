internal import Check_Digit

extension NL.BSN {
    public init(_ text: some StringProtocol) throws(NL.BSN.Error) {
        let bytes = Array(text.utf8)
        guard bytes.allSatisfy((UInt8(ascii: "0")...UInt8(ascii: "9")).contains) else {
            throw .invalidCharacter
        }
        guard bytes.count == 8 || bytes.count == 9 else {
            throw .invalidLength(bytes.count)
        }
        let digits = bytes.map { $0 - UInt8(ascii: "0") }
        guard digits.contains(where: { $0 != 0 }), Check.Digit.Eleven.isSatisfied(by: digits) else {
            throw .invalidChecksum
        }
        self.value = bytes.count == 8 ? "0" + String(text) : String(text)
    }
}

extension NL.BSN: CustomStringConvertible {
    public var description: String { value }
}
