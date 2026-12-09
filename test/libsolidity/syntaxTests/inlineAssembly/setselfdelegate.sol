contract C {
    function f(address delegate) public returns (bool ret) {
        assembly {
            ret := setselfdelegate(delegate)
        }
    }
}
// ====
// EVMVersion: >=bogota
// ----
