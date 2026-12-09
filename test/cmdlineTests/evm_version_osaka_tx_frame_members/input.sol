// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.0.0;

contract C {
    function f(uint256 i) external returns (uint256) {
        tx.approve(tx.framemode(i));
        return tx.frameindex;
    }
}
