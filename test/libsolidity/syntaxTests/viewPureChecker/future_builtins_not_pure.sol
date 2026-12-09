contract C {
    function f() public pure { assembly { pop(txtrace(1, 0)) } }
    function g() public pure { assembly { eventdatacopy(0, 0, 0, 32) } }
}
// ====
// EVMVersion: >=@future
// ----
// TypeError 2527: (59-72): Function declared as pure, but this expression (potentially) reads from the environment or state and thus requires "view".
// TypeError 2527: (120-146): Function declared as pure, but this expression (potentially) reads from the environment or state and thus requires "view".
