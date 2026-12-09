// NOTE: Once Bogota becomes the default EVM version, this is expected to instead report
// the errors of the instructions that are only available for Bogota-compatible VMs.
contract C {
    function f() public {
        assembly {
            approve(0, 0, 3)
            pop(txparam(1))
            pop(framedataload(0, 0))
            framedatacopy(0, 0, 32, 0)
            pop(frameparam(0, 2))
            pop(hasclaim(1, 2, 3))
            pop(txtrace(1, 0))
            eventdatacopy(0, 0, 0, 32)
            pop(setcodefrom(1))
            pop(setselfdelegate(1))
        }
    }
}
// ====
// EVMVersion: =osaka
// ----
// DeclarationError 4619: (244-251): Function "approve" not found.
// DeclarationError 4619: (277-284): Function "txparam" not found.
// TypeError 3950: (277-287): Expected expression to evaluate to one value, but got 0 values instead.
// DeclarationError 4619: (305-318): Function "framedataload" not found.
// TypeError 3950: (305-324): Expected expression to evaluate to one value, but got 0 values instead.
// DeclarationError 4619: (338-351): Function "framedatacopy" not found.
// DeclarationError 4619: (381-391): Function "frameparam" not found.
// TypeError 3950: (381-397): Expected expression to evaluate to one value, but got 0 values instead.
// DeclarationError 4619: (415-423): Function "hasclaim" not found.
// TypeError 3950: (415-432): Expected expression to evaluate to one value, but got 0 values instead.
// DeclarationError 4619: (450-457): Function "txtrace" not found.
// TypeError 3950: (450-463): Expected expression to evaluate to one value, but got 0 values instead.
// DeclarationError 4619: (477-490): Function "eventdatacopy" not found.
// DeclarationError 4619: (520-531): Function "setcodefrom" not found.
// TypeError 3950: (520-534): Expected expression to evaluate to one value, but got 0 values instead.
// DeclarationError 4619: (552-567): Function "setselfdelegate" not found.
// TypeError 3950: (552-570): Expected expression to evaluate to one value, but got 0 values instead.
