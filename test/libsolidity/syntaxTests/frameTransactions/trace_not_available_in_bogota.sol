// EIP-7906 is not part of the scope of hegota-devnet-0: its members of tx are only available in @future.
contract C {
    function f(uint256 i) public view {
        tx.eventcount;
        tx.gaspayer;
        tx.balanceaddress(i);
        tx.eventdata(i);
        tx.sender;
    }
}
// ====
// EVMVersion: =bogota
// ----
// TypeError 5214: (167-180): "eventcount" is not supported by the VM version.
// TypeError 5214: (190-201): "gaspayer" is not supported by the VM version.
// TypeError 5214: (211-228): "balanceaddress" is not supported by the VM version.
// TypeError 5214: (241-253): "eventdata" is not supported by the VM version.
