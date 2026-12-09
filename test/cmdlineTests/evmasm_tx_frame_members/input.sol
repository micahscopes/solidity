// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.0.0;

contract Values {
    function sighash() external view returns (bytes32) { return tx.sighash; }
    function sender() external view returns (address) { return tx.sender; }
}

contract FrameParam {
    function mode(uint256 i) external view returns (uint256) { return tx.framemode(i); }
    function atomic(uint256 i) external view returns (bool) { return tx.frameatomic(i); }
}

contract FrameData {
    function word(uint256 i, uint256 offset) external view returns (bytes32) { return tx.framedataword(i, offset); }
    function data(uint256 i) external view returns (bytes memory) { return tx.framedata(i); }
}

contract Claim {
    function claim(address verifier, bytes32 key, bytes32 message) external view returns (bool) {
        return tx.hasclaim(verifier, key, message);
    }
}

contract Approve {
    function scope(uint256 s) external { tx.approve(s); }
    function scopeAndData(uint256 s, bytes memory data) external { tx.approve(s, data); }
}
