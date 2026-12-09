contract C {
    function a(address source) public view returns (bool) {
        return setcodefrom(source);
    }
    function b(address source) public pure returns (bool) {
        return setcodefrom(source);
    }
}
// ====
// EVMVersion: >=@future
// ----
// TypeError 8961: (88-107): Function cannot be declared as view because this expression (potentially) modifies the state.
// TypeError 8961: (190-209): Function cannot be declared as pure because this expression (potentially) modifies the state.
