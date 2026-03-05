// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import {Vault} from "../src/Vault.sol";
import {BalanceLib} from "../src/BalanceLib.sol";

contract VaultTest is Test {
    Vault vault;

    function setUp() public {
        vault = new Vault();
    }

    function testDeposit() public {
        address user = address(1);
        vm.deal(user, 1 ether);
        vm.prank(user);
        vault.deposit{value: 1 ether}();
        assertEq(vault.balances(user), 1 ether);
    }

    function testWithdraw() public {
        address user = address(1);
        vm.deal(user, 2 ether);
        vm.prank(user);
        vault.deposit{value: 2 ether}();
        uint256 userEthBefore = user.balance;
        vm.prank(user);
        vault.withdraw(1 ether);
        assertEq(vault.balances(user), 1 ether);
        assertEq(user.balance, userEthBefore + 1 ether);
    }

    function testWithdrawRevertsWhenInsufficient() public {
        address user = address(1);
        vm.deal(user, 1 ether);
        vm.prank(user);
        vault.deposit{value: 1 ether}();
        vm.prank(user);
        vm.expectRevert(abi.encodeWithSelector(BalanceLib.InsufficientBalance.selector, 1 ether, 2 ether));
        vault.withdraw(2 ether);
    }
}
