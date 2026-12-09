{
    sstore(5, txtrace(0x11, 0))
    mstore(0x20, 0x5678)
    eventdatacopy(0, 0x20, 0, 32)
    sstore(6, mload(0x20))
    sstore(7, setcodefrom(0x1234))
}
// ====
// EVMVersion: >=@future
// ----
// Trace:
//   EVENTDATACOPY(0, 32, 0, 32)
//   SETCODEFROM(4660)
// Memory dump:
// Storage dump:
// Transient storage dump:
