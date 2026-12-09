contract C {
    function f() public view {
        assembly {
            pop(setselfdelegate(1))
            approve(0, 0, 1)
        }
    }
}
// ====
// EVMVersion: >=bogota
// ----
// TypeError 8961: (79-97): Function cannot be declared as view because this expression (potentially) modifies the state.
// TypeError 8961: (111-127): Function cannot be declared as view because this expression (potentially) modifies the state.
