{
    approve(0, 0, 3)
    let a := txparam(1)
    let b := framedataload(0, 0)
    framedatacopy(0, 0, 32, 0)
    let c := frameparam(0, 2)
    let d := hasclaim(1, 2, 3)
    let e := txtrace(1, 0)
    eventdatacopy(0, 0, 0, 32)
    let f := setcodefrom(1)
}
// ====
// EVMVersion: <bogota
// ----
// DeclarationError 4619: (6-13): Function "approve" not found.
// DeclarationError 4619: (36-43): Function "txparam" not found.
// DeclarationError 3812: (27-46): Variable count mismatch for declaration of "a": 1 variables and 0 values.
// DeclarationError 4619: (60-73): Function "framedataload" not found.
// DeclarationError 3812: (51-79): Variable count mismatch for declaration of "b": 1 variables and 0 values.
// DeclarationError 4619: (84-97): Function "framedatacopy" not found.
// DeclarationError 4619: (124-134): Function "frameparam" not found.
// DeclarationError 3812: (115-140): Variable count mismatch for declaration of "c": 1 variables and 0 values.
// DeclarationError 4619: (154-162): Function "hasclaim" not found.
// DeclarationError 3812: (145-171): Variable count mismatch for declaration of "d": 1 variables and 0 values.
// DeclarationError 4619: (185-192): Function "txtrace" not found.
// DeclarationError 3812: (176-198): Variable count mismatch for declaration of "e": 1 variables and 0 values.
// DeclarationError 4619: (203-216): Function "eventdatacopy" not found.
// DeclarationError 4619: (243-254): Function "setcodefrom" not found.
// DeclarationError 3812: (234-257): Variable count mismatch for declaration of "f": 1 variables and 0 values.
