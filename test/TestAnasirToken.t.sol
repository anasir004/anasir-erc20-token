// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Test} from "forge-std/Test.sol";
import {AnasirToken} from "../src/AnasirToken.sol";

contract TestAnasirToken is Test {
    AnasirToken public token;
    address public owner;
    address public alice;
    address public bob;

    uint256 public constant MAX_SUPPLY = 1_000_000 ether;

    function setUp() public {
        owner = address(this);
        alice = makeAddr("alice");
        bob = makeAddr("bob");

        token = new AnasirToken(MAX_SUPPLY);
    }

    // ========================
    // Deployment & Ownership
    // ========================
    function testDeployment() public {
        assert(address(token) != address(0));
    }

    function testOwnerIsSetCorrectly() public {
        assertEq(token.owner(), owner, "Owner should be the deployer");
    }

    function testOwnerCanTransferOwnership() public {
        vm.prank(owner);
        token.transferOwnership(alice);
        assertEq(token.owner(), alice);
    }

    function testOnlyOwnerCanTransferOwnership() public {
        vm.prank(alice);
        vm.expectRevert();
        token.transferOwnership(alice);
    }

    function testNewOwnerCanMint() public {
        vm.prank(owner);
        token.transferOwnership(alice);

        vm.prank(alice);
        token.mint(bob, 10 ether);
        assertEq(token.balanceOf(bob), 10 ether);
    }

    function testPreviousOwnerCannotMintAfterOwnershipTransfer() public {
        vm.prank(owner);
        token.transferOwnership(alice);

        vm.prank(owner);
        vm.expectRevert();
        token.mint(bob, 10 ether);
    }

    // ========================
    // Minting
    // ========================
    function testOwnerCanMintTokens() public {
        vm.prank(owner);
        token.mint(alice, 2 ether);

        vm.prank(alice);
        vm.expectRevert();
        token.mint(alice, 2 ether);
    }

    function testMaxSupply() public {
        vm.prank(owner);
        token.mint(owner, MAX_SUPPLY);
        assertEq(token.totalSupply(), MAX_SUPPLY);

        vm.expectRevert();
        token.mint(owner, 1);
    }

    function testMintingZeroTokensReverts() public {
        vm.prank(owner);
        vm.expectRevert();
        token.mint(alice, 0);
    }

    function testOnlyOwnerCanMint() public {
        vm.prank(alice);
        vm.expectRevert();
        token.mint(alice, 10 ether);
    }

    // ========================
    // Burning
    // ========================
    function testHolderCanBurnOwnedTokens() public {
        vm.prank(owner);
        token.mint(alice, 10 ether);

        vm.prank(alice);
        token.burn(7 ether);

        assertEq(token.balanceOf(alice), 3 ether);
    }

    function testBurnReducesTotalSupply() public {
        vm.prank(owner);
        token.mint(alice, 10 ether);

        uint256 supplyBefore = token.totalSupply();

        vm.prank(alice);
        token.burn(4 ether);

        assertEq(token.totalSupply(), supplyBefore - 4 ether);
    }

    function testBurnDoesNotChangeMaxSupply() public {
        vm.prank(owner);
        token.mint(alice, 10 ether);

        uint256 capBefore = token.cap();

        vm.prank(alice);
        token.burn(5 ether);

        uint256 capAfter = token.cap();
        assertEq(capBefore, capAfter);
    }

    function testBurningZeroTokensReverts() public {
        vm.prank(owner);
        token.mint(alice, 10 ether);

        vm.prank(alice);
        vm.expectRevert();
        token.burn(0);
    }

    function testBurnFromForApprovedSpender() public {
        vm.prank(owner);
        token.mint(alice, 10 ether);

        vm.prank(alice);
        token.approve(bob, 6 ether);

        vm.prank(bob);
        token.burnFrom(alice, 4 ether);
        assertEq(token.balanceOf(alice), 6 ether);
        assertEq(token.allowance(alice, bob), 2 ether);

        vm.prank(alice);
        token.burn(6 ether);
        assertEq(token.balanceOf(alice), 0);
    }

    function testBurnFromCantExceedAllowance() public {
        vm.prank(owner);
        token.mint(alice, 10 ether);

        vm.prank(alice);
        token.approve(bob, 6 ether);

        vm.prank(bob);
        vm.expectRevert();
        token.burnFrom(alice, 10 ether);
    }

    // ========================
    // Transfers
    // ========================
    function testTransferFromTokenHolderWorks() public {
        vm.prank(owner);
        token.mint(alice, 10 ether);

        vm.prank(alice);
        token.transfer(bob, 4 ether);

        assertEq(token.balanceOf(alice), 6 ether);
        assertEq(token.balanceOf(bob), 4 ether);
    }

    function testTransferExceedsBalanceReverts() public {
        vm.prank(owner);
        token.mint(alice, 5 ether);

        vm.prank(alice);
        vm.expectRevert();
        token.transfer(bob, 10 ether);
    }

    function testTransferFromWorksForApprovedSpender() public {
        vm.prank(owner);
        token.mint(alice, 10 ether);

        vm.prank(alice);
        token.approve(bob, 6 ether);

        vm.prank(bob);
        token.transferFrom(alice, bob, 4 ether);

        assertEq(token.balanceOf(alice), 6 ether);
        assertEq(token.balanceOf(bob), 4 ether);
        assertEq(token.allowance(alice, bob), 2 ether);
    }

    function testTransferFromExceedsAllowanceReverts() public {
        vm.prank(owner);
        token.mint(alice, 10 ether);

        vm.prank(alice);
        token.approve(bob, 6 ether);

        vm.prank(bob);
        vm.expectRevert();
        token.transferFrom(alice, bob, 10 ether);
    }

    function testTransferFromDecreasesAllowanceCorrectly() public {
        vm.prank(owner);
        token.mint(alice, 10 ether);

        vm.prank(alice);
        token.approve(bob, 8 ether);

        vm.prank(bob);
        token.transferFrom(alice, bob, 3 ether);

        assertEq(token.allowance(alice, bob), 5 ether);
    }

    // ========================
    // Allowance / Approval
    // ========================
    function testApproveSetsAllowanceCorrectly() public {
        vm.prank(owner);
        token.mint(alice, 10 ether);

        vm.prank(alice);
        token.approve(bob, 6 ether);

        assertEq(token.allowance(alice, bob), 6 ether);
    }

    function testIncreaseAllowanceWorks() public {
        vm.prank(owner);
        token.mint(alice, 10 ether);

        vm.prank(alice);
        token.approve(bob, 4 ether);

        vm.prank(alice);
        token.increaseAllowance(bob, 3 ether);

        assertEq(token.allowance(alice, bob), 7 ether);
    }

    function testDecreaseAllowanceWorks() public {
        vm.prank(owner);
        token.mint(alice, 10 ether);

        vm.prank(alice);
        token.approve(bob, 6 ether);

        vm.prank(alice);
        token.decreaseAllowance(bob, 2 ether);

        assertEq(token.allowance(alice, bob), 4 ether);
    }

    function testDecreaseAllowanceBelowZeroReverts() public {
        vm.prank(owner);
        token.mint(alice, 10 ether);

        vm.prank(alice);
        token.approve(bob, 3 ether);

        vm.prank(alice);
        vm.expectRevert();
        token.decreaseAllowance(bob, 5 ether);
    }
}
