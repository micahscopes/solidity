contract C {
    function f(address source, bytes32 word) public {
        setcodefrom();
        setcodefrom(source, source);
        setcodefrom(word);
        setcodefrom(1);
        uint256 changed = setcodefrom(source);
        changed;
    }
}
// ====
// EVMVersion: >=@future
// ----
// TypeError 6160: (75-88): Wrong argument count for function call: 0 arguments given but expected 1.
// TypeError 6160: (98-125): Wrong argument count for function call: 2 arguments given but expected 1.
// TypeError 9553: (147-151): Invalid type for argument in function call. Invalid implicit conversion from bytes32 to address requested.
// TypeError 9553: (174-175): Invalid type for argument in function call. Invalid implicit conversion from int_const 1 to address requested.
// TypeError 9574: (186-223): Type bool is not implicitly convertible to expected type uint256.
