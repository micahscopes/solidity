contract C {
    function f() public {
        assembly {
            pop(setselfdelegate(1))
        }
    }
}
// ====
// EVMVersion: =@future
// ----
