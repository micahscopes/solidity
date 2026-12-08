{
    sstore(0, txparam(0x0a))
    sstore(1, frameparam(0, 2))
    sstore(2, framedataload(0, 0))
    mstore(0, 0x1234)
    framedatacopy(0, 0, 32, 0)
    sstore(3, mload(0))
    sstore(4, hasclaim(1, 2, 3))
    sstore(5, txtrace(0x11, 0))
    mstore(0x20, 0x5678)
    eventdatacopy(0, 0x20, 0, 32)
    sstore(6, mload(0x20))
    sstore(7, setcodefrom(0x1234))
    mstore(0x40, 0xabcd)
    approve(0x40, 32, 3)
    sstore(8, 1)
}
// ====
// EVMVersion: >=bogota
// ----
// Trace:
//   FRAMEDATACOPY(0, 0, 32, 0)
//   EVENTDATACOPY(0, 32, 0, 32)
//   SETCODEFROM(4660)
//   APPROVE(64, 32, 3) [000000000000000000000000000000000000000000000000000000000000abcd]
// Memory dump:
//     40: 000000000000000000000000000000000000000000000000000000000000abcd
// Storage dump:
//   0000000000000000000000000000000000000000000000000000000000000000: 0000000000000000000000000000000000000000000000000000000000f9d2a8
//   0000000000000000000000000000000000000000000000000000000000000001: 0000000000000000000000000000000000000000000000000000000000f3e563
// Transient storage dump:
