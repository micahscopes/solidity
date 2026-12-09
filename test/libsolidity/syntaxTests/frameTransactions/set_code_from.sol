contract C {
    function f(address source) public returns (bool) {
        bool changed = setcodefrom(source);
        setcodefrom(address(this));
        return changed;
    }
}
// ====
// EVMVersion: >=@future
// ----
