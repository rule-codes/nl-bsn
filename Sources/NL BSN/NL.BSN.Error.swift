extension NL.BSN {
    @frozen public enum Error: Swift::Error, Sendable, Equatable {
        case invalidLength(Int)
        case invalidCharacter
        case invalidChecksum
    }
}
