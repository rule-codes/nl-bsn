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

    @Test(arguments: [[1, 1, 1, 2, 2, 2, 3, 3, 3], [1, 2, 3, 4, 5, 6, 7, 8, 2], [9, 9, 9, 9, 9, 9, 9, 9, 0]] as [[UInt8]])
    func `digits whose weighted sum is a multiple of 11 pass`(digits: [UInt8]) {
        #expect(NL.BSN.Eleven.isSatisfied(by: digits))
    }

    @Test(arguments: [[1, 2, 3, 4, 5, 6, 7, 8, 9], [1, 1, 1, 2, 2, 2, 3, 3, 4], [1, 2, 3, 4, 5, 6, 7, 2, 8]] as [[UInt8]])
    func `digits whose weighted sum is not a multiple of 11 fail`(digits: [UInt8]) {
        #expect(!NL.BSN.Eleven.isSatisfied(by: digits))
    }

    @Test
    func `a leading zero does not change the result`() {
        let eight: [UInt8] = [1, 0, 0, 0, 0, 0, 2, 1]
        #expect(NL.BSN.Eleven.isSatisfied(by: eight))
        #expect(NL.BSN.Eleven.isSatisfied(by: [0] + eight))
    }
}

extension `NL.BSN.Eleven Tests`.Test.`Edge Case` {

    @Test
    func `a weighted sum of zero is a multiple of 11`() {
        #expect(NL.BSN.Eleven.isSatisfied(by: [0, 0, 0, 0, 0, 0, 0, 1, 2] as [UInt8]))
        #expect(NL.BSN.Eleven.isSatisfied(by: [0, 0, 0, 0, 0, 0, 0, 0, 0] as [UInt8]))
    }

    @Test
    func `fewer than two digits fail`() {
        #expect(!NL.BSN.Eleven.isSatisfied(by: [] as [UInt8]))
        #expect(!NL.BSN.Eleven.isSatisfied(by: [0] as [UInt8]))
    }

    @Test
    func `a value above 9 fails`() {
        #expect(!NL.BSN.Eleven.isSatisfied(by: [1, 1, 1, 2, 2, 2, 3, 3, 14] as [UInt8]))
    }

    @Test
    func `two digits are the fewest that can pass`() {
        #expect(NL.BSN.Eleven.isSatisfied(by: [1, 2] as [UInt8]))
        #expect(!NL.BSN.Eleven.isSatisfied(by: [1, 3] as [UInt8]))
    }

    @Test
    func `every number of four digits agrees with the weighted sum that defines the test`() {
        for number in 0..<10_000 {
            let digits = [number / 1000, number / 100 % 10, number / 10 % 10, number % 10]
            let sum = 4 * digits[0] + 3 * digits[1] + 2 * digits[2] - digits[3]
            #expect(NL.BSN.Eleven.isSatisfied(by: digits.map { UInt8($0) }) == sum.isMultiple(of: 11))
        }
    }

    @Test(arguments: [10, 11, 12, 1_000, 100_000])
    func `nines of any length agree with the weighted sum`(count: Int) {
        let sum = 9 * (count * (count + 1) / 2 - 2)
        #expect(NL.BSN.Eleven.isSatisfied(by: repeatElement(9, count: count)) == sum.isMultiple(of: 11))
    }
}
