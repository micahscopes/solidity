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
