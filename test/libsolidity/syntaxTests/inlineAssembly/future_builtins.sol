contract C {
    function f() public view returns (uint256 ret) {
        assembly {
            ret := txtrace(0x11, 0)
            eventdatacopy(0, 0, 0, 32)
        }
    }
    function g() public returns (uint256 ret) {
        assembly {
            ret := setcodefrom(1)
        }
    }
}
// ====
// EVMVersion: >=@future
// ----
