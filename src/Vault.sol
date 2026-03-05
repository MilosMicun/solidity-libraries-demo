// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {BalanceLib} from "./BalanceLib.sol";

contract Vault {
    using BalanceLib for uint256;

    error EthTransferFailed(address to, uint256 amount);

    /// @dev Invariant:
    /// sum(balances) == address(this).balance
    mapping(address => uint256) public balances;

    function deposit() external payable {
        balances[msg.sender] += msg.value;
    }

    function withdraw(uint256 amount) external {
        balances[msg.sender].requireBalance(amount);
        balances[msg.sender] -= amount;
        (bool ok,) = payable(msg.sender).call{value: amount}("");
        if (!ok) revert EthTransferFailed(msg.sender, amount);
    }
}
