// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "./Claim.sol";
import "../interfaces/IEtherbox.sol";
import "../interfaces/IERC20.sol";
import "../libraries/BoxLib.sol";
import "../libraries/ValidationLib.sol";

contract Etherbox is Claim, IEtherbox {
    using BoxLib for BoxLib.BoxData;

    function createPublicBox(
        bytes32 boxId,
        address token,
        uint256 amountPerClaim,
        uint256 totalClaims
    ) external override {
        ValidationLib.validateBoxId(boxId);
        ValidationLib.validateAddress(token);
        ValidationLib.validateAmount(amountPerClaim);
        ValidationLib.validateAmount(totalClaims);

        uint256 totalAmount = amountPerClaim * totalClaims;

        bool success = IERC20(token).transferFrom(
            msg.sender,
            address(this),
            totalAmount
        );

        if (!success) {
            revert TransferFailed();
        }

        _storeBox(
            boxId,
            msg.sender,
            token,
            amountPerClaim,
            totalClaims,
            BoxLib.BoxType.Public
        );

        emit BoxCreated(
            boxId,
            msg.sender,
            token,
            amountPerClaim,
            totalClaims,
            IEtherbox.BoxType.Public
        );
    }

    function createPrivateBox(
        bytes32 boxId,
        address token,
        uint256 amountPerClaim,
        address[] calldata recipients
    ) external override {
        ValidationLib.validateBoxId(boxId);
        ValidationLib.validateAddress(token);
        ValidationLib.validateAmount(amountPerClaim);
        ValidationLib.validatePrivateRecipients(recipients);

        uint256 totalAmount = amountPerClaim * recipients.length;

        bool success = IERC20(token).transferFrom(
            msg.sender,
            address(this),
            totalAmount
        );

        if (!success) {
            revert TransferFailed();
        }

        _storeBox(
            boxId,
            msg.sender,
            token,
            amountPerClaim,
            recipients.length,
            BoxLib.BoxType.Private
        );

        _addToWhitelist(boxId, recipients);

        emit BoxCreated(
            boxId,
            msg.sender,
            token,
            amountPerClaim,
            recipients.length,
            IEtherbox.BoxType.Private
        );
    }

    function claim(bytes32 boxId) external override {
        _claim(boxId, msg.sender);

        BoxLib.BoxData storage boxData = _getBox(boxId);

        emit BoxClaimed(
            boxId,
            msg.sender,
            boxData.token,
            boxData.amountPerClaim
        );
    }

    function getBox(bytes32 boxId)
        external
        view
        override
        boxExists(boxId)
        returns (IEtherbox.BoxView memory)
    {
        BoxLib.BoxData storage boxData = _getBox(boxId);

        return IEtherbox.BoxView({
            id: boxData.id,
            creator: boxData.creator,
            token: boxData.token,
            amountPerClaim: boxData.amountPerClaim,
            totalClaims: boxData.totalClaims,
            claimedCount: boxData.claimedCount,
            boxType: boxData.boxType == BoxLib.BoxType.Public
                ? IEtherbox.BoxType.Public
                : IEtherbox.BoxType.Private,
            active: boxData.active,
            createdAt: boxData.createdAt
        });
    }

    function hasClaimed(bytes32 boxId, address wallet)
        external
        view
        override
        returns (bool)
    {
        return _hasClaimed(boxId, wallet);
    }
}