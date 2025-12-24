// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {
    ERC20Burnable
} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import {
    ERC20Capped
} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Capped.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

/// @title AnasirToken (ATK)
/// @author Abdurrahman Nasir (anasir004)
/// @notice ERC20 token with mint, burn, and cap functionalities
/// @dev Inherits OpenZeppelin ERC20, ERC20Burnable, ERC20Capped, and Ownable for standard safety and interoperability
contract AnasirToken is ERC20, ERC20Burnable, ERC20Capped, Ownable {
    constructor(
        uint256 maxSupply
    ) ERC20("AnasirToken", "ATK") ERC20Capped(maxSupply) {
        // Optionally mint initial supply to owner; set to 0 by default
        _mint(msg.sender, 0);
    }

    /// @notice Creates new tokens, respecting the cap
    /// @param to Recipient address
    /// @param amount Amount to mint
    /// @dev Reverts if `amount` is zero or cap exceeded
    function mint(address to, uint256 amount) external onlyOwner {
        require(amount > 0, "Zero mint");
        _mint(to, amount);
    }

    /// @notice Burns tokens from the caller
    /// @param amount Amount to burn
    /// @dev Overrides ERC20Burnable to enforce non-zero burn
    function burn(uint256 amount) public override {
        require(amount > 0, "Zero burn");
        super.burn(amount);
    }

    /// @notice Burns tokens from an approved account
    /// @param account Account to burn from
    /// @param amount Amount to burn
    /// @dev Overrides ERC20Burnable to enforce non-zero burn
    function burnFrom(address account, uint256 amount) public override {
        require(amount > 0, "Zero burn");
        super.burnFrom(account, amount);
    }

    /// @dev Overrides _mint to respect ERC20Capped
    function _mint(
        address account,
        uint256 amount
    ) internal virtual override(ERC20, ERC20Capped) {
        super._mint(account, amount);
    }
}
