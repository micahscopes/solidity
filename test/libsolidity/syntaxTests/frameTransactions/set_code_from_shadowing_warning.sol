// From the @future EVM version the name is a global function, and a declaration of it is reported like any other
// shadowing of a global.
contract C {
    function setcodefrom(address) public pure returns (bool) { return true; }
}
// ====
// EVMVersion: >=@future
// ----
// Warning 2319: (156-229): This declaration shadows a builtin symbol.
