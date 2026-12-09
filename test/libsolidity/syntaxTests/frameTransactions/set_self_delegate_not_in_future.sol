// The opcode of setselfdelegate is setcodefrom in @future. The name is not declared there and can be used for a
// variable or a function.
contract C {
    uint256 public setselfdelegate;
    function g() public view returns (uint256) {
        return setselfdelegate;
    }
}
function setselfdelegate2() pure returns (bool) { return true; }
// ====
// EVMVersion: >=@future
// ----
