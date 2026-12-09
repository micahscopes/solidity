contract C {
    function f(address delegate) public returns (bool) {
        return setselfdelegate(delegate);
    }
}
// ====
// EVMVersion: <bogota
// ----
// DeclarationError 7576: (85-100): Undeclared identifier.
