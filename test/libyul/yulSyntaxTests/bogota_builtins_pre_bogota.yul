{
    approve(0, 0, 3)
    let a := txparam(1)
    let b := framedataload(0, 0)
    framedatacopy(0, 0, 32, 0)
    let c := frameparam(0, 2)
    let d := hasclaim(1, 2, 3)
    let g := setselfdelegate(1)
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
// DeclarationError 4619: (185-200): Function "setselfdelegate" not found.
// DeclarationError 3812: (176-203): Variable count mismatch for declaration of "g": 1 variables and 0 values.
