public import Finite

extension NL.BSN {
    public enum Eleven {}
}

extension NL.BSN.Eleven {
    @inlinable
    public static func isSatisfied(by digits: some Swift.Collection<Finite.Ordinal<10>>) -> Bool {
        let count = digits.count
        guard count >= 2 else { return false }
        var weight = UInt(count % 11)
        var sum: UInt = 0
        var last: UInt = 0
        for digit in digits {
            let value = UInt(Cardinal(digit.underlying))
            let term = value * weight
            sum = sum < 1_000 ? sum + term : sum % 11 + term
            weight = weight == 0 ? 10 : weight - 1
            last = value
        }
        return (sum % 11 + 9 * last) % 11 == 0
    }
}
