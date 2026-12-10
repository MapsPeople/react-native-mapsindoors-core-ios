import Testing

@testable import DataSetCache

@Suite("Managed dataset registration")
struct DataSetRegistrationTests {
    @Test("A competing add returns the winner for synchronization")
    func syncUsesWinner() {
        var managed: String?
        let dataSet = findOrAddDataSet(
            find: { managed },
            add: {
                managed = "winner"
                return nil
            })

        #expect(dataSet == "winner")
    }

    @Test("The tile setting is applied to the winner of a competing add")
    func configureWinner() {
        var managed: String?
        var configured: [String] = []
        let dataSet = findOrAddDataSet(
            find: { managed },
            add: {
                managed = "winner"
                return nil
            },
            onExisting: { configured.append($0) })

        #expect(dataSet == "winner")
        #expect(configured == ["winner"])
    }

    @Test("A failed add still fails if the dataset remains absent")
    func missingAfterAdd() {
        var lookups = 0
        let dataSet = findOrAddDataSet(
            find: { () -> String? in
                lookups += 1
                return nil
            },
            add: { nil },
            onExisting: { _ in Issue.record("No dataset was registered") })

        #expect(dataSet == nil)
        #expect(lookups == 2)
    }

    @Test("A successful add needs no second lookup or tile update")
    func newlyAdded() {
        var lookups = 0
        let dataSet = findOrAddDataSet(
            find: { () -> String? in
                lookups += 1
                return nil
            },
            add: { "new" },
            onExisting: { _ in Issue.record("The add already configured the dataset") })

        #expect(dataSet == "new")
        #expect(lookups == 1)
    }
}
