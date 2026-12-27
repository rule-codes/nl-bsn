extension NL.BSN {
    public enum Eleven {}
}

extension NL.BSN.Eleven {
    @inlinable
    public static func isSatisfied(by digits: some Swift.Collection<UInt8>) -> Bool {
        let count = digits.count
        guard count >= 2 else { return false }
        var weight = UInt8(count % 11)
        var sum: UInt = 0
        var last: UInt8 = 0
        for digit in digits {
            guard digit <= 9 else { return false }
            let term = UInt(digit) * UInt(weight)
            sum = sum < 1_000 ? sum + term : sum % 11 + term
            weight = weight == 0 ? 10 : weight - 1
            last = digit
        }
        return (sum % 11 + 9 * UInt(last)) % 11 == 0
    }
}
