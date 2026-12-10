/// An add that loses to another caller returns nil. Use the dataset the manager kept.
func findOrAddDataSet<DataSet>(
    find: () -> DataSet?, add: () -> DataSet?, onExisting: (DataSet) -> Void = { _ in }
) -> DataSet? {
    var dataSet = find()
    if dataSet == nil {
        if let added = add() { return added }
        dataSet = find()
    }
    if let dataSet { onExisting(dataSet) }
    return dataSet
}
