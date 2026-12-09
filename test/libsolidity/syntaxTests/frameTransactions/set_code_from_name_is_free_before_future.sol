// Before the @future EVM version the name is not declared, so it can be used for a function or a variable.
contract C {
    uint256 public setcodefrom;
    function g() public view returns (uint256) {
        return setcodefrom;
    }
}
function setcodefrom2() pure returns (bool) { return true; }
// ====
// EVMVersion: <@future
// ----
