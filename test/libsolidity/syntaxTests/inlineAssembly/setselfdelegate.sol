contract C {
    function f(address delegate) public returns (bool ret) {
        assembly {
            ret := setselfdelegate(delegate)
        }
    }
    function g() public view {
        assembly {
            pop(setselfdelegate(1))
        }
    }
    function h() public pure {
        assembly {
            pop(setselfdelegate(1))
        }
    }
}
// ====
// EVMVersion: =bogota
// ----
// TypeError 8961: (220-238): Function cannot be declared as view because this expression (potentially) modifies the state.
// TypeError 8961: (322-340): Function cannot be declared as pure because this expression (potentially) modifies the state.
