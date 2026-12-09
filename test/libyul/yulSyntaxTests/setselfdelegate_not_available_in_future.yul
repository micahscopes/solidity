{
    sstore(0, setselfdelegate(0x1234))
}
// ====
// EVMVersion: =@future
// ----
// DeclarationError 4619: (16-31): Function "setselfdelegate" not found.
// TypeError 3950: (16-39): Expected expression to evaluate to one value, but got 0 values instead.
