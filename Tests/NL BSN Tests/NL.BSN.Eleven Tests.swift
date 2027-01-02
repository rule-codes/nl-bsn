import Finite
import NL_BSN
import Testing

enum `NL.BSN.Eleven Tests` {}

extension `NL.BSN.Eleven Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `NL.BSN.Eleven Tests`.Test.Unit {

    @Test(arguments: [[1, 1, 1, 2, 2, 2, 3, 3, 3], [1, 2, 3, 4, 5, 6, 7, 8, 2], [9, 9, 9, 9, 9, 9, 9, 9, 0]] as [[Int]])
    func `digits whose weighted sum is a multiple of 11 pass`(digits: [Int]) {
        #expect(NL.BSN.Eleven.isSatisfied(by: Self.digits(digits)))
    }

    @Test(arguments: [[1, 2, 3, 4, 5, 6, 7, 8, 9], [1, 1, 1, 2, 2, 2, 3, 3, 4], [1, 2, 3, 4, 5, 6, 7, 2, 8]] as [[Int]])
    func `digits whose weighted sum is not a multiple of 11 fail`(digits: [Int]) {
        #expect(!NL.BSN.Eleven.isSatisfied(by: Self.digits(digits)))
    }

    @Test
    func `a leading zero does not change the result`() {
        let eight = Self.digits([1, 0, 0, 0, 0, 0, 2, 1])
        #expect(NL.BSN.Eleven.isSatisfied(by: eight))
        #expect(NL.BSN.Eleven.isSatisfied(by: Self.digits([0]) + eight))
    }
}

extension `NL.BSN.Eleven Tests`.Test.`Edge Case` {

    @Test
    func `a weighted sum of zero is a multiple of 11`() {
        #expect(NL.BSN.Eleven.isSatisfied(by: Self.digits([0, 0, 0, 0, 0, 0, 0, 1, 2])))
        #expect(NL.BSN.Eleven.isSatisfied(by: Self.digits([0, 0, 0, 0, 0, 0, 0, 0, 0])))
    }

    @Test
    func `fewer than two digits fail`() {
        #expect(!NL.BSN.Eleven.isSatisfied(by: Self.digits([])))
        #expect(!NL.BSN.Eleven.isSatisfied(by: Self.digits([0])))
    }

    @Test
    func `a value above 9 is not a digit`() {
        #expect(Finite.Ordinal<10>(exactly: 14) == nil)
    }

    @Test
    func `two digits are the fewest that can pass`() {
        #expect(NL.BSN.Eleven.isSatisfied(by: Self.digits([1, 2])))
        #expect(!NL.BSN.Eleven.isSatisfied(by: Self.digits([1, 3])))
    }

    @Test
    func `every number of four digits agrees with the weighted sum that defines the test`() {
        for number in 0..<10_000 {
            let digits = [number / 1000, number / 100 % 10, number / 10 % 10, number % 10]
            let sum = 4 * digits[0] + 3 * digits[1] + 2 * digits[2] - digits[3]
            #expect(NL.BSN.Eleven.isSatisfied(by: Self.digits(digits)) == sum.isMultiple(of: 11))
        }
    }

    @Test(arguments: [10, 11, 12, 1_000, 100_000])
    func `nines of any length agree with the weighted sum`(count: Int) {
        let sum = 9 * (count * (count + 1) / 2 - 2)
        #expect(NL.BSN.Eleven.isSatisfied(by: repeatElement(Self.digits([9])[0], count: count)) == sum.isMultiple(of: 11))
    }
}

extension `NL.BSN.Eleven Tests`.Test.Unit {
    static func digits(_ values: [Int]) -> [Finite.Ordinal<10>] { values.compactMap { Finite.Ordinal<10>(exactly: $0) } }
}

extension `NL.BSN.Eleven Tests`.Test.`Edge Case` {
    static func digits(_ values: [Int]) -> [Finite.Ordinal<10>] { `NL.BSN.Eleven Tests`.Test.Unit.digits(values) }
}
