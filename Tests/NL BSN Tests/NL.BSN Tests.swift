import NL_BSN
import Testing

enum `NL.BSN Tests` {}

extension `NL.BSN Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `NL.BSN Tests`.Test.Unit {

    @Test(arguments: ["111222333", "123456782", "999999990"])
    func `numbers that pass the eleven test are accepted`(text: String) throws {
        #expect(try NL.BSN(text).value == text)
    }

    @Test(arguments: ["123456789", "111222334", "123456728"])
    func `numbers that fail the eleven test are refused`(text: String) {
        #expect(throws: NL.BSN.Error.invalidChecksum) {
            try NL.BSN(text)
        }
    }

    @Test
    func `an eight-digit number is the nine-digit number with a leading zero`() throws {
        #expect(try NL.BSN("10000021").value == "010000021")
        #expect(try NL.BSN("10000021") == NL.BSN("010000021"))
    }

    @Test(arguments: [("111222333", "111222333"), ("10000021", "010000021")])
    func `the description is the nine-digit number, which reads back`(text: String, number: String) throws {
        let value = try NL.BSN(text)
        #expect(String(describing: value) == number)
        #expect(try NL.BSN(String(describing: value)) == value)
    }
}

extension `NL.BSN Tests`.Test.`Edge Case` {

    @Test
    func `an eight-digit number must pass the eleven test too`() {
        #expect(throws: NL.BSN.Error.invalidChecksum) {
            try NL.BSN("11222333")
        }
    }

    @Test
    func `seven and ten digits are refused`() {
        #expect(throws: NL.BSN.Error.invalidLength(7)) {
            try NL.BSN("1222333")
        }
        #expect(throws: NL.BSN.Error.invalidLength(10)) {
            try NL.BSN("1112223330")
        }
    }

    @Test
    func `separators and letters are refused`() {
        #expect(throws: NL.BSN.Error.invalidCharacter) {
            try NL.BSN("1112.22.333")
        }
        #expect(throws: NL.BSN.Error.invalidCharacter) {
            try NL.BSN("11122233O")
        }
    }

    @Test
    func `non-ASCII digits are refused`() {
        #expect(throws: NL.BSN.Error.invalidCharacter) {
            try NL.BSN("11122233١")
        }
    }

    @Test(arguments: ["000000000", "00000000"])
    func `all zeros, the placeholder forms print, are refused`(text: String) {
        #expect(throws: NL.BSN.Error.invalidChecksum) {
            try NL.BSN(text)
        }
    }

    @Test
    func `a number whose weighted sum is zero passes the eleven test`() throws {
        #expect(try NL.BSN("000000012").value == "000000012")
    }

    @Test
    func `characters are checked before length`() {
        #expect(throws: NL.BSN.Error.invalidCharacter) {
            try NL.BSN("111 222 333")
        }
        #expect(throws: NL.BSN.Error.invalidCharacter) {
            try NL.BSN("1.2")
        }
    }
}
