import ISO_11664_3
import Testing

enum `ISO.11664.1.Observer+Tristimulus Tests` {}

extension `ISO.11664.1.Observer+Tristimulus Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `ISO.11664.1.Observer+Tristimulus Tests`.Test.Unit {

    @Test
    func `the sum of each function at 1 nanometre is the integral of its lobes`() {
        let half = (Double.pi / 2).squareRoot()
        let x = half * (1.056 * (37.9 + 31.0) + 0.362 * (16.0 + 26.7) - 0.065 * (20.4 + 26.2))
        let y = half * (0.821 * (46.9 + 40.5) + 0.286 * (16.3 + 31.1))
        let z = half * (1.217 * (11.8 + 36.0) + 0.681 * (26.0 + 13.8))
        let sum = ISO.`11664`.`3`.Tristimulus(
            [Double](repeating: 1, count: 471),
            from: 360,
            by: 1,
            observer: .analytic
        )
        #expect(abs(sum.x - x) < 0.003)
        #expect(abs(sum.y - y) < 0.003)
        #expect(abs(sum.z - z) < 0.003)
        #expect(abs(y - 106.922) < 0.001)
    }

    @Test
    func `an equal-energy spectrum has nearly equal X, Y and Z`() {
        let sum = ISO.`11664`.`3`.Tristimulus(
            [Double](repeating: 1, count: 471),
            from: 360,
            by: 1,
            observer: .analytic
        )
        #expect(abs(sum.x / sum.y - 1) < 0.002)
        #expect(abs(sum.z / sum.y - 1) < 0.002)
    }
}
