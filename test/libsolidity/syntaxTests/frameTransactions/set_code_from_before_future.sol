contract C {
    function f(address source) public returns (bool) {
        return setcodefrom(source);
    }
}
// ====
// EVMVersion: <@future
// ----
// DeclarationError 7576: (83-94): Undeclared identifier.
