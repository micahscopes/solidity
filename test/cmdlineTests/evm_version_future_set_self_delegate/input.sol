// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.0.0;

contract C {
    function g() public returns (bool) {
        return setselfdelegate(address(this));
    }
}
