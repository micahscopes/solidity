contract C {
    function a() public view { assembly { approve(0, 0, 3) } }
    function c() public pure { assembly { approve(0, 0, 3) } }
}
// ====
// EVMVersion: >=bogota
// ----
// TypeError 8961: (55-71): Function cannot be declared as view because this expression (potentially) modifies the state.
// TypeError 8961: (118-134): Function cannot be declared as pure because this expression (potentially) modifies the state.
