contract C {
    function a() public view { assembly { approve(0, 0, 3) } }
    function b() public view { assembly { pop(setcodefrom(1)) } }
    function c() public pure { assembly { approve(0, 0, 3) } }
    function d() public pure { assembly { pop(setcodefrom(1)) } }
}
// ====
// EVMVersion: >=bogota
// ----
// TypeError 8961: (55-71): Function cannot be declared as view because this expression (potentially) modifies the state.
// TypeError 8961: (122-136): Function cannot be declared as view because this expression (potentially) modifies the state.
// TypeError 8961: (184-200): Function cannot be declared as pure because this expression (potentially) modifies the state.
// TypeError 8961: (251-265): Function cannot be declared as pure because this expression (potentially) modifies the state.
