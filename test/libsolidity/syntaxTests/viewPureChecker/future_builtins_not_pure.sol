contract C {
    function f() public pure { assembly { pop(txtrace(1, 0)) } }
    function g() public pure { assembly { eventdatacopy(0, 0, 0, 32) } }
}
// ====
// EVMVersion: >=@future
// ----
