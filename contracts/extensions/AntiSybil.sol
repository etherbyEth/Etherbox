// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

abstract contract AntiSybil {
    mapping(address => bool) internal sybilBlocked;

    event SybilStatusUpdated(address indexed wallet, bool blocked);

    function _setSybilStatus(address wallet, bool blocked) internal {
        sybilBlocked[wallet] = blocked;
        emit SybilStatusUpdated(wallet, blocked);
    }

    function _passesSybilCheck(address wallet) internal view returns (bool) {
        return !sybilBlocked[wallet];
    }
}