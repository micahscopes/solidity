{
    let a := txtrace(1, 0)
    eventdatacopy(0, 0, 0, 32)
    let f := setcodefrom(1)
}
// ====
// EVMVersion: =bogota
// ----
// DeclarationError 4619: (15-22): Function "txtrace" not found.
// DeclarationError 3812: (6-28): Variable count mismatch for declaration of "a": 1 variables and 0 values.
// DeclarationError 4619: (33-46): Function "eventdatacopy" not found.
// DeclarationError 4619: (73-84): Function "setcodefrom" not found.
// DeclarationError 3812: (64-87): Variable count mismatch for declaration of "f": 1 variables and 0 values.
