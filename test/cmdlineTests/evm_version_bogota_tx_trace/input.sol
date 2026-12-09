contract C {
    function f(uint256 i) public view returns (uint256, address, bytes memory) {
        return (tx.eventcount, tx.balanceaddress(i), tx.eventdata(i));
    }
    function g() public returns (bool) {
        return setcodefrom(address(this));
    }
}
