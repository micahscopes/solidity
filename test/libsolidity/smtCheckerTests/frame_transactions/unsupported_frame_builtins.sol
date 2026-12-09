contract C {
    function readFrame() external view returns (bytes memory) {
        return tx.framedata(0);
    }

    function changeDelegate(address delegate) external returns (bool) {
        return setselfdelegate(delegate);
    }
}
// ====
// EVMVersion: >=bogota
// SMTEngine: chc
// ----
// Warning 4588: (92-107): Assertion checker does not yet implement this type of function call.
// Warning 4588: (203-228): Assertion checker does not yet implement this type of function call.
