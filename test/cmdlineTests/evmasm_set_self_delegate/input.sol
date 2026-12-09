// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.0.0;

contract Migrating {
    bytes32 key;

    function migrate(bytes32 newKey, address next) external returns (bool) {
        key = newKey;
        return setselfdelegate(next);
    }
}

contract Inline {
    function delegate(address next) external returns (bool ret) {
        assembly {
            ret := setselfdelegate(next)
        }
    }
}
