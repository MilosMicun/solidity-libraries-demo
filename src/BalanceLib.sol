// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

library BalanceLib {
    error InsufficientBalance(uint256 available, uint256 required);

    function requireBalance(uint256 available, uint256 required) internal pure {
        if (available < required) revert InsufficientBalance(available, required);
    }
}

