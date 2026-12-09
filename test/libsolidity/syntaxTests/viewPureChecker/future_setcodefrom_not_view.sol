contract C {
    function a() public view { assembly { pop(setcodefrom(1)) } }
    function b() public pure { assembly { pop(setcodefrom(1)) } }
}
// ====
// EVMVersion: >=@future
// ----
