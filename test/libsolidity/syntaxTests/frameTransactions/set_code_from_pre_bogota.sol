contract C {
    function f(address source) public returns (bool) {
        return setcodefrom(source);
    }
}
// ====
// EVMVersion: <bogota
// ----
// DeclarationError 7576: (83-94): Undeclared identifier.
