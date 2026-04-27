// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "../libraries/BoxLib.sol";

abstract contract Box {
    using BoxLib for BoxLib.BoxData;

    mapping(bytes32 => BoxLib.BoxData) internal boxes;

    error BoxAlreadyExists();
    error BoxNotFound();
    error BoxInactive();
    error BoxFullyClaimed();

    modifier boxExists(bytes32 boxId) {
        if (boxes[boxId].creator == address(0)) {
            revert BoxNotFound();
        }
        _;
    }

    function _storeBox(
        bytes32 boxId,
        address creator,
        address token,
        uint256 amountPerClaim,
        uint256 totalClaims,
        BoxLib.BoxType boxType
    ) internal {
        if (boxes[boxId].creator != address(0)) {
            revert BoxAlreadyExists();
        }

        boxes[boxId] = BoxLib.BoxData({
            id: boxId,
            creator: creator,
            token: token,
            amountPerClaim: amountPerClaim,
            totalClaims: totalClaims,
            claimedCount: 0,
            boxType: boxType,
            active: true,
            createdAt: block.timestamp
        });
    }

    function _requireClaimable(bytes32 boxId) internal view {
        BoxLib.BoxData storage boxData = boxes[boxId];

        if (!boxData.active) {
            revert BoxInactive();
        }

        if (boxData.isFullyClaimed()) {
            revert BoxFullyClaimed();
        }
    }

    function _incrementClaim(bytes32 boxId) internal {
        boxes[boxId].claimedCount += 1;
    }

    function _getBox(bytes32 boxId) internal view returns (BoxLib.BoxData storage) {
        return boxes[boxId];
    }
}