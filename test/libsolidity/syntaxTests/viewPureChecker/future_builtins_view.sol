contract C {
    function f() public view { assembly { pop(txtrace(1, 0)) } }
    function g() public view { assembly { eventdatacopy(0, 0, 0, 32) } }
}
// ====
// EVMVersion: >=@future
// ----
