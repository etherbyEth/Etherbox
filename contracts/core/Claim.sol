// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "./Box.sol";
import "../interfaces/IERC20.sol";
import "../libraries/BoxLib.sol";
import "../extensions/Whitelist.sol";
import "../extensions/AntiSybil.sol";

abstract contract Claim is Box, Whitelist, AntiSybil {
    using BoxLib for BoxLib.BoxData;

    mapping(bytes32 => mapping(address => bool)) internal claimed;

    error AlreadyClaimed();
    error NotWhitelisted();
    error SybilRejected();
    error TransferFailed();

    function _claim(bytes32 boxId, address claimant) internal boxExists(boxId) {
        BoxLib.BoxData storage boxData = _getBox(boxId);

        _requireClaimable(boxId);

        if (claimed[boxId][claimant]) {
            revert AlreadyClaimed();
        }

        if (boxData.isPrivate() && !_isWhitelisted(boxId, claimant)) {
            revert NotWhitelisted();
        }

        if (boxData.isPublic() && !_passesSybilCheck(claimant)) {
            revert SybilRejected();
        }

        claimed[boxId][claimant] = true;
        _incrementClaim(boxId);

        bool success = IERC20(boxData.token).transfer(claimant, boxData.amountPerClaim);

        if (!success) {
            revert TransferFailed();
        }
    }

    function _hasClaimed(bytes32 boxId, address wallet) internal view returns (bool) {
        return claimed[boxId][wallet];
    }
}