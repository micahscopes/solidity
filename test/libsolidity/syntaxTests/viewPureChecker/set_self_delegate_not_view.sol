contract C {
    function a(address delegate) public view returns (bool) {
        return setselfdelegate(delegate);
    }
    function b(address delegate) public pure returns (bool) {
        return setselfdelegate(delegate);
    }
}
// ====
// EVMVersion: >=bogota
// ----
// TypeError 8961: (90-115): Function cannot be declared as view because this expression (potentially) modifies the state.
// TypeError 8961: (200-225): Function cannot be declared as pure because this expression (potentially) modifies the state.
