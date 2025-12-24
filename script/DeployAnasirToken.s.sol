// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Script} from "forge-std/Script.sol";
import {AnasirToken} from "../src/AnasirToken.sol";

/// @title Deploy AnasirToken
/// @author Abdurrahman Nasir (anasir004)
/// @notice Deploys the AnasirToken ERC20 contract with a capped supply
/// @dev Uses Forge Script for deployment
contract DeployAnasirToken is Script {
    uint256 public constant MAX_SUPPLY = 1_000_000 ether;

    /// @notice Deploys the token and returns the instance
    function run() external returns (AnasirToken) {
        vm.startBroadcast();
        AnasirToken token = new AnasirToken(MAX_SUPPLY);
        vm.stopBroadcast();
        return token;
    }
}
