contract C {
    function f() public pure {
        assembly {
            pop(txparam(0))
            pop(frameparam(0, 0))
            pop(framedataload(0, 0))
            framedatacopy(0, 0, 0, 0)
            pop(hasclaim(0, 0, 0))
            pop(setselfdelegate(1))
            approve(0, 0, 1)
        }
    }
}
// ====
// EVMVersion: >=bogota
// ----
// TypeError 2527: (79-89): Function declared as pure, but this expression (potentially) reads from the environment or state and thus requires "view".
// TypeError 2527: (107-123): Function declared as pure, but this expression (potentially) reads from the environment or state and thus requires "view".
// TypeError 2527: (141-160): Function declared as pure, but this expression (potentially) reads from the environment or state and thus requires "view".
// TypeError 2527: (174-199): Function declared as pure, but this expression (potentially) reads from the environment or state and thus requires "view".
// TypeError 2527: (216-233): Function declared as pure, but this expression (potentially) reads from the environment or state and thus requires "view".
// TypeError 8961: (251-269): Function cannot be declared as pure because this expression (potentially) modifies the state.
// TypeError 8961: (283-299): Function cannot be declared as pure because this expression (potentially) modifies the state.
