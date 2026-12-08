contract C {
    function a() public view { assembly { pop(txparam(1)) } }
    function b() public view { assembly { pop(framedataload(0, 0)) } }
    function c() public view { assembly { framedatacopy(0, 0, 32, 0) } }
    function d() public view { assembly { pop(frameparam(0, 2)) } }
    function e() public view { assembly { pop(hasclaim(1, 2, 3)) } }
    function f() public view { assembly { pop(txtrace(1, 0)) } }
    function g() public view { assembly { eventdatacopy(0, 0, 0, 32) } }
}
// ====
// EVMVersion: >=bogota
// ----
