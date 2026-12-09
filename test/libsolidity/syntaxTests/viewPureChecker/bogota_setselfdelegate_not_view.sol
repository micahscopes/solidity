contract C {
    function a() public view { assembly { pop(setselfdelegate(1)) } }
    function b() public pure { assembly { pop(setselfdelegate(1)) } }
}
// ====
// EVMVersion: >=bogota
// ----
// TypeError 8961: (59-77): Function cannot be declared as view because this expression (potentially) modifies the state.
// TypeError 8961: (129-147): Function cannot be declared as pure because this expression (potentially) modifies the state.
