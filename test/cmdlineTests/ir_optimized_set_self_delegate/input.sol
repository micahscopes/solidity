// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.0;

contract C {
    constructor(address next) payable {
        require(setselfdelegate(next));
        assembly { pop(setselfdelegate(next)) }
    }
}
