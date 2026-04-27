// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

abstract contract Whitelist {
    mapping(bytes32 => mapping(address => bool)) internal whitelist;

    event WalletWhitelisted(bytes32 indexed boxId, address indexed wallet);

    function _addToWhitelist(bytes32 boxId, address[] memory recipients) internal {
        for (uint256 i = 0; i < recipients.length; i++) {
            whitelist[boxId][recipients[i]] = true;
            emit WalletWhitelisted(boxId, recipients[i]);
        }
    }

    function _isWhitelisted(bytes32 boxId, address wallet) internal view returns (bool) {
        return whitelist[boxId][wallet];
    }
}