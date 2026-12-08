contract C {
    function a() public pure { assembly { pop(txparam(1)) } }
    function b() public pure { assembly { pop(framedataload(0, 0)) } }
    function c() public pure { assembly { framedatacopy(0, 0, 32, 0) } }
    function d() public pure { assembly { pop(frameparam(0, 2)) } }
    function e() public pure { assembly { pop(hasclaim(1, 2, 3)) } }
    function f() public pure { assembly { pop(txtrace(1, 0)) } }
    function g() public pure { assembly { eventdatacopy(0, 0, 0, 32) } }
}
// ====
// EVMVersion: >=bogota
// ----
// TypeError 2527: (59-69): Function declared as pure, but this expression (potentially) reads from the environment or state and thus requires "view".
// TypeError 2527: (121-140): Function declared as pure, but this expression (potentially) reads from the environment or state and thus requires "view".
// TypeError 2527: (188-214): Function declared as pure, but this expression (potentially) reads from the environment or state and thus requires "view".
// TypeError 2527: (265-281): Function declared as pure, but this expression (potentially) reads from the environment or state and thus requires "view".
// TypeError 2527: (333-350): Function declared as pure, but this expression (potentially) reads from the environment or state and thus requires "view".
// TypeError 2527: (402-415): Function declared as pure, but this expression (potentially) reads from the environment or state and thus requires "view".
// TypeError 2527: (463-489): Function declared as pure, but this expression (potentially) reads from the environment or state and thus requires "view".
