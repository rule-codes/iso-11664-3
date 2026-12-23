import ISO_11664_3
import Testing

@Suite
struct `ISO.11664.3.Tristimulus Tests` {
    @Test
    func `a spectrum without power has zero tristimulus values`() {
        let values = ISO.`11664`.`3`.Tristimulus([], from: 360, by: 1, observer: .analytic)
        #expect(values == ISO.`11664`.`3`.Tristimulus(x: 0, y: 0, z: 0))
    }
}
