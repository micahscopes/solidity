contract C {
    function f(address delegate) public returns (bool) {
        return setselfdelegate(delegate);
    }
}
// ====
// EVMVersion: <bogota
// ----
