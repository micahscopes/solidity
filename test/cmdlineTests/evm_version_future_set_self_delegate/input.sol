contract C {
    function g() public returns (bool) {
        return setselfdelegate(address(this));
    }
}
