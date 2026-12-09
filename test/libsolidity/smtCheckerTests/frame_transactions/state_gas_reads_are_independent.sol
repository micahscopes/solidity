contract C {
    uint value;
    function checkGas() external {
        uint beforeWrite = tx.stategasleft;
        value = 1;
        assert(tx.stategasleft == beforeWrite);
    }
}
// ====
// EVMVersion: >=bogota
// SMTEngine: chc
// SMTTargets: assert
// SMTIgnoreCex: no
// ----
// Warning 6328: (135-173): CHC: Assertion violation happens here.\nCounterexample:\nvalue = 1\nbeforeWrite = 0\n\nTransaction trace:\nC.constructor()\nState: value = 0\nC.checkGas()
