contract C {
    function f(address delegate) public returns (bool) {
        bool changed = setselfdelegate(delegate);
        setselfdelegate(address(this));
        return changed;
    }
}
// ====
// EVMVersion: =bogota
// ----
