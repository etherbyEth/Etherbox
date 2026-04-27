// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

library BoxLib {
    enum BoxType {
        Public,
        Private
    }

    struct BoxData {
        bytes32 id;
        address creator;
        address token;
        uint256 amountPerClaim;
        uint256 totalClaims;
        uint256 claimedCount;
        BoxType boxType;
        bool active;
        uint256 createdAt;
    }

    function remainingClaims(BoxData storage boxData) internal view returns (uint256) {
        if (boxData.claimedCount >= boxData.totalClaims) {
            return 0;
        }

        return boxData.totalClaims - boxData.claimedCount;
    }

    function isPublic(BoxData storage boxData) internal view returns (bool) {
        return boxData.boxType == BoxType.Public;
    }

    function isPrivate(BoxData storage boxData) internal view returns (bool) {
        return boxData.boxType == BoxType.Private;
    }

    function isFullyClaimed(BoxData storage boxData) internal view returns (bool) {
        return boxData.claimedCount >= boxData.totalClaims;
    }
}