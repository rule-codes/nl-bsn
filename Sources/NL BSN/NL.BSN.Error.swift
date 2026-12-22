extension NL.BSN {
    @frozen public enum Error: Swift::Error, Equatable {
        case invalidLength(Int)
        case invalidCharacter
        case invalidChecksum
    }
}

extension NL.BSN.Error: Swift.Hashable {}
