// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title BalanceLib
/// @notice Reusable guard library for balance checks
library BalanceLib {
    error InsufficientBalance(uint256 available, uint256 required);

    /// @dev Guard ensuring a user cannot withdraw more than their balance
    function requireBalance(uint256 available, uint256 required) internal pure {
        if (available < required) revert InsufficientBalance(available, required);
    }
}

