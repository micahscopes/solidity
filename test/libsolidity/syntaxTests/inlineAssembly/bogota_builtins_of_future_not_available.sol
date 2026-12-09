// The builtins of EIP-7906 and EIP-8298 are only available in @future, and setselfdelegate only in Bogota. In the other
// versions the names are not builtins.
contract C {
    function f() public {
        assembly {
            pop(txtrace(1, 0))
            eventdatacopy(0, 0, 0, 32)
            pop(setcodefrom(1))
        }
    }
}
// ====
// EVMVersion: =bogota
// ----
// DeclarationError 4619: (235-242): Function "txtrace" not found.
// TypeError 3950: (235-248): Expected expression to evaluate to one value, but got 0 values instead.
// DeclarationError 4619: (262-275): Function "eventdatacopy" not found.
// DeclarationError 4619: (305-316): Function "setcodefrom" not found.
// TypeError 3950: (305-319): Expected expression to evaluate to one value, but got 0 values instead.
