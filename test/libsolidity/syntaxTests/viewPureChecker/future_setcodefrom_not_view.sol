contract C {
    function a() public view { assembly { pop(setcodefrom(1)) } }
    function b() public pure { assembly { pop(setcodefrom(1)) } }
}
// ====
// EVMVersion: >=@future
// ----
// TypeError 8961: (59-73): Function cannot be declared as view because this expression (potentially) modifies the state.
// TypeError 8961: (125-139): Function cannot be declared as pure because this expression (potentially) modifies the state.
