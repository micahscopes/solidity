contract C {
    function f() public {
        assembly {
            pop(setselfdelegate(1))
        }
    }
}
// ====
// EVMVersion: =@future
// ----
// DeclarationError 4619: (74-89): Function "setselfdelegate" not found.
// TypeError 3950: (74-92): Expected expression to evaluate to one value, but got 0 values instead.
