// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

interface IEtherbox {
    enum BoxType {
        Public,
        Private
    }

    struct BoxView {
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

    event BoxCreated(
        bytes32 indexed boxId,
        address indexed creator,
        address indexed token,
        uint256 amountPerClaim,
        uint256 totalClaims,
        BoxType boxType
    );

    event BoxClaimed(
        bytes32 indexed boxId,
        address indexed claimant,
        address indexed token,
        uint256 amount
    );

    function createPublicBox(
        bytes32 boxId,
        address token,
        uint256 amountPerClaim,
        uint256 totalClaims
    ) external;

    function createPrivateBox(
        bytes32 boxId,
        address token,
        uint256 amountPerClaim,
        address[] calldata recipients
    ) external;

    function claim(bytes32 boxId) external;

    function getBox(bytes32 boxId) external view returns (BoxView memory);

    function hasClaimed(bytes32 boxId, address wallet) external view returns (bool);
}