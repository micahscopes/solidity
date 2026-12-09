// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.0.0;

contract Counts {
    function events() external view returns (uint256) { return tx.eventcount; }
    function payer() external view returns (address) { return tx.gaspayer; }
}

contract Entries {
    function key(uint256 i) external view returns (bytes32) { return tx.slotkey(i); }
    function topic(uint256 i) external view returns (bytes32) { return tx.eventtopic0(i); }
    function data(uint256 i) external view returns (bytes memory) { return tx.eventdata(i); }
}

contract Code {
    function adopt(address source) external returns (bool) { return setcodefrom(source); }
}
