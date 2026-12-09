// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.0.0;

contract C {
    function f(uint256 i) public view returns (uint256, address, bytes memory) {
        return (tx.eventcount, tx.balanceaddress(i), tx.eventdata(i));
    }
}
