// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

library ValidationLib {
    error ZeroAddress();
    error ZeroAmount();
    error EmptyBoxId();
    error EmptyRecipients();
    error TooManyRecipients();

    uint256 internal constant MAX_PRIVATE_RECIPIENTS = 500;

    function validateAddress(address account) internal pure {
        if (account == address(0)) {
            revert ZeroAddress();
        }
    }

    function validateAmount(uint256 amount) internal pure {
        if (amount == 0) {
            revert ZeroAmount();
        }
    }

    function validateBoxId(bytes32 boxId) internal pure {
        if (boxId == bytes32(0)) {
            revert EmptyBoxId();
        }
    }

    function validatePrivateRecipients(address[] memory recipients) internal pure {
        if (recipients.length == 0) {
            revert EmptyRecipients();
        }

        if (recipients.length > MAX_PRIVATE_RECIPIENTS) {
            revert TooManyRecipients();
        }

        for (uint256 i = 0; i < recipients.length; i++) {
            validateAddress(recipients[i]);
        }
    }
}