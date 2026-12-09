// EIP-8298 is not part of the scope of hegota-devnet-0. The name is not declared in Bogota, so the EVM version
// reports the same error as for any undeclared name.
contract C {
    function f(address source) public returns (bool) {
        return setcodefrom(source);
    }
}
// ====
// EVMVersion: =bogota
// ----
// DeclarationError 7576: (249-260): Undeclared identifier.
